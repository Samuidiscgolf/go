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

To refresh this backup: on the box `crontab -l > /root/crontab.txt; tar czf /tmp/tvbox.tgz /home/tv/tv.html /usr/local/bin/tv-* /root/crontab.txt /etc/chromium`, copy it off with scp and replace the files here.
