# Changelog

## Unreleased

- Check `aura --version` when the REPL starts, when LSP resolves its server
  command, and when Flymake invokes `aura`. A missing or pre-0.2.7 binary
  warns once and leaves editing available; the `--fmt` 0.2.7 gate is
  unchanged.
- Classify REPL error values by their `what: detail` message shape instead
  of the `unknown` type name, so nightly `list-elem` / `Any` results still
  get the error face; ordinary values do not.
- Install the Aura nightly binary in CI so the ERT tests that need `aura`
  run instead of skipping.
- Tighten the README to a short install and quick start; move contributor
  checks, tagging, and the MELPA recipe notes to `docs/`.
- Keep the grammar file in a `grammar/` subdirectory in the MELPA recipe
  draft, so MELPA does not flatten it to the package root.

## 0.1.0

- Split the Emacs support into the independent `aura-lang` package.
- Find the TextMate grammar at `grammar/aura.tmLanguage.json` in a clean
  checkout, with the monorepo paths kept as fallbacks.
- Add the Apache-2.0 file header and independent `0.x` versioning.
- Fix package-lint: prefixed canonical names, compatibility aliases for the
  historical names, and a dotted-pair-free indent table.
- Scope `beginning-of-defun` / `end-of-defun` advice to live Aura buffers.
- Register `aura --fmt` with format-all and apheleia behind the 0.2.7
  comment-preserving gate.
- Add an optional Flymake backend over `aura --error-format=json`.
- Add Emacs 29.1/30.1 CI, package-lint, checkdoc, byte-compile and ERT.
