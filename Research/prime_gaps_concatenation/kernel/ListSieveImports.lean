import Lean

/-- Read the dependency headers of local checked interfaces. Mathlib is restored separately. -/
partial def visitInterfaces (dirs : List System.FilePath) (pending : List String)
    (seen : Std.HashSet String) : IO Unit := do
  let name :: rest := pending | return
  if seen.contains name then
    return ← visitInterfaces dirs rest seen
  let seen := seen.insert name
  if name.contains '.' || name == "Init" || name == "Lean" || name == "Mathlib" || name == "Std" then
    return ← visitInterfaces dirs rest seen
  let files := dirs.map (· / (name ++ ".olean"))
  let some file ← files.findM? (·.pathExists) | throw (IO.userError ("Missing Lean interface " ++ name))
  let (data, _) ← Lean.readModuleData file
  IO.println name
  visitInterfaces dirs (data.imports.toList.map (·.module.toString) ++ rest) seen

def main (args : List String) : IO Unit := do
  let paths :: roots := args | throw (IO.userError "Expected directories and root modules")
  visitInterfaces ((paths.splitOn ":").map System.FilePath.mk) roots {}
