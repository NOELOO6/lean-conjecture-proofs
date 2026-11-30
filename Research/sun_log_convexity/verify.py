"""Compile Sun's boundary theorems at the registry pin and audit their axiom dependencies."""

import argparse
import os
from pathlib import Path
import re
import subprocess
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
REGISTRY_BLOB = "3063474cd4fba7e89988521305c41f614c967786"
FORMAL_COMMIT = "9097e2f90e66d2f6244209cb1c07f7120d17ec53"
MATHLIB_COMMIT = "0df444a360eaa60ab8c11dca51a86af692955474"
ALLOWED_AXIOMS = {"propext", "Classical.choice", "Quot.sound"}
THEOREMS = (
    "coeff_row", "coeff_zero", "coeff_one", "turan_coeff_zero", "turan_coeff_one",
    "coeff_above", "coeff_top", "product_top", "turan_top_exact", "turan_top_pos",
)


def output(*args, cwd=None, env=None):
    return subprocess.check_output(args, text=True, cwd=cwd, env=env).strip()


def require_equal(description, actual, expected):
    if actual != expected:
        raise SystemExit(f"{description}: expected {expected}, got {actual}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("formal_conjectures", type=Path, help="pinned checkout with built Mathlib")
    formal = parser.parse_args().formal_conjectures.resolve()
    statement = HERE / "OMAStatements" / "S_mo_491762.lean"
    require_equal("formal-conjectures", output("git", "rev-parse", "HEAD", cwd=formal), FORMAL_COMMIT)
    require_equal("Mathlib", output("git", "rev-parse", "HEAD", cwd=formal / ".lake/packages/mathlib"), MATHLIB_COMMIT)
    require_equal("statement blob", output("git", "hash-object", str(statement)), REGISTRY_BLOB)
    lean = output("lake", "env", "which", "lean", cwd=formal)
    version = output(lean, "--version")
    if "version 4.33.1," not in version:
        raise SystemExit(f"Unexpected Lean version: {version}")
    print(version, flush=True)
    search_path = output("lake", "env", "printenv", "LEAN_PATH", cwd=formal)
    libraries = [str((formal / entry).resolve()) for entry in search_path.split(os.pathsep) if entry]

    with TemporaryDirectory() as temp:
        build = Path(temp)
        (build / "OMAStatements").mkdir()
        env = dict(os.environ, LEAN_PATH=os.pathsep.join([str(build), *libraries]))
        for name, source in (("OMAStatements/S_mo_491762", statement), ("SunCoefficients", HERE / "SunCoefficients.lean")):
            subprocess.run([lean, "--root=" + str(HERE), "-DautoImplicit=false", "-o", str(build / (name + ".olean")), str(source)], env=env, check=True)
        audit = build / "Audit.lean"
        audit.write_text("import SunCoefficients\n" + "".join(f"#print axioms SunPaths.{name}\n" for name in THEOREMS))
        log = output(lean, "--root=" + str(build), str(audit), env=env)
        print(log)
        for name in THEOREMS:
            match = re.search(r"'SunPaths\." + re.escape(name) + r"' (?:does not depend on any axioms|depends on axioms: \[([^\]]*)\])", log)
            if not match:
                raise SystemExit(f"Missing axiom report for {name}")
            axioms = {item.strip() for item in (match.group(1) or "").split(",") if item.strip()}
            if axioms - ALLOWED_AXIOMS:
                raise SystemExit(f"Unexpected axioms for {name}: {axioms - ALLOWED_AXIOMS}")
    subprocess.run([sys.executable, str(HERE / "check-symbolic.py")], check=True)
    print(f"Verified {len(THEOREMS)} Lean theorems and the exact finite-degree certificate.")


if __name__ == "__main__":
    main()
