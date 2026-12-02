# MELPA recipe draft

Status: draft only. Do not submit this to `melpa/melpa` until the maintainers
decide to publish the package.

```elisp
(aura-lang
 :repo "cybrid-systems/aura-lang"
 :fetcher github
 :files ("aura-lang.el" "grammar/aura.tmLanguage.json"))
```

Notes:

- The package lives in its own repository; no monorepo `:files` dance.
- `grammar/aura.tmLanguage.json` must ship with the package. The Elisp looks
  for it relative to `aura-lang.el` first, then keeps the monorepo paths as
  fallbacks.
- `package-lint` must report no errors. The only expected warnings are the
  four deliberate `with-eval-after-load` forms for optional clients.
- Apache-2.0 is GPLv3-compatible; keep the LICENSE file and the per-file
  license header.
- MELPA Stable uses `vX.Y.Z` tags from this repository, not the Aura engine
  tags.
