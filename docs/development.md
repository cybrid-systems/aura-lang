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

CI runs the same checks on Emacs 29.1 and 30.1. There is no Aura binary in CI,
so tests that need one skip themselves.

## Versioning and tags

`aura-lang` has its own SemVer line and must not reuse the Aura engine's
`v0.3.x` tags. Compatibility with a given `aura` binary is a runtime concern
(formatter gate, optional minimum-version warning, LSP capabilities), not a
shared version number.

- The `Version:` header in `aura-lang.el` must match the release tag.
- Tags are `vMAJOR.MINOR.PATCH` (for example `v0.1.0`).
- MELPA Stable uses these tags; MELPA regular builds from the branch head.
- Release steps: update `Version:`, add a changelog entry, commit, then
  `git tag -a vX.Y.Z -m "aura-lang X.Y.Z"` and push the tag.
