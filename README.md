# aura-lang

Emacs major mode for [Aura](https://github.com/cybrid-systems/aura): `aura-mode`, an inferior REPL, and optional lsp-mode / eglot registration for `aura lsp`.

Aura 的 Emacs 主模式：`aura-mode`、inferior REPL，以及可选的 lsp-mode / eglot 注册（`aura lsp`）。

**Status / 状态:** initial import. The package is not on MELPA yet. This repository was seeded from [`cybrid-systems/aura`](https://github.com/cybrid-systems/aura) at `73505cde` (files copied as-is; packaging and lint fixes are tracked in [cybrid-systems/aura#5725](https://github.com/cybrid-systems/aura/issues/5725)).

当前是初始化导入，尚未发布到 MELPA。源码按 aura `73505cde` 原样拷贝，打包与 lint 修复见 [aura#5725](https://github.com/cybrid-systems/aura/issues/5725)。

The font-lock grammar is `grammar/aura.tmLanguage.json`. The current Elisp still looks it up at the monorepo-relative path `../grammar/`; until that is fixed, a checkout of this repo falls back to the built-in keyword list.

font-lock 语法文件在 `grammar/aura.tmLanguage.json`。现有 Elisp 仍按 monorepo 相对路径 `../grammar/` 查找；在路径修好之前，本仓库检出后会退回内置关键字表。

## Install / 安装

Once the package is on MELPA:

发布到 MELPA 之后：

```elisp
;; use-package
(use-package aura-lang
  :ensure t)

;; Doom Emacs
(package! aura-lang)
```

Until then, the supported editor setup remains the Doom module in the Aura repo: see [docs/editor.md](https://github.com/cybrid-systems/aura/blob/main/docs/editor.md).

在此之前，仍以 Aura 仓库中的 Doom 模块为准，见上面的文档。

Requires Emacs 29.1+ and, for the REPL / LSP / formatter, an `aura` executable on `PATH`.

需要 Emacs 29.1 或更高版本；REPL、LSP 和格式化还需要 `PATH` 上的 `aura` 可执行文件。

## License / 许可

[Apache License 2.0](LICENSE). Apache-2.0 is compatible with GPLv3 (relevant for MELPA).

Apache-2.0 与 GPLv3 兼容（提交 MELPA 时需要 GPL 兼容许可）。
