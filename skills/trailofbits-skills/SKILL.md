---
name: trailofbits-skills
license: CC-BY-SA-4.0
description: >
  Router to 100 Trail of Bits security and engineering skills. Use for security
  audits, vulnerability hunting, variant analysis, CodeQL, Semgrep or YARA rules,
  SARIF, fuzzing, sanitizers, property-based or mutation testing, smart contract
  audits, constant-time and zeroization checks, supply chain or GitHub Actions
  audits, CVSS scoring, false-positive triage, patch validation, regression
  hunting, C/C++ or Rust security review, or when the user mentions Trail of Bits.
---

# Trail of Bits Skills

100 skills and 8 commands in 48 plugins, vendored from
[trailofbits/skills](https://github.com/trailofbits/skills) (commit `c8b8821`) by
[Trail of Bits](https://www.trailofbits.com/), licensed under
[CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/). This index is
adapted from their descriptions and carries the same license. This file only routes.

## How to use

1. Match the task to an entry below.
2. Read that file under `~/.config/opencode/vendor/trailofbits-skills/plugins/`
   before producing output, plus the reference files it points to.
3. `${CLAUDE_PLUGIN_ROOT}` means the plugin's directory there (the `###` heading).
   `{baseDir}` means the directory of the `SKILL.md` being followed. Substitute the
   absolute path; neither is set automatically.
4. The plugins' agents are not registered here. When a skill names one, read
   `<plugin>/agents/<name>.md` and use its text as the subagent's prompt, or follow
   it directly if subagents are unavailable.
5. The plugins' hooks and MCP servers are not active here. If a skill depends on
   one, tell the user.
6. Commands are not registered slash commands. Follow the file's steps, and treat
   `$ARGUMENTS` as the user's request.
7. Test only systems the user owns or is authorized to test. Ask before running a
   remote installer or sending code to an external service.

## Index

### agentic-actions-auditor

- `agentic-actions-auditor/skills/agentic-actions-auditor/SKILL.md`: Audits GitHub Actions workflows for security vulnerabilities in AI agent integrations including Claude Code Action, Gemini CLI, OpenAI Codex, and GitHub AI Inference

### audit-context-building

- `audit-context-building/skills/audit-context-building/SKILL.md`: Understand a codebase before looking for bugs in it - what each function assumes, what it guarantees, and what it depends on elsewhere

### building-secure-contracts

- `building-secure-contracts/skills/algorand-vulnerability-scanner/SKILL.md`: Scans Algorand smart contracts for 11 common vulnerabilities including rekeying attacks, unchecked transaction fees, missing field validations, and access control issues
- `building-secure-contracts/skills/audit-prep-assistant/SKILL.md`: Prepares codebases for security review using Trail of Bits' checklist
- `building-secure-contracts/skills/cairo-vulnerability-scanner/SKILL.md`: Scans Cairo/StarkNet smart contracts for 6 critical vulnerabilities including felt252 arithmetic overflow, L1-L2 messaging issues, address conversion problems, and…
- `building-secure-contracts/skills/code-maturity-assessor/SKILL.md`: Systematic code maturity assessment using Trail of Bits' 9-category framework
- `building-secure-contracts/skills/cosmos-vulnerability-scanner/SKILL.md`: Scans Cosmos SDK blockchain modules and CosmWasm contracts for consensus-critical vulnerabilities — chain halts, fund loss, state divergence. 25 core + 16 IBC + 10 EVM +…
- `building-secure-contracts/skills/guidelines-advisor/SKILL.md`: Smart contract development advisor based on Trail of Bits' best practices
- `building-secure-contracts/skills/secure-workflow-guide/SKILL.md`: Guides through Trail of Bits' 5-step secure development workflow
- `building-secure-contracts/skills/solana-vulnerability-scanner/SKILL.md`: Scans Solana programs for 6 critical vulnerabilities including arbitrary CPI, improper PDA validation, missing signer/ownership checks, and sysvar spoofing
- `building-secure-contracts/skills/substrate-vulnerability-scanner/SKILL.md`: Scans Substrate/Polkadot pallets for 7 critical vulnerabilities including arithmetic overflow, panic DoS, incorrect weights, and bad origin checks
- `building-secure-contracts/skills/token-integration-analyzer/SKILL.md`: Token integration and implementation analyzer based on Trail of Bits' token integration checklist
- `building-secure-contracts/skills/ton-vulnerability-scanner/SKILL.md`: Scans TON (The Open Network) smart contracts for 3 critical vulnerabilities including integer-as-boolean misuse, fake Jetton contracts, and forward TON without gas checks

### burpsuite-project-parser

- `burpsuite-project-parser/skills/burpsuite-project-parser/SKILL.md`: Searches and explores Burp Suite project files (.burp) from the command line
- `burpsuite-project-parser/commands/burp-search.md` (command): Searches Burp Suite project files for security analysis

### c-review

- `c-review/skills/c-review/SKILL.md`: Performs comprehensive C/C++ security review for memory corruption, integer overflows, race conditions, and platform-specific vulnerabilities

### chrome-mcp-troubleshooting

- `chrome-mcp-troubleshooting/skills/chrome-mcp-troubleshooting/SKILL.md`: Diagnose and fix Claude in Chrome MCP extension connectivity issues

### code-improver

- `code-improver/skills/code-improver/SKILL.md`: Runs an autonomous review-and-fix improvement loop over any code target — a skill, plugin, module, or directory — using a reviewer the user names: any installed skill or…
- `code-improver/skills/pr-improver/SKILL.md`: Runs an autonomous review-and-fix improvement loop over the current branch's changes until a PR review comes back clean, scoped mechanically to the directories the…
- `code-improver/skills/skill-improver/SKILL.md`: Runs an autonomous review-and-fix improvement loop over a Claude Code skill until a review comes back clean, with a cross-round findings ledger, escalation when fixes…
- `code-improver/tests/fixtures/pr-review-toolkit/skills/review-pr/SKILL.md`: Reviews the current branch's changes against its base branch as a pull request: correctness of new and modified code, test coverage for it, and documentation accuracy
- `code-improver/tests/fixtures/review-panel/skills/panel-review/SKILL.md`: Reviews a code target by launching a panel of specialist auditor agents and merging their reports

### constant-time-analysis

- `constant-time-analysis/skills/constant-time-analysis/SKILL.md`: Detects timing side-channel vulnerabilities in cryptographic code
- `constant-time-analysis/commands/ct-check.md` (command): Detects timing side-channels in cryptographic code

### culture-index

- `culture-index/skills/interpreting-culture-index/SKILL.md`: Interprets Culture Index (CI) surveys, behavioral profiles, and personality assessment data

### cvss-scoring

- `cvss-scoring/skills/cvss-scoring/SKILL.md`: Produces CVSS v4.0 vector strings from plain-text vulnerability descriptions by systematically evaluating base metrics

### devcontainer-setup

- `devcontainer-setup/skills/devcontainer-setup/SKILL.md`: Creates devcontainers with Claude Code, language-specific tooling (Python/Node/Rust/Go), and persistent volumes

### differential-review

- `differential-review/skills/differential-review/SKILL.md`: Performs security-focused differential review of code changes
- `differential-review/commands/diff-review.md` (command): Performs security-focused differential review of code changes

### dimensional-analysis

- `dimensional-analysis/skills/dimensional-analysis/SKILL.md`: Audits code for unit and decimal-scaling bugs and annotates it with dimensional comments recording the units of each value

### dwarf-expert

- `dwarf-expert/skills/dwarf-expert/SKILL.md`: Analyzes DWARF debug information in compiled binaries

### entry-point-analyzer

- `entry-point-analyzer/skills/entry-point-analyzer/SKILL.md`: Analyzes smart contract codebases to identify state-changing entry points for security auditing
- `entry-point-analyzer/commands/entry-points.md` (command): Identifies state-changing entry points in smart contracts

### firebase-apk-scanner

- `firebase-apk-scanner/skills/firebase-apk-scanner/SKILL.md`: Scans Android APKs for Firebase security misconfigurations including open databases, storage buckets, authentication issues, and exposed cloud functions
- `firebase-apk-scanner/commands/scan-apk.md` (command): Scans Android APKs for Firebase security misconfigurations

### fp-check

- `fp-check/skills/fp-check/SKILL.md`: Systematically verifies suspected security bugs to eliminate false positives, producing a TRUE POSITIVE or FALSE POSITIVE verdict with documented evidence for each

### gh-cli

- `gh-cli/skills/gh-cli/SKILL.md`: Enforces authenticated gh CLI workflows over unauthenticated curl, WebFetch, and MCP fetch patterns

### git-cleanup

- `git-cleanup/commands/git-cleanup.md` (command): Safely analyzes and cleans up local git branches and worktrees, categorizing them as merged, squash-merged, superseded, or active work before deleting anything

### github-triage

- `github-triage/skills/github-triage/SKILL.md`: Triages a repository's open GitHub issues and pull requests via the gh CLI. Optionally reviews and merges ready PRs — incrementally merging passing automated/bot PRs and…

### goal-prompt

- `goal-prompt/skills/goal-prompt/SKILL.md`: Drafts copy-paste-ready /goal commands for goal mode in Claude Code and Codex

### insecure-defaults

- `insecure-defaults/commands/audit.md` (command): Audit a file, directory, or whole repo for insecure default configuration: fallback secrets, default credentials, fail-open switches, weak crypto, permissive access,…

### let-fate-decide

- `let-fate-decide/skills/let-fate-decide/SKILL.md`: Draws the 12 Houses of the Zodiac Tarot spread to inject entropy into planning when prompts are vague, ambiguous, or casually delegated

### migrate-orjson-to-meteorjson

- `migrate-orjson-to-meteorjson/skills/migrate-orjson-to-meteorjson/SKILL.md`: Migrates direct Python uses of orjson to meteorjson and identifies packages that still require orjson

### modern-cpp

- `modern-cpp/skills/modern-cpp/SKILL.md`: Guides C++ code toward modern idioms (C++20/23/26)

### modern-python

- `modern-python/skills/modern-python/SKILL.md`: Configures Python projects with modern tooling (uv, ruff, ty)

### mutation-testing

- `mutation-testing/skills/mutation-testing/SKILL.md`: Configures mewt or muton campaigns, analyzes surviving mutants, and investigates bugs exposed by testing gaps

### open-sourcing

- `open-sourcing/skills/open-sourcing/SKILL.md`: This skill should be used when the user asks to "open source this project", "prepare this repository for public release", "make this repo public", "check open-source…

### patching-bugs

- `patching-bugs/skills/implement-patch/SKILL.md`: Use when a confirmed local bug needs an invariant-level fix, variant search, tests, and one local commit
- `patching-bugs/skills/patching-bugs/SKILL.md`: Use when a known bug or falsifiable bug hypothesis in a local codebase needs a patch commit and reviewable proof report
- `patching-bugs/skills/prove-patch/SKILL.md`: Use when a local security patch commit needs independent scoped and three-arm proof
- `patching-bugs/skills/reproduce-bug/SKILL.md`: Use when a named runtime or compiler bug in a local repository needs independent reproduction
- `patching-bugs/skills/validate-bug/SKILL.md`: Use when a bug PoC package needs an independent rerun and judgment before patching

### post-patch-validation

- `post-patch-validation/skills/post-patch-validation/SKILL.md`: Validates security patches with reproducible baseline-versus-patched evidence, including original exploits, root-cause variants, behavior preservation, regressions, and…

### property-based-testing

- `property-based-testing/skills/property-based-testing/SKILL.md`: Writes, reviews, and debugs property-based tests — Hypothesis, fast-check, proptest, jqwik, rapid, and Echidna or Medusa for Solidity invariants

### regression-hunt

- `regression-hunt/skills/adjudicate-regression/SKILL.md`: Use when deciding whether source and live reproduction evidence establish a new regression or an exclusion
- `regression-hunt/skills/hunt-regressions/SKILL.md`: Use when discovering possible regressions from a pinned change and its callers before reproduction
- `regression-hunt/skills/prepare-regression/SKILL.md`: Use when pinning before/after sources and collecting PR or commit context for a regression investigation
- `regression-hunt/skills/regression-hunt/SKILL.md`: Use when investigating regressions in PRs or commits, coordinating a regression campaign, or resuming saved progress
- `regression-hunt/skills/replay-regression/SKILL.md`: Use when independently verifying a supplied PoC against fresh live before/after deployments
- `regression-hunt/skills/report-regressions/SKILL.md`: Use when assembling or refreshing an evidence-linked regression report from saved campaign decisions
- `regression-hunt/skills/reproduce-regression/SKILL.md`: Use when deploying before/after systems and building a live-system PoC for a regression candidate

### review-walkthrough

- `review-walkthrough/skills/review-walkthrough/SKILL.md`: Generates an interactive HTML walkthrough for reviewing code changes

### rust-review

- `rust-review/skills/rust-review/SKILL.md`: Performs comprehensive Rust security review for safe/unsafe boundary issues, memory safety in unsafe blocks, concurrency hazards, panic-induced DoS, FFI safety, and…

### second-opinion

- `second-opinion/skills/second-opinion/SKILL.md`: Gets independent code reviews from Codex or Antigravity for uncommitted changes, branch diffs, and commits

### semgrep-rule-creator

- `semgrep-rule-creator/skills/semgrep-rule-creator/SKILL.md`: Creates custom Semgrep rules for detecting security vulnerabilities, bug patterns, and code patterns
- `semgrep-rule-creator/commands/semgrep-rule.md` (command): Creates Semgrep rules with test-first methodology

### semgrep-rule-variant-creator

- `semgrep-rule-variant-creator/skills/semgrep-rule-variant-creator/SKILL.md`: Creates language variants of existing Semgrep rules

### sharp-edges

- `sharp-edges/skills/sharp-edges/SKILL.md`: Identifies error-prone APIs, dangerous configurations, and footgun designs that enable security mistakes

### spec-to-code-compliance

- `spec-to-code-compliance/skills/spec-to-code-compliance/SKILL.md`: Check code against the documentation that specifies it - which requirements hold, which the code contradicts, which are absent, and what the code does that no document…

### static-analysis

- `static-analysis/skills/codeql/SKILL.md`: Scans a codebase for security vulnerabilities using CodeQL's interprocedural data flow and taint tracking analysis
- `static-analysis/skills/sarif-parsing/SKILL.md`: Parses and processes SARIF files from static analysis tools like CodeQL, Semgrep, or other scanners
- `static-analysis/skills/semgrep/SKILL.md`: Runs a Semgrep security scan over a codebase: detects languages, selects rulesets, presents the plan for explicit approval, then runs every approved ruleset through…

### supply-chain-risk-auditor

- `supply-chain-risk-auditor/skills/supply-chain-risk-auditor/SKILL.md`: Audits a project's dependencies for supply-chain risk: version-matched advisories for direct dependencies and the full lockfile tree, abandoned or archived upstreams,…

### testing-handbook-skills

- `testing-handbook-skills/skills/address-sanitizer/SKILL.md`: Builds and runs code under AddressSanitizer to catch buffer overflows, use-after-free, and other memory errors during fuzzing or tests
- `testing-handbook-skills/skills/aflpp/SKILL.md`: Sets up and runs AFL++ for multi-core fuzzing of C/C++ projects built with afl-clang-fast or afl-gcc-fast
- `testing-handbook-skills/skills/atheris/SKILL.md`: Sets up and runs Atheris, the coverage-guided Python fuzzer built on libFuzzer
- `testing-handbook-skills/skills/cargo-fuzz/SKILL.md`: Sets up and runs cargo-fuzz, the standard fuzzing tool for Cargo-based Rust projects
- `testing-handbook-skills/skills/constant-time-testing/SKILL.md`: Measures timing side channels in cryptographic implementations by running them, using dudect for statistical analysis and Timecop over Valgrind for dynamic tracing
- `testing-handbook-skills/skills/coverage-analysis/SKILL.md`: Measures and interprets what a fuzzing campaign actually reaches, using llvm-cov, lcov, or a fuzzer's own coverage output
- `testing-handbook-skills/skills/fuzzing-dictionary/SKILL.md`: Builds and applies fuzzing dictionaries so a fuzzer can produce the keywords, magic bytes, and tokens a target expects
- `testing-handbook-skills/skills/fuzzing-obstacles/SKILL.md`: Patches past the barriers that stop a fuzzer making progress — checksum and hash verification, magic-value validation, time-based seeds, and other non-deterministic…
- `testing-handbook-skills/skills/harness-writing/SKILL.md`: Designs and improves fuzzing harnesses for C/C++ and Rust
- `testing-handbook-skills/skills/libafl/SKILL.md`: Builds custom fuzzers with LibAFL, the modular Rust fuzzing library
- `testing-handbook-skills/skills/libfuzzer/SKILL.md`: Sets up and runs libFuzzer, the coverage-guided fuzzer built into LLVM, on C/C++ code that compiles with Clang
- `testing-handbook-skills/skills/ossfuzz/SKILL.md`: Enrolls a project in OSS-Fuzz, Google's free continuous fuzzing service for open source, and drives it locally
- `testing-handbook-skills/skills/ruzzy/SKILL.md`: Sets up and runs Ruzzy, Trail of Bits' coverage-guided Ruby fuzzer and the only production-ready one for the language
- `testing-handbook-skills/skills/testing-handbook-generator/SKILL.md`: Generates Claude Code skills from the Trail of Bits Testing Handbook (appsec.guide), analyzing handbook pages and emitting SKILL.md files with the structure each skill…
- `testing-handbook-skills/skills/wycheproof/SKILL.md`: Validates cryptographic implementations against Project Wycheproof's test vectors, which encode known attacks and edge cases across AES, RSA, ECDSA, ECDH, and more

### trailmark

- `trailmark/skills/audit-augmentation/SKILL.md`: Augments Trailmark code graphs with external audit findings from SARIF static analysis results, weAudit annotation files, and version-gated Trailmark 0.4.x…
- `trailmark/skills/crypto-protocol-diagram/SKILL.md`: Extracts protocol message flow from source code, RFCs, academic papers, pseudocode, informal prose, ProVerif (.pv), or Tamarin (.spthy) models and generates Mermaid…
- `trailmark/skills/diagramming-code/SKILL.md`: Generates Mermaid diagrams from Trailmark code graphs
- `trailmark/skills/genotoxic/SKILL.md`: Graph-informed mutation testing triage
- `trailmark/skills/graph-evolution/SKILL.md`: Compares Trailmark code graphs at two source code snapshots (git commits, tags, or directories) to surface security-relevant structural changes
- `trailmark/skills/mermaid-to-proverif/SKILL.md`: Translates Mermaid sequenceDiagrams describing cryptographic protocols into ProVerif formal verification models (.pv files)
- `trailmark/skills/slicing-code-context/SKILL.md`: Selects bounded, graph-informed source slices with Trailmark and delegates focused code analysis or patch-proposal work to a smaller subagent
- `trailmark/skills/taint-trace/SKILL.md`: Improves taint-analysis coverage and precision by using Trailmark graphs to repair native source, sink, sanitizer, propagation, and type models, then runs an existing…
- `trailmark/skills/trailmark-finding-triage/SKILL.md`: Performs graph-assisted triage of a single security finding, SARIF result, weAudit annotation, suspicious function, or report excerpt using Trailmark reachability,…
- `trailmark/skills/trailmark-review-gate/SKILL.md`: Runs a Trailmark structural review gate over a branch, pull request, fix commit, release diff, or git ref range to detect new entrypoints, new tainted paths, removed…
- `trailmark/skills/trailmark-structural/SKILL.md`: Runs full Trailmark structural analysis by building a graph, running `preanalysis()`, and reporting hotspots, taint, blast radius, privilege boundaries, attack surface,…
- `trailmark/skills/trailmark-summary/SKILL.md`: Runs a Trailmark summary analysis on a codebase
- `trailmark/skills/trailmark-variant-neighborhood/SKILL.md`: Expands one confirmed or suspected vulnerability into a Trailmark graph neighborhood of variant candidates by finding sibling functions, shared callers and callees,…
- `trailmark/skills/trailmark/SKILL.md`: Builds and queries multi-language source and binary code graphs for security analysis
- `trailmark/skills/vector-forge/SKILL.md`: Mutation-driven test vector generation

### variant-analysis

- `variant-analysis/skills/variant-analysis/SKILL.md`: Hunts for the other instances of a bug already found — the variants of one root cause across a codebase

### vulnerability-triage-brocards

- `vulnerability-triage-brocards/skills/vulnerability-triage-brocards/SKILL.md`: This skill should be used when the user asks to "triage a vulnerability report", "assess a CVE", "evaluate a bug bounty submission", "decide if a finding is valid",…

### writing-lean-proofs

- `writing-lean-proofs/skills/writing-lean-proofs/SKILL.md`: Writes and reviews structured Lean 4 proofs and designs Lean libraries following Mathlib conventions

### yara-authoring

- `yara-authoring/skills/yara-rule-authoring/SKILL.md`: Guides authoring of high-quality YARA-X detection rules for malware identification

### zeroize-audit

- `zeroize-audit/skills/zeroize-audit/SKILL.md`: Detects missing zeroization of sensitive data in source code and identifies zeroization removed by compiler optimizations, with assembly-level analysis, and control-flow…
