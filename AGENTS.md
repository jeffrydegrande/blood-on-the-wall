This is a Blood package (`package.blood` + `.blood` files).
Run `blood guide` for syntax/laws, `blood guide std` for typed stdlib signatures, and `blood guide list` for all topics.
Run `blood check` and `blood test` after edits (both auto-sync disk).

`page.blood` is generated from `ui/page.html`. Edit the HTML, then run `sh ui/embed.sh`.
Nothing may delete a user's file directly: kills go through `bury` in `trash.blood`, and only `reap` in `reaper.blood` deletes.
