#!/bin/sh
# Blood has no file embedding yet, so this copies ui/page.html into page.blood.
cd "$(dirname "$0")/.." || exit 1
{
  printf 'namespace blood_on_the_wall\n\n// Generated from ui/page.html by ui/embed.sh. Edit that file, not this one.\n'
  printf 'pub fn page() -> str {\n    r##"'
  cat ui/page.html
  printf '"##\n}\n'
} > page.blood
