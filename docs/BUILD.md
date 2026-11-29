# Сборка ядра для x1slte

## Предварительные требования

- Linux-хост (x86_64 или arm64)
- Кросс-компилятор `aarch64-linux-gnu-gcc` (или нативный GCC на arm64)
- `git`, `make`, `bc`, `bison`, `flex`, `openssl-dev`, `dtc` (device-tree compiler)
- Не использовать `-j$(nproc)` — используйте `nice -n 19 make -jN` (N ≈ ядер/2)

## 1. Клонировать базовое ядро

```bash
cd ~/s20-g980f-port/kernel
git clone https://github.com/exynos990-mainline/linux.git linux990
cd linux990
# Ветка с уже влитой поддержкой exynos990/x1slte (mainline >= 6.14)
git checkout <убедиться, что есть exynos990-x1slte.dts>
```

## 2. Наложить патчи

```bash
cd ~/s20-g980f-port/kernel/linux990
patch -p1 < ../patches/linux990-working-tree.patch
# panfrost G77, если не вошёл в working-tree patch
patch -p1 < ../patches/panfrost-g77-r0p1.patch
```

Патчи пока нужно собрать из референсов:
- `Bentlybro/z3s-mainline-linux/kernel/patches/linux990-working-tree.patch` (UFS, microSD, ACPM, Panfrost)
- `bshbsh404/galaxy-s20fe-mainline-linux/kernel/patches/` (r8s-специфичные)

## 3. Скопировать Device Tree и конфиг

```bash
cp ~/s20-g980f-port/dts/exynos990-x1slte.dts arch/arm64/boot/dts/exynos/
# exynos990-x1s-common.dtsi уже есть в upstream >= 6.14
cat ~/s20-g980f-port/config/linux990-x1slte.config >> .config
make ARCH=arm64 olddefconfig
```

## 4. Собрать

```bash
make ARCH=arm64 CROSS_COMPILE=aarch64-linux-gnu- \
     KBUILD_BUILD_VERSION="1-postmarketOS" \
     Image dtbs modules -j6
```

Результат:
- `arch/arm64/boot/Image`
- `arch/arm64/boot/dts/exynos/exynos990-x1slte.dtb`
- `arch/arm64/boot/Image.gz` (для mkbootimg/lk3rd)

## 5. Проверить DTB

```bash
dtc -I dtb -O dts -o x1slte.check.dts arch/arm64/boot/dts/exynos/exynos990-x1slte.dtb
grep -E "model|compatible|memory" x1slte.check.dts | head
```

## 6. Упаковка boot-образа

Для lk3rd (стандартный AOSP mkbootimg v2):

```bash
mkbootimg --kernel arch/arm64/boot/Image.gz \
          --dtb arch/arm64/boot/dts/exynos/exynos990-x1slte.dtb \
          --ramdisk initramfs.img \
          --header 2 \
          --output boot-lk3rd.img
```

Для Samsung S-LK (edstorage формат с DTBO-таблицей) — см. `z3s-mainline-linux/bootloader/pack-uniloader-z3s.py`, адаптировать под x1slte.
