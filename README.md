<div align="center">

<img src="desktop/blood-on-the-wall.svg" width="112" alt="">

# Blood on the wall

**You have 1,832 wallpapers. You like about nine.**

Swipe right to spare one, left to kill it. Written in [Blood](https://github.com/anomalyco/blood). Obviously.

[![Watch the 33-second promo](assets/poster.jpg)](https://cdn.jsdelivr.net/gh/jeffrydegrande/blood-on-the-wall@main/promo/blood-on-the-wall-promo-gory.mp4)

*Click for the 33-second promo. Sound on.*

</div>

Point it at a folder and it shows you every wallpaper in there, one at a time. The ones you kill get sliced in half. The ones you spare are never shown again, so you can stop whenever you like and carry on tomorrow.

![Six wallpapers meeting their end](assets/kills.gif)

## Nobody is really dead for a week

- Kills are moved to your desktop trash, not deleted. `u` brings back the last one, even after a restart, and so does your file manager.
- A folder goes to the trash with its last wallpaper, if nothing else is left in it. The folder picker still lists it, crossed out, with the days it has left. `b` brings it back, `d` hides the buried ones from the list, and undoing the kill brings back the folder too.
- After 7 days, the next time you start the app, it deletes them for good. Change `GRACE_DAYS` in `reaper.blood` if you are more forgiving.
- It only ever deletes files it put in the trash itself.
- It refuses to judge your home folder or anything above it.

## What you need

- Linux
- [Blood](https://github.com/anomalyco/blood) 0.0.23 (pinned in `package.blood`) and Clang 16 or newer to build
- Chrome, Chromium, Brave or Vivaldi. Without one, it opens in your default browser.
- Optional: [niri](https://github.com/YaLTeR/niri) and [Noctalia](https://github.com/noctalia-dev/noctalia) v5, to set wallpapers with `1`, `2` and `3`

## Build it

```sh
git clone https://github.com/jeffrydegrande/blood-on-the-wall
cd blood-on-the-wall
blood build -o ~/.local/bin/blood-on-the-wall
blood-on-the-wall
```

The first run asks which folder to judge. You can also name one: `blood-on-the-wall ~/Pictures/Wallpapers`. Subfolders are always included.

To get it in your application launcher:

```sh
install -Dm644 desktop/blood-on-the-wall.desktop -t ~/.local/share/applications
install -Dm644 desktop/blood-on-the-wall.svg -t ~/.local/share/icons/hicolor/scalable/apps
```

If your launcher cannot find the command, put its full path in the `Exec` line.

## Keys

| Key | Does |
|---|---|
| `←` or `h` | kill |
| `→` or `l` | spare |
| `u` | undo |
| `1` `2` `3` | nail it up as the wallpaper on the left screen, the right one, or both |
| `o` | pick another folder |
| `r` in the folder picker | forget who was spared in there and judge them again |
| `b` in the folder picker | bring a buried folder back, or bury one you emptied |
| `d` in the folder picker | hide or show buried folders |
| `m` | sound on or off |
| `q` | quit |

Dragging works too.

## How it works

A small Blood program scans the folder, keeps the verdicts and moves the files. It serves one page to a bare browser window, on `127.0.0.1` only, behind a random address that changes every run. It never talks to the internet.

All the blood is drawn on canvas, and every knife, bone and squelch is synthesised in the page. There are no images or audio files in the app.

- Verdicts: `~/.local/state/blood-on-the-wall/verdicts.jsonl`, and `graves.jsonl` beside it for buried folders. Delete both to forget everything.
- Interface: `ui/page.html`. Blood has no file embedding yet, so run `sh ui/embed.sh` after editing it, then build.
- Tests: `blood test`

The wallpapers in the promo and the pictures are made up. No real wallpapers were harmed.

## License

[MIT](LICENSE)
