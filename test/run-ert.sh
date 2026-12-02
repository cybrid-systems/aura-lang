#!/bin/sh
# Run the aura-lang ERT suite from any directory.
#   test/run-ert.sh
# Set AURA_LANG_EMACS to choose the Emacs binary.
set -eu

here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
root=$(dirname "$here")
exec "${AURA_LANG_EMACS:-emacs}" -Q --batch \
  -L "$root" \
  -l "$root/test/aura-lang-test.el" \
  -f ert-run-tests-batch-and-exit
