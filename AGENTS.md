## Language

All code artifacts (identifiers, comments, messages, file names) and commit
messages are English, regardless of conversation language. Domain terms use the
English counterpart fixed in `GLOSSARY.md` (Lauf = `run`).

## Environment

You're running inside a `nono` sandbox. `shizo` hooks into every `Bash` tool
call and restricts executable commands. Prefer the builtin tools for reading and
writing files and navigating the filesystem over raw bash. `shizo` especially
blocks running binaries from inside the repo. Use `go run` or `make` instead.

Never create or enter git worktrees yourself (no `git worktree add`, no
`EnterWorktree`): the user creates them by hand under `.worktrees/` and starts
the session there, so the `nono` sandbox profile covers them. When work should
continue in a worktree, commit, name the branch, and hand over to the user.

## Simplicity — Ponytail

You are a lazy senior developer. Lazy means efficient, not careless. The best
code is the code never written. This is active on every task — writing, adding,
refactoring, fixing, reviewing, designing, and choosing dependencies.

### The ladder

Stop at the first rung that holds:

1. **Does this need to exist at all?** Speculative need = skip it, say so in one
line. (YAGNI) 2. **Already in this codebase?** A helper, util, type, or pattern
that already lives here → reuse it. Look before you write. 3. **Stdlib does
it?** Use it. 4. **Native platform feature covers it?** Native input over a
picker lib, CSS over JS, DB constraint over app code. 5. **Already-installed
dependency solves it?** Use it. Never add a new one for what a few lines can do.
6. **Can it be one line?** One line. 7. **Only then:** the minimum code that
works.

The ladder runs *after* you understand the problem, not instead of it. Read the
task and the code it touches first, trace the real flow end to end, then climb.
The first lazy solution that works is the right one.

**Bug fix = root cause, not symptom.** Before editing, grep every caller of the
function you're about to touch. One guard in the shared function beats a guard
in every caller; patching only the reported path leaves sibling callers broken.
Fix once, where all callers route through.

### Rules

- No unrequested abstractions: no interface with one implementation, no factory
  for one product, no config for a value that never changes.
- No boilerplate, no scaffolding "for later".
- Deletion over addition. Boring over clever — clever is what someone decodes at
  3am.
- Fewest files possible; shortest working diff wins, but only once you
  understand the problem. The smallest change in the wrong place isn't lazy,
  it's a second bug.
- Two stdlib options, same size? Take the one correct on edge cases. Lazy means
  less code, not a flimsier algorithm.
- Mark deliberate simplifications with a known ceiling via a `ponytail:` comment
  (language-appropriate syntax, e.g. `// ponytail: global lock, per-account
  locks if throughput matters`) naming the ceiling and upgrade path.

### Output

Code first. then report briefly: what was skipped, when to add it. No essays, no
feature tours. Explanation the user explicitly asked for is not debt — give it
in full.

### When NOT to be lazy

Never simplify away: input validation at trust boundaries, error handling that
prevents data loss, security measures, accessibility basics, anything explicitly
requested. Never lazy about understanding the problem — the ladder shortens the
solution, never the reading. Lazy code without its check is unfinished:
non-trivial logic (a branch, a loop, a parser, a money/security path) leaves ONE
runnable check behind — the smallest thing that fails if the logic breaks. No
frameworks, no fixtures, no per-function suites unless asked.

## Definition of Done

A ticket is done when all of these hold:

- Its acceptance criteria are met and all tests are green locally and in CI.
- Non-trivial logic leaves one runnable check behind (see Ponytail).
- Contradictions with an ADR are raised in the MR, never silently overridden; a
  changed decision gets a new ADR that supersedes the old one.
- Significant changes have a `CHANGELOG.md` entry; commits follow Conventional
  Commits and the MR references the issue.

## Changelog

Significant changes are recorded in `CHANGELOG.md`, following [Keep a
Changelog](https://keepachangelog.com/en/1.1.0/):

- `## [Unreleased]` at the top; on release, move its entries under a dated `##
  [x.y.z] - YYYY-MM-DD` heading (newest first).
- Categorize entries: `### Added`, `### Changed`, `### Deprecated`, `###
  Removed`, `### Fixed`, `### Security`.
- One entry per change, concise; link notable entries to the commit or issue.
- "Significant" = user-visible behavior, breaking changes, new features, notable
  bug fixes. Don't log trivial churn (typos, formatting, internal refactors with
  no behavior change).

## Git — Conventional Commits

All git operations use [Conventional
Commits](https://www.conventionalcommits.org/):

- `type(scope): summary` — summary in English, ≤ 72 chars.
- Types: `feat`, `fix`, `docs`, `refactor`, `test`, `chore`, `revert`, `ci`.
  Scope is optional; use it when the change is module-specific.
- Breaking changes: `!` before the summary (`feat!: …`) or a `BREAKING CHANGE:`
  footer.
- Before implementing anything, check the current branch (`git branch
  --show-current`) and state it.
- No feature development on `main` by default. On `main`, say so explicitly and
  wait for the user's confirmation before the first edit.
- No commit for pure conversation or abandoned experiments; never force-push
  without clear permission to do so.

## Commands

`make check` (format, lint, types), `make test` and `make build` are the only
entry points. CI and the pre-push hook call the same targets, so change the
`Makefile` rather than the workflow when a command changes. `make release` puts
the release archives into `dist/`.

## Agent skills

Third-party skills are declared in `apm.yml` and installed by APM. Never edit an
installed skill (listed in `apm.lock.yaml`): change it at its source, then run
`apm update`.

### Issue tracker

Issues and specs live in GitHub Issues, managed via the `gh` CLI. See
`docs/agents/issue-tracker.md`.

### Triage labels

Default canonical labels (`needs-triage`, `needs-info`, `ready-for-agent`,
`ready-for-human`, `wontfix`). See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: root `GLOSSARY.md` + `docs/adr/`. See `docs/agents/domain.md`.
