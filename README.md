# Template

<!-- Delete after customizing -->
## Install

```
npx skills add https://github.com/mattpocock/skills
npx skills add https://github.com/MKuckert/skills
```

`docs/agents/` holds the defaults: GitHub Issues, the five triage labels, one
`GLOSSARY.md`. Invoke `/setup-matt-pocock-skills` with an agent only to change them.

Decide sandboxing mechanisms (harness-native, nono, microvm, …) and permissions.
For nono, `nono-here.sh` creates `.sandbox/` and `run_harness.sh`. Then mark both as
`high` in `.focus.json`.

## Customize

1. Fill in the `Makefile`. Its targets fail until you do, and so do CI and the
   pre-push hook.
2. Set up the toolchain in `.github/workflows/ci.yml` and `release.yml`. Delete
   `release.yml` if nothing is released. A Go project can use GoReleaser instead of
   `make release`, as [shizo](https://github.com/MKuckert/shizo) does.
3. For Homebrew, add the secret `BUMP_TAP_TOKEN` and check `FORMULA` in `release.yml`.
4. Add the code that must not break to `.focus.json`
   ([format](https://github.com/MKuckert/focus#the-map)).
5. Name the external dependencies in `.claude/agents/comment-sicko.md`.
6. Adapt `AGENTS.md`, mainly *Language* and *Environment*.
7. Replace the title and fill in the sections below.

<!-- END OF Delete after customizing -->

One sentence: what it is and who it is for.

## Why

## Install

## Usage

## Development

`make check`, `make test` and `make build` run what CI runs.

Configure the git hooks with:
```
git config core.hooksPath .githooks
```

## License

[MIT](LICENSE). Adapted code is listed in [THIRD-PARTY.md](THIRD-PARTY.md).
