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
Load `gauntlet-loop` for `/gauntlet-loop`, or high-stakes comparative work with no pinned spec (beat/match/rival a real reference or benchmark — design, copy, DX, RFC, perf, evals, audits). Propose 2-3 named, fetchable bars and stop.
Skip: binary pass/fail specs, bug fixes, small edits, refactors, low-stakes drafts.
<!-- gauntlet-trigger-end -->

<!-- context-mode-begin -->
MUST load and use `context-mode` (`ctx_*` tools) as much as possible to keep raw output out of the context window. Always prefer `ctx_*` over raw shell dumps, full large file reads, log inspection, and web fetches; query indexed output instead of printing it whole. Only fall back to direct reads/commands when a targeted `ctx_*` call does not fit or is unavailable.
<!-- context-mode-end -->
