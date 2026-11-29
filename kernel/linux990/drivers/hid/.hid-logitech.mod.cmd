savedcmd_drivers/hid/hid-logitech.mod := printf '%s\n'   hid-lg.o | awk '!x[$$0]++ { print("drivers/hid/"$$0) }' > drivers/hid/hid-logitech.mod
