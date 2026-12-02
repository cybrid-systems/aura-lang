# aura-lang

Emacs major mode for the [Aura](https://github.com/cybrid-systems/aura) language:
editing, a comint REPL, and optional LSP, formatting, and Flymake through the
`aura` executable.

Aura 的 Emacs 主模式：编辑、inferior REPL，以及通过 `aura` 提供的可选 LSP、
格式化和 Flymake。

## Install / 安装

Emacs 29.1+:

```elisp
(package-vc-install "https://github.com/cybrid-systems/aura-lang")
```

Or add a checkout to `load-path` and `(require 'aura-lang)`.

或将仓库加入 `load-path` 后 `(require 'aura-lang)`。

## Quick start / 快速开始

Opening a `.aura` file enables `aura-lang-mode`. The names `aura-mode`,
`run-aura`, and `inferior-aura-mode` remain as aliases. Editing does not
need the Aura binary.

打开 `.aura` 文件即进入 `aura-lang-mode`（上述别名仍可用）。纯编辑不需要
`aura` 可执行文件。

For the REPL, LSP (`aura lsp`), `aura --fmt`, and Flymake, put `aura` on
`PATH` or set `aura-lang-executable`. REPL, LSP and Flymake need Aura 0.2.7
or newer; editing works without Aura. When `aura` is missing or too old, the
mode shows one warning and never blocks editing. `aura-lang` is versioned
independently of the Aura engine; the language server lives in the `aura`
binary.

REPL、LSP 和 Flymake 需要 Aura 0.2.7 或更新版本；没有 `aura` 也能正常编辑。
缺失或过旧时模式只提示一次警告，不会阻止编辑。本包与引擎版本号相互独立；
LSP 由 `aura lsp` 提供。

```elisp
(add-hook 'aura-mode-hook #'eglot-ensure)  ; or lsp-deferred
(add-hook 'aura-mode-hook #'flymake-mode)  ; stays quiet when LSP owns the buffer
```

`M-x aura-lang-run` (alias `run-aura`) starts the REPL.

`aura --fmt` is registered with format-all and apheleia when those packages
load, and only when the binary is 0.2.7 or newer (comment-preserving). For a
nightly, set `aura-lang-trust-nightly-formatter` after confirming it includes
commit `c04a44c3e`.

Doom Emacs can keep using the module in the Aura repository at
`editors/emacs/doom/lang/aura/` until a MELPA-based module exists.

## Links / 链接

- [Aura](https://github.com/cybrid-systems/aura)
- [Issues](https://github.com/cybrid-systems/aura-lang/issues)
- [Changelog](CHANGELOG.md)
- [Development and tags](docs/development.md)
- [MELPA recipe draft](docs/melpa.md)
- [License](LICENSE) (Apache-2.0)
