# postmarketOS + mainline Linux port for Samsung Galaxy S20 4G (SM-G980F, x1slte)

Это домашняя страница порта mainline ядра Linux и postmarketOS на Samsung Galaxy S20 4G (SM-G980F, codename **x1slte**, Exynos 990 / exynos9830).

## Статус: ранняя подготовка (bring-up)

Ядро: **mainline Linux 6.12+** (база `exynos990-mainline`), ディ스pley через simplefb/DT, UFS через ACPM/S2MPS19, тач через S2DOS05, Wi-Fi BCM4375 через PCIe.
Дистрибутив: **postmarketOS** (классический pmbootstrap-образ или Duranium).

> ⚠️ **Внимание:** разблокировка загрузчика Samsung безвозвратно сжигает предохранитель Knox (гарантия, Samsung Pay, Secure Folder — навсегда). Перед началом убедитесь, что в `Для разработчиков` есть пункт "Разблокировка OEM" и версия загрузчика ≤ 9 (5-й символ с конца номера сборки).

## Что уже известно (из смежных портов Exynos 990)

| Устройство | Codename | Статус mainline | Источник |
|------------|----------|-----------------|----------|
| Galaxy S20 4G | x1slte | DT только загрузочный (simplefb, RAM, кнопки) | upstream Linux ≥6.14 |
| Galaxy S20 5G | x1s | DT только загрузочный | upstream Linux ≥6.14 |
| Galaxy S20 FE | r8s | работает: дисплей DRM/KMS, GPU Panfrost, Wi-Fi QCA6390, тач, cpufreq | bshbsh404/galaxy-s20fe-mainline-linux |
| Galaxy S20 Ultra | z3s | работает: UFS root, GPU Panfrost, Wi-Fi BCM4375, звук в процессе | Bentlybro/z3s-mainline-linux |

Эти порты дают готовую загрузочную цепочку: **S-Boot → S-LK → lk3rd/uniLoader → mainline Linux**.

## Структура репозитория

```
kernel/         — патчи и конфиг ядра (на базе exynos990-mainline 6.12)
patches/        — набор патчей поверх базового ядра
dts/            — устройственное дерево exynos990-x1slte.dts и include-файлы
config/         — фрагменты конфигурации ядра
bootloader/     — uniLoader / lk3rd конфиги и скрипты сборки образа
rootfs/         — glue для postmarketOS rootfs (systemd-юниты, скрипты)
docs/           — документация: HARDWARE.md, PLAN.md, BUILD.md, FLASH.md
tools/          — опрос оборудования через adb, распаковка DTB/DTBO
pmaports/       — device-апорт и ядерный aport для postmarketOS
```

## Первые шаги (для владельца устройства)

1. **Проверьте разблокировку:** Настройки → О телефоне → Программное обеспечение → (7 раз на Номер сборки) → Для разработчиков → Разблокировка OEM. Если пункта нет — порт невозможен на этой прошивке.
2. **Запишите номер сборки** (например, `G980FXXU...`) — 5-й символ с конца = версия загрузчика.
3. **Снимите дампы разделов** через adb (root нужен): `boot`, `dtbo`, `vbmeta`, `super`, `userdata`.
4. **Запустите `tools/survey.sh`** на телефоне — соберёт аппаратную карту (DT, clocks, pinctrl, разъёмы).
5. **Соберите ядро** по `docs/BUILD.md`, прошейте через `docs/FLASH.md` (Heimdall/Odin → только `boot`, `lk3rd`, `userdata`).

## Ссылки

- upstream DTS: `arch/arm64/boot/dts/exynos/exynos990-x1slte.dts` (Linux ≥6.14)
- lk3rd: github.com/exynos990-mainline/lk3rd
- uniLoader: github.com/ivoszbg/uniLoader
- z3s референс: github.com/Bentlybro/z3s-mainline-linux
- r8s референс: github.com/bshbsh404/galaxy-s20fe-mainline-linux
- exynos-linux (pmOS Duranium шаблон): github.com/exynos-linux/device-template

## Лицензия

Код порта — GPL-2.0 (как ядро Linux). Производные от Samsung DTB/прошивок — под их лицензиями, не распространяются здесь.
