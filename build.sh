#!/bin/bash
# ai assited code i did most of the code
info() {
  echo "INFO: $1"
}
fail() {
	echo "FAIL with error $1"
}
usage() {
	echo "sudo bash builder.sh /path/to/sh1mmer/shim"
}

credits() {
    echo "CREDITS"
	echo "xmb9: priism builder"
	echo "asheru"
}
whoami2=$(whoami)
shim="$1"
pwd2=$(pwd)

if [[ "$whoami2" != "root" ]]; then
	echo "not running as root escalating privileges"
	exec sudo bash "$0" "$@"
fi

loop=$(losetup -fP --show "$shim")
mkfs.ext4 -F -b 4096 -L SH1MMER "${loop}p1"
mkdir rawshim 2>/dev/null
mount "${loop}p1" rawshim
mkdir -p "rawshim/dev_image/etc"
mkdir -p "rawshim/dev_image/factory/sh"
touch "rawshim/dev_image/etc/lsb-factory"
cp "$pwd2/init_sh1mmer.sh" "rawshim/dev_image/factory/sh/init.sh"
cp -r "$pwd2/shxmm3r rootfs" "rawshim/"
chmod -R +x "rawshim"

sync
echo "hol up lemme unmount ts"
umount "${loop}p1"
rmdir rawshim 2>/dev/null

echo "you can thank xmb9 for what happened in the background"
echo "99% was xmb9 1% was me"
echo "the part i did was removing unncecassary sh1mmer shit, because im redoing sh1mmer yk"
echo "lemme post ts onto facebook"
sleep 1s
echo "NOOOO"
sleep 1s
echo "#grrmondays"
losetup -d "$loop"
credits
echo "enjoy or not your choice"
exit 0
