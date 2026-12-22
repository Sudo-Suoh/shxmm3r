## credits
mercuryworkshop: og sh1mmer
quicksilver by: emerwyi (idk discord bruh)
emudhroll by: katie
shimboot and pivot root shit by: ading2210 on github (idk discord bruh)
kristine for general help
## usage
go to __local__ sh1mmer repo and replace sh1mmer_main.sh with ts (or use local sh1mmer shim)
## notice
this is v0.9 v1.0 will be full version but v0.95 will be more polished update before 1.0 but after 0.9

ts is beta branch right now im working on v0.95

## changes in v0.97
- sh1mmer_main glow up: grouped menu w/ dim descriptions, banner heredoc, new prompt
- boot screen: boxed pro tip keys + >> / !! status lines for the copy/patch steps
- fixed quicksilver confirm running the vpd write even when u said no lol (ts aborts now)
- partition paths use format_part_number() everywhere (old if/else made sdap3/nvme0n13 wrongness on some devices)
- wploop actually loops now instead of giving up on the first fail
- xpivot_root makes /newroot BEFORE mounting ts + TTY1 defaults to /dev/tty1
- resetkernver returns 1 on error instead of echoing "1" n pretending it went fine
- runpayload checked a clobbered $?, fixed. also prinf typo in credits + boldgreen var was actually bold blue lol
- testpayload is called deviceinfo now (ts shows lsb/crossystem/vpd info)
- daub printed an empty drive name, prints crosdev now
- chromekiller warning is a proper red box bc ts WILL kill chromeos
- beta workflow called builder.sh but the file is build.sh so builds just died. fixed
- download.sh checks if wget actually worked instead of yelling "Downloaded Shim!" at nothing
- shimupdater: makes shimrootfsmnt before mounting + p-suffix check matches real devices (/dev/mmcblk0p1 n nvme0n1p1) instead of never
