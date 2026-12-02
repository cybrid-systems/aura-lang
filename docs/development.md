# Development

## Checks

```sh
# byte-compile with warnings as errors
emacs -Q --batch --eval '(setq byte-compile-error-on-warn t)' \
  -L . -f batch-byte-compile aura-lang.el

# package-lint and checkdoc
emacs -Q --batch -L . -l package-lint -f package-lint-batch-and-exit aura-lang.el
emacs -Q --batch -L . --eval '(progn
  (require (quote checkdoc))
  (find-file "aura-lang.el")
  (checkdoc-current-buffer t))'

# ERT
test/run-ert.sh
```

CI runs the same checks on Emacs 29.1 and 30.1. After linting it installs
the sha256-verified Aura nightly tarball
(`aura-nightly-linux-x86_64.tar.gz`) and puts `aura` on PATH, so the ERT
tests that need the binary actually run instead of skipping.

## Runtime compatibility

Editing `.aura` files never needs the `aura` binary. REPL, LSP and Flymake
integration require Aura 0.2.7 or newer
(`aura-lang-minimum-aura-version`). `aura-lang-check-version` runs when the
REPL starts, when either LSP client resolves the server command, and when
Flymake actually invokes `aura`. A missing or older binary produces one
`display-warning` per session; it never refuses to open or edit a buffer.
The `--fmt` gate is separate and also 0.2.7 (comment preservation). Language
features come from the server's LSP capabilities, not from a version matrix
in Elisp.

## Versioning and tags

`aura-lang` has its own SemVer line and must not reuse the Aura engine's
`v0.3.x` tags. Compatibility with a given `aura` binary is a runtime concern
(minimum-version warning, formatter gate, LSP capabilities), not a shared
version number.

- The `Version:` header in `aura-lang.el` must match the release tag.
- Tags are `vMAJOR.MINOR.PATCH` (for example `v0.1.0`).
- MELPA Stable uses these tags; MELPA regular builds from the branch head.
- Release steps: update `Version:`, add a changelog entry, commit, then
  `git tag -a vX.Y.Z -m "aura-lang X.Y.Z"` and push the tag.
