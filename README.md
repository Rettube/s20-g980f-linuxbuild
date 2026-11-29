# postmarketOS + mainline Linux для Samsung Galaxy S20 4G (SM-G980F, x1slte)

Домашняя страница порта mainline-ядра и postmarketOS на Samsung Galaxy S20 4G (SM-G980F, кодовое имя x1slte, Exynos 990 / exynos9830).

Статус: ранний bring-up. Пока только загрузочный DT.

## Смежные порты Exynos 990

| Устройство | Codename | Статус mainline | Источник |
|------------|----------|-----------------|----------|
| Galaxy S20 4G | x1slte | DT только загрузочный (simplefb, RAM, кнопки) | upstream Linux ≥ 6.14 |
| Galaxy S20 5G | x1s | DT только загрузочный | upstream Linux ≥ 6.14 |
| Galaxy S20 FE | r8s | работает: дисплей DRM/KMS, GPU Panfrost, Wi-Fi QCA6390, тач, cpufreq | bshbsh404/galaxy-s20fe-mainline-linux |
| Galaxy S20 Ultra | z3s | работает: UFS root, GPU Panfrost, Wi-Fi BCM4375, звук в процессе | Bentlybro/z3s-mainline-linux |

Эти порты дают готовую загрузочную цепочку: S-Boot → S-LK → lk3rd/uniLoader → mainline Linux.

## Ссылки

- upstream DTS: `arch/arm64/boot/dts/exynos/exynos990-x1slte.dts` (Linux ≥ 6.14)
- lk3rd: github.com/exynos990-mainline/lk3rd
- uniLoader: github.com/ivoszbg/uniLoader
- z3s референс: github.com/Bentlybro/z3s-mainline-linux
- r8s референс: github.com/bshbsh404/galaxy-s20fe-mainline-linux
- exynos-linux (pmOS Duranium шаблон): github.com/exynos-linux/device-template

## Лицензия

Код порта — GPL-2.0 (как ядро Linux). Производные от Samsung DTB/прошивок — под их лицензиями, здесь не распространяются.
