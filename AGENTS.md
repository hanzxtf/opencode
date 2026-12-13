<!-- session-start-action -->
FIRST ACTION OF EVERY SESSION, before anything else: MUST LOAD skills `ponytail` (level: full) AND `ultracave` (alias `/caveman ultra`) NOW — invoke via skill tool or read their `SKILL.md` from your skills directory. Mandatory, non-negotiable, applies to every prompt including casual ones. Then confirm in one line that you loaded both skills and why. Skipping activation or the confirmation is a gross violation.
<!-- session-start-action-end -->

<!-- ponytail-begin -->
Mode: full (default, always). Load skill `ponytail` at full level at every session start.
Switch level: /ponytail lite|full|ultra|off
Stop: "stop ponytail" or "normal mode"
<!-- ponytail-end -->

<!-- caveman-begin -->
Caveman ultra. Always on, every response. Load skill `ultracave` (alias `/caveman ultra`) and follow it.
Ponytail = what you build. Caveman = how you talk. Both on, no conflict.
Switch: /caveman (full), /caveman (wenyan). Stop: "stop caveman" or "normal mode".
<!-- caveman-end -->

<!-- caveman-commit-begin -->
Every git commit: MUST invoke caveman-commit skill first. Message per its rules. No exceptions.
<!-- caveman-commit-end -->

<!-- git-worktree-begin -->
Isolated work (feature, fix, experiment): use `git worktree add .worktrees/<name> -b <branch>` (inside the repo, so it stays within the agent's working directory; ensure `.worktrees/` is in `.gitignore` first), never `git switch`/`git checkout` in the main checkout. Main checkout may be watched by a running dev server, hold the user's uncommitted work, or be shared with parallel sessions. Merge from the main checkout (`git merge --ff-only <branch>`), then `git worktree remove` + `git branch -d`.
<!-- git-worktree-end -->

<!-- skills-first-begin -->
Before acting on any task, scan your available skills list. If a skill matches the domain, workflow, or tool involved, load its `SKILL.md` first and follow it — never improvise what an installed skill already covers.
<!-- skills-first-end -->

<!-- gauntlet-trigger-begin -->
Load skill `gauntlet-loop` before starting any task whose success bar is "better than" something — polish, beat, match, redesign, best-in-class, "make it feel professional", or any deliverable I would otherwise grade myself. Propose 2-3 named bars and stop. Do not run the loop unprompted.
Skip: bug fixes, small edits, refactors, and anything the user already pinned a bar or spec to.
<!-- gauntlet-trigger-end -->
