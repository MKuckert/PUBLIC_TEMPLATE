# Agent Instructions

## Language
- Write code artifacts (identifiers, comments, messages, file names) and commit messages in English, regardless of conversation language.
- Domain terms: use the English counterpart fixed in `GLOSSARY.md` (Lauf = `run`).

## Environment
- You run inside a `nono` sandbox. `shizo` hooks into every `Bash` call and restricts commands.
- Prefer the builtin tools over raw bash for reading, writing and navigating files.
- Do not run binaries from inside the repo: `shizo` blocks them. Use `go run` or `make`.
- Never create or enter git worktrees (`git worktree add`, `EnterWorktree`). The user creates them under `.worktrees/`, where the sandbox profile covers them.
- To continue work in a worktree: commit, name the branch, hand over to the user.

## Commands
| Task | Command |
|------|---------|
| Format, lint, types | `make check` |
| Tests | `make test` |
| Build | `make build` |
| Release archives into `dist/` | `make release` |

- CI and the pre-push hook call these targets. When a command changes, edit the `Makefile`, not the workflow.

## Simplicity (Ponytail)
Applies to every task. Be lazy, not careless: read the task and the code it touches, trace the flow end to end, then stop at the first rung that holds.

1. Speculative need: skip it and say so in one line.
2. Already in this codebase: reuse it. Look before you write.
3. Stdlib does it: use it. Between two equal options, take the one correct on edge cases.
4. Native platform feature covers it (native input, CSS, DB constraint): use it.
5. Installed dependency solves it: use it. Never add one for what a few lines can do.
6. One line is enough: write one line.
7. Otherwise: the minimum code that works.

- Fix bugs at the root cause: grep every caller first, then fix once where all callers route through.
- No unrequested abstractions, boilerplate, scaffolding "for later" or config for values that never change.
- Prefer deletion over addition, boring over clever, fewest files, shortest working diff in the right place.
- Mark deliberate simplifications with a `ponytail:` comment naming ceiling and upgrade path, e.g. `// ponytail: global lock, per-account locks if throughput matters`.
- Never simplify away input validation at trust boundaries, error handling that prevents data loss, security, accessibility basics or anything explicitly requested.
- Non-trivial logic (branch, loop, parser, money or security path) leaves one runnable check behind: the smallest that fails if the logic breaks. No frameworks, fixtures or per-function suites unless asked.
- Output: code first, then a brief report of what was skipped and when to add it. Give explanations the user asked for in full.

## Git
- Before implementing, run `git branch --show-current` and state the branch.
- On `main`, say so and wait for the user's confirmation before the first edit.
- Use [Conventional Commits](https://www.conventionalcommits.org/): `type(scope): summary`, scope optional, summary ≤ 72 chars.
- Types: `feat`, `fix`, `docs`, `refactor`, `test`, `chore`, `revert`, `ci`. Breaking changes: `!` or a `BREAKING CHANGE:` footer.
- AI commits MUST end with one trailer naming the exact model that did the work: `Co-Authored-By: <model name and version> <vendor noreply address>`.
- Do not add a second trailer if your harness already adds one. If you cannot tell your model, name the agent instead of guessing.
- No commits for pure conversation or abandoned experiments.
- Never force-push without clear permission.

## Definition of Done
- Acceptance criteria are met; tests are green locally and in CI.
- Contradictions with an ADR are raised in the MR, never silently overridden. A changed decision gets a new ADR that supersedes the old one.
- The MR references the issue.
- Significant changes (user-visible behavior, breaking changes, features, notable fixes) have one concise entry each under `## [Unreleased]` in `CHANGELOG.md`, linked to the commit or issue if notable. Skip typos, formatting and internal refactors.
- `CHANGELOG.md` follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) with its categories (`### Added`, `### Changed`, `### Fixed`, …). On release, entries move under `## [x.y.z] - YYYY-MM-DD`, newest first.

## Agent skills
- Third-party skills are declared in `apm.yml` and listed in `apm.lock.yaml`. Never edit an installed one: change it at its source, then run `apm update`.

| Need | File |
|------|------|
| Issues and specs (GitHub Issues via `gh`) | `docs/agents/issue-tracker.md` |
| Triage labels | `docs/agents/triage-labels.md` |
| Domain docs (`GLOSSARY.md`, `docs/adr/`) | `docs/agents/domain.md` |
