# aura-lang

Emacs support for the [Aura](https://github.com/cybrid-systems/aura) language:
`aura-mode`, an inferior REPL, optional lsp-mode / eglot registration, and
optional format-all / apheleia / Flymake integration.

Aura 的 Emacs 支持：`aura-mode`、inferior REPL、可选的 lsp-mode / eglot、
以及可选的 format-all / apheleia / Flymake 集成。

**Status:** the package is ready for packaging but is not on MELPA yet. The
repository is independent of the Aura engine and uses its own `0.x` version
line. Packaging is tracked in
[cybrid-systems/aura#5725](https://github.com/cybrid-systems/aura/issues/5725).

**状态：** 已达到可打包状态，但尚未发布到 MELPA。本仓库独立于 Aura 引擎，
版本号走自己的 `0.x` 线；打包跟踪见
[aura#5725](https://github.com/cybrid-systems/aura/issues/5725)。

## Features / 功能

- `aura-mode` for `.aura` files, derived from `lisp-data-mode`.
- `run-aura` / `inferior-aura-mode`: a comint REPL over a PTY.
- Optional lsp-mode / eglot registration for `aura lsp`.
- Optional `aura --fmt` registration for format-all and apheleia.
- Optional Flymake diagnostics through `aura --error-format=json`.
- Top-level sexp motion (including indented forms and multiple forms on one
  line) that is scoped to Aura buffers.

The canonical prefixed names are `aura-lang-mode`, `aura-lang-run` and
`aura-lang-inferior-mode`. The historical `aura-mode`, `run-aura` and
`inferior-aura-mode` names remain as compatibility aliases, so the Doom module
and existing configurations keep working.

规范前缀名是 `aura-lang-mode`、`aura-lang-run`、`aura-lang-inferior-mode`；
旧的 `aura-mode` / `run-aura` / `inferior-aura-mode` 保留为兼容别名，
Doom 模块与现有配置不需要改名。

## Install / 安装

### Not on MELPA yet / 尚未上 MELPA

Use `package-vc-install` (Emacs 29+) from this repository:

```elisp
(package-vc-install "https://github.com/cybrid-systems/aura-lang")
```

Or put this repository on `load-path` and require it:

```elisp
(add-to-list 'load-path "/path/to/aura-lang")
(require 'aura-lang)
```

Doom Emacs users can continue to use the module in the Aura repository until
the MELPA migration lands.

### Once on MELPA / 上 MELPA 之后

```elisp
(use-package aura-lang
  :ensure t
  :mode "\\.aura\\'")
```

The package requires Emacs 29.1 or newer. The REPL, LSP, formatter and Flymake
features also need an `aura` executable; set `aura-lang-executable` or put it
on `PATH`.

## Formatter / 格式化

The formatter is registered only for releases whose `aura --fmt` preserves
comments (0.2.7 and newer). For a nightly build, set
`aura-lang-trust-nightly-formatter` after checking that it includes commit
`c04a44c3e`.

```elisp
;; apheleia
(use-package apheleia
  :config
  (aura-lang-register-formatters))

;; format-all
(use-package format-all
  :config
  (aura-lang-register-formatters))
```

Registration happens automatically when format-all or apheleia is loaded, but
the explicit call is useful after changing `aura-lang-executable`.

## Flymake / 语法检查

```elisp
(add-hook 'aura-mode-hook #'flymake-mode)
```

The package installs `aura-lang-flymake` as a buffer-local Flymake backend in
`aura-lang-mode`. It runs `aura --error-format=json` on the buffer and reports
the NDJSON diagnostics. When eglot or lsp-mode manages the buffer, the backend
stays quiet so diagnostics are not duplicated. Use `M-x
aura-lang-flymake-enable` to enable Flymake in one buffer explicitly.

## Versioning and tags / 版本与 tag

This repository has its own version line; it never reuses the Aura engine's
`v0.3.x` tags.

- The `Version:` header in `aura-lang.el` must match the release tag.
- Tags are `vMAJOR.MINOR.PATCH` (for example `v0.1.0`).
- MELPA Stable uses these tags; MELPA regular builds from the branch head.
- Release steps: update `Version:`, add a changelog entry, commit, then
  `git tag -a vX.Y.Z -m "aura-lang X.Y.Z"` and push the tag.

## Development / 开发

```sh
# byte-compile with warnings as errors
emacs -Q --batch --eval '(setq byte-compile-error-on-warn t)' \
  -L . -f batch-byte-compile aura-lang.el

# package-lint and checkdoc
emacs -Q --batch -L . -l package-lint -f package-lint-batch-and-exit aura-lang.el
emacs -Q --batch -L . -l checkdoc --eval '(progn (find-file "aura-lang.el") (checkdoc-current-buffer t))'

# ERT
test/run-ert.sh
```

CI runs the same checks on Emacs 29.1 and 30.1. There is no Aura binary in CI,
so tests that need one skip themselves.

## MELPA recipe draft / MELPA 配方草案

See [docs/melpa.md](docs/melpa.md). The recipe is not submitted from this
repository yet.

## License / 许可

[Apache License 2.0](LICENSE). Apache-2.0 is compatible with GPLv3, which is
what MELPA requires.
