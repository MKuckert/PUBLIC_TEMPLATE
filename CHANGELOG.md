# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- Agent skills are declared in `apm.yml` and installed with [APM](https://microsoft.github.io/apm/)
  for Claude Code and Pi. CI checks them against `apm.lock.yaml`.
- Default skills `open-sourcing` and `supply-chain-risk-auditor` from Trail of Bits,
  `skill-scanner` and `agents-md` from Sentry.
