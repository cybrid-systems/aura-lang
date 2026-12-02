# MELPA recipe draft

Draft only. Do not submit this to `melpa/melpa` until the maintainers decide
to publish the package.

```elisp
(aura-lang
 :repo "cybrid-systems/aura-lang"
 :fetcher github
 :files ("aura-lang.el" ("grammar" "grammar/aura.tmLanguage.json")))
```

Notes:

- The package lives in its own repository; no monorepo `:files` dance.
- MELPA `:files` copies each path into the package root unless a destination
  subdirectory is given, as `(TARGET-DIR SOURCE-PATH ...)`. Without that form,
  `grammar/aura.tmLanguage.json` would be flattened to `aura.tmLanguage.json`
  and the Elisp lookup for `grammar/aura.tmLanguage.json` next to
  `aura-lang.el` would miss it. See the [MELPA recipe format](https://github.com/melpa/melpa#recipe-format).
- Monorepo grammar paths remain as fallbacks in the Elisp for checkouts that
  still live inside the Aura tree.
- `package-lint` must report no errors. The only expected warnings are the
  four deliberate `with-eval-after-load` forms for optional clients.
- Apache-2.0 is GPLv3-compatible; keep the LICENSE file and the per-file
  license header.
- MELPA Stable uses `vX.Y.Z` tags from this repository, not the Aura engine
  tags.
