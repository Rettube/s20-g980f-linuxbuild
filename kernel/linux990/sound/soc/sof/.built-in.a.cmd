savedcmd_sound/soc/sof/built-in.a := rm -f sound/soc/sof/built-in.a;  printf "sound/soc/sof/%s " mediatek/built-in.a | xargs aarch64-linux-gnu-ar cDPrST sound/soc/sof/built-in.a
