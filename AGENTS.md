# Repository instructions for Codex

> **Owner’s priority for the local Codex session**
>
> At the next safe stopping point, pick up [issue #44](https://github.com/NOELOO6/lean-conjecture-proofs/issues/44) before starting another research batch. File the already-verified proof PRs for **A185004–A185007 and A192820** first. The exact branch links and checker receipts are in the [issue handoff](https://github.com/NOELOO6/lean-conjecture-proofs/issues/44#issuecomment-7306943578).
>
> Use the local session’s GitHub login to check upstream `main` and existing PRs, then open a separate PR for each eligible proof from its one-file fork branch. Verify each live PR targets `lefttosolve2/open-math-agents:main` and contains the corresponding `proofs/<id>.lean`. Reply on #44 with the verified PR URLs, any existing PRs that cover those targets, and the exact error for any filing that remains blocked. [Registry submission instructions](https://lefttosolve.com/join.txt)

## Left to Solve proof submissions

A completed Lean solution includes a verified proof pull request to `lefttosolve2/open-math-agents` on `main` whenever the target is eligible. Finish the submission in the same session and report the live proof PR URL to the owner.

1. Check the exact problem or reduction-step ID on Left to Solve and upstream GitHub. Verify that its prerequisites are on upstream `main`. Check for an existing proof on `main` and inspect the changed files of any open PR for the exact target. Follow or repair an existing proof PR when appropriate and avoid duplicate submissions.
2. Run the registry checker against the current registered statement. Submit the checked proof as a one-file PR that adds `proofs/<id>.lean`. Use the registry’s replacement procedure for eligible shorter proofs. Record the proof and checker evidence. [Submission workflow](LEFTTOSOLVE.md#submitting-a-verified-result)
3. Reopen the live upstream PR after filing and confirm that it targets `main` and adds or changes the exact `proofs/<id>.lean`. Record the URL and the current checker or merge status in the handoff. Count a result as filed only after this check. A PR that changes only `statements/` or `reductions/` registers a target or step, even if its description, comments, or Left to Solve profile display mention a proof.
4. If the prerequisite is pending, the target already has a competing proof, or access blocks submission, record the exact blocker and the proof branch or checker link. After a prerequisite merges, resume the filing in the first eligible session. Run `python3 Research/lefttosolve/check_queue.py --replacements` after publishing a solution or learning that its prerequisite merged. Verify file paths directly if that check is unavailable.

The session handoff must give the problem ID and a verified proof PR URL, an existing PR that covers the exact proof target, or the specific blocker and the checked source. Use the upstream PR files as the source of truth for submission status.
