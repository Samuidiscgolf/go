# TV box backup (discgolf-tv)

Copies of the files on the course TV box, taken 7 Dec 2026, so the box can be rebuilt from scratch.
The paths below `box/` are the real paths on the box.

| File | What it does |
|---|---|
| `home/tv/tv.html` | The page Chromium shows (slideshow, league tab, live board) |
| `root/crontab.txt` | root's crontab (`crontab /root/crontab.txt` to put it back) |
| `usr/local/bin/tv-on`, `tv-off` | TV on / standby over HDMI-CEC |
| `usr/local/bin/tv-check-saved` | League night saved → stay on the slideshow |
| `usr/local/bin/tv-league-check` | League night steps → restart Chromium once per step |
| `usr/local/bin/tv-play-check` | Play now round in the morning → TV on |
| `usr/local/bin/tv-members` | Members list → /home/tv/members.js (every 10 min) |
| `usr/local/bin/tv-ver-check` | New app version → restart Chromium |
| `usr/local/bin/tv-restart-check` | 🔄 Restart TV button in SDG Admin |
| `etc/chromium/...` | Chromium kiosk settings (DevTools blocked) |
| `etc/systemd/system/getty@tty1.service.d/override.conf` | Logs user **tv** in by itself on tty1 |
| `home/tv/.bash_profile` | On tty1: starts X (`startx`) |
| `home/tv/.xinitrc` | Screen settings, openbox, then Chromium in kiosk mode on tv.html – started again 3 s after it closes (that is why `pkill chromium` = restart) |

**Start-up chain:** power on → autologin `tv` (getty override) → `.bash_profile` → `startx` → `.xinitrc` → Chromium kiosk → `tv.html`.
Packages used: xorg, openbox, unclutter, chromium, v4l-utils (cec-ctl, for tv-on / tv-off), curl.

To refresh this backup: on the box `crontab -l > /root/crontab.txt; tar czf /tmp/tvbox.tgz /home/tv/tv.html /home/tv/.xinitrc /home/tv/.bash_profile /usr/local/bin/tv-* /root/crontab.txt /etc/chromium /etc/systemd/system/getty@tty1.service.d`, copy it off with scp and replace the files here.
