export LANG=en_US.UTF-8
xrandr -s 1920x1080
xset s off
xset -dpms
xset s noblank
unclutter -idle 1 &
openbox &
while true; do
  chromium --kiosk --autoplay-policy=no-user-gesture-required --lang=en-US --noerrdialogs --disable-infobars \
    --disable-session-crashed-bubble --check-for-update-interval=31536000 \
    --password-store=basic --force-device-scale-factor=1 --user-data-dir=/home/tv/.kiosk \
    file:///home/tv/tv.html
  sleep 3
done
