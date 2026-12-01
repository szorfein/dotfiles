#!/usr/bin/env sh

set -o errexit

IMGS_DIR="$HOME/images/"
IMGS="holy.jpg jinx.png abyss.png vibe.png valyria.jpg cat.png"

convert_img() {
    img="$1"
    if [ ! -f "/tmp/$img" ]; then
        magick "$IMGS_DIR$img" -resize 640x480^ -gravity Center -extent 640x480 "/tmp/$img" > /dev/null 2>&1 &
        printf '%s\n' "Added /tmp/$img"
    else
        printf '%s\n' "Alrealy exist /tmp/$img"
    fi
}

for img in $IMGS; do
    convert_img "$img"
done

# For otter-launcher, only for the current theme
img="$(grep theme-bg ~/.config/sway/theme | awk '{print $3}' | sed s:~/images/::)"
magick "$IMGS_DIR/$img" -gravity Center -crop 1000x250+0+0 +repage /tmp/otter-launcher.jpg
