# Garmin Matrix Time

![SOURCE](.github/badges/source.svg)
[![license](https://img.shields.io/badge/license-MIT-blue)](LICENSE)
[![Garmin build](https://img.shields.io/github/actions/workflow/status/wkusnierczyk/garmin-matrix-time/build.yml?branch=main&label=Garmin%20build&logo=github)](https://github.com/wkusnierczyk/garmin-matrix-time/actions/workflows/build.yml)
[![GitHub release](https://img.shields.io/github/v/release/wkusnierczyk/garmin-matrix-time?label=GitHub%20release&logo=github&color=orange)](https://github.com/wkusnierczyk/garmin-matrix-time/releases/latest)<br/>
![LITE](.github/badges/lite.svg)
[![Connect IQ Lite](https://img.shields.io/badge/dynamic/regex?url=https%3A%2F%2Fapps.garmin.com%2Fapi%2FappsLibraryExternalServices%2Fapi%2Fasw%2Fapps%2F71aed235-c2f2-4b33-b29f-836e83497853&search=%22latestExternalVersion%22%3A%22v%3F%28%5B0-9.%5D%2B%29&replace=v%241&label=Connect%20IQ%20Lite&logo=data%3Aimage%2Fsvg%2Bxml%3Bbase64%2CPHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAxNiAxNiI%2BPHBhdGggZD0iTTggMS41IDE1IDE0LjVIMXoiIGZpbGw9IiNjMGMwYzAiIHN0cm9rZT0iI2MwYzBjMCIgc3Ryb2tlLXdpZHRoPSIxIiBzdHJva2UtbGluZWpvaW49InJvdW5kIi8%2BPC9zdmc%2B&color=007CC3)](https://apps.garmin.com/apps/71aed235-c2f2-4b33-b29f-836e83497853)
[![Lite downloads](https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fapps.garmin.com%2Fapi%2FappsLibraryExternalServices%2Fapi%2Fasw%2Fapps%2F71aed235-c2f2-4b33-b29f-836e83497853&query=%24.downloadCount&label=Lite%20downloads&suffix=%2B&logo=data%3Aimage%2Fsvg%2Bxml%3Bbase64%2CPHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAxNiAxNiI%2BPHBhdGggZD0iTTggMS41IDE1IDE0LjVIMXoiIGZpbGw9IiNjMGMwYzAiIHN0cm9rZT0iI2MwYzBjMCIgc3Ryb2tlLXdpZHRoPSIxIiBzdHJva2UtbGluZWpvaW49InJvdW5kIi8%2BPC9zdmc%2B&color=007CC3)](https://apps.garmin.com/apps/71aed235-c2f2-4b33-b29f-836e83497853)
[![Lite rating](https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fapps.garmin.com%2Fapi%2FappsLibraryExternalServices%2Fapi%2Fasw%2Fapps%2F71aed235-c2f2-4b33-b29f-836e83497853&query=%24%5B%27averageRating%27%2C%27reviewCount%27%5D&label=Lite%20rating&suffix=%20reviews&logo=data%3Aimage%2Fsvg%2Bxml%3Bbase64%2CPHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAxNiAxNiI%2BPHBhdGggZD0iTTggMS41IDE1IDE0LjVIMXoiIGZpbGw9IiNjMGMwYzAiIHN0cm9rZT0iI2MwYzBjMCIgc3Ryb2tlLXdpZHRoPSIxIiBzdHJva2UtbGluZWpvaW49InJvdW5kIi8%2BPC9zdmc%2B&color=007CC3)](https://apps.garmin.com/apps/71aed235-c2f2-4b33-b29f-836e83497853)<br/>
![PREMIUM](.github/badges/premium.svg)
[![Connect IQ Premium](https://img.shields.io/badge/dynamic/regex?url=https%3A%2F%2Fapps.garmin.com%2Fapi%2FappsLibraryExternalServices%2Fapi%2Fasw%2Fapps%2F4bd6b567-e204-4eac-8891-4be93eba6de6&search=%22latestExternalVersion%22%3A%22v%3F%28%5B0-9.%5D%2B%29&replace=v%241&label=Connect%20IQ%20Premium&logo=data%3Aimage%2Fsvg%2Bxml%3Bbase64%2CPHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAxNiAxNiI%2BPHBhdGggZD0iTTggMS41IDE1IDE0LjVIMXoiIGZpbGw9IiNjMGMwYzAiIHN0cm9rZT0iI2MwYzBjMCIgc3Ryb2tlLXdpZHRoPSIxIiBzdHJva2UtbGluZWpvaW49InJvdW5kIi8%2BPC9zdmc%2B&color=007CC3)](https://apps.garmin.com/apps/4bd6b567-e204-4eac-8891-4be93eba6de6)
[![Premium downloads](https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fapps.garmin.com%2Fapi%2FappsLibraryExternalServices%2Fapi%2Fasw%2Fapps%2F4bd6b567-e204-4eac-8891-4be93eba6de6&query=%24.downloadCount&label=Premium%20downloads&suffix=%2B&logo=data%3Aimage%2Fsvg%2Bxml%3Bbase64%2CPHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAxNiAxNiI%2BPHBhdGggZD0iTTggMS41IDE1IDE0LjVIMXoiIGZpbGw9IiNjMGMwYzAiIHN0cm9rZT0iI2MwYzBjMCIgc3Ryb2tlLXdpZHRoPSIxIiBzdHJva2UtbGluZWpvaW49InJvdW5kIi8%2BPC9zdmc%2B&color=007CC3)](https://apps.garmin.com/apps/4bd6b567-e204-4eac-8891-4be93eba6de6)

A minimalist, typography-focused Garmin Connect IQ watch face: the current time over the [Digital Rain](https://en.wikipedia.org/wiki/Digital_rain) of _The Matrix_.<br/>
![Matrix Time Premium on five watches](store/premium/graphics/MatrixTimePremiumHero-small.png)<br/>
In the Garmin Connect IQ store, on the web or in the Connect IQ app: [Matrix Time Lite](https://apps.garmin.com/apps/71aed235-c2f2-4b33-b29f-836e83497853), free, and [Matrix Time Premium](https://apps.garmin.com/apps/4bd6b567-e204-4eac-8891-4be93eba6de6), paid. The banner shows Premium.
> **Note**  
> Matrix Time is part of a [collection of unconventional Garmin watch faces](https://github.com/wkusnierczyk/garmin-watch-faces). It has been developed for fun, as a proof of concept, and as a learning experience.
> It is shared _as is_ as an open source project, with no commitment to long term maintenance and further feature development.
>
> Please use [issues](https://github.com/wkusnierczyk/garmin-matrix-time/issues) to provide bug reports or feature requests.  
> Please use [discussions](https://github.com/wkusnierczyk/garmin-matrix-time/discussions) for any other comments.
>
> All feedback is wholeheartedly welcome.

## Contents

- [Editions](#editions)
- [Devices](#devices)
- [Build](#build)
- [More](#more)

## Editions

Two apps, built from this one source tree, that install side by side. Lite is free and takes defect
fixes only; new features go to Premium. Every Premium setting can be changed in the Connect IQ app
and on the watch, and each is shown in [Settings](docs/settings.md).

| | Lite | Premium |
| :-- | :-: | :-: |
| | ![Lite](store/lite/graphics/MatrixTime4.png) | ![Premium at its defaults](store/premium/graphics/MatrixTimePremium-default.png) |
| **Digital rain** behind the time, letters only, a new pattern on every start | ✓ | ✓ |
| **The time** in SUSEMono | Regular, one size, on a black box | ExtraBold, seven sizes, filled or hollow, no box |
| **Time alignment** | centre | left, centre or right |
| **Colours** | green | 6 for the time, 9 for the rain, two of them gradients |
| **Trail length** of the rain | half the screen | a quarter, half or three quarters |
| **Date** under the time | | on or off |
| **Presets**: saved looks, back in one step | | five slots, three filled |
| **Always-on**: the time alone, moved every minute against burn-in | dimmed, twice the woken size | Extra large, at the brightness you pick |
| **Sleep mode**: dark when the watch's sleep settings say so | ✓ | ✓ |
| **About** on the watch: the version and build installed | | ✓ |
| **Price** | free | paid |

## Devices

51 Garmin products, every one with an AMOLED screen, which the rain's colour ramp needs: the epix
(Gen 2) and epix Pro, fēnix 8, 9 and E, Forerunner 165 to 970, Venu 2 to 4, Venu Sq 2 and X1,
vívoactive 5 and 6, and more. See [the list](docs/devices.md).

## Build

```sh
make build      # Lite for the epix Pro (Gen 2) 47 mm; EDITION=premium, DEVICE=<product>
make sideload   # build for the watch on the USB cable and install it there
make help       # every target and variable
```

The first build needs the Connect IQ SDK, a developer key and Git LFS, and Git LFS has to be installed
before cloning. All three, the tests and the releases are in [Development](docs/development.md).

## More

- [Product page](https://wkusnierczyk.github.io/garmin-matrix-time/): the face at a glance.
- [The face](docs/face.md): how it draws the rain and the time, always-on within the burn-in limits, and sleep mode.
- [Settings](docs/settings.md): what each edition shows, every Premium setting, the presets and About.
- [Devices](docs/devices.md): every supported watch, by screen, and why MIP screens are left out.
- [Fonts](docs/fonts.md): the typefaces, and their sizes on every screen, for each edition.
- [Graphics](docs/graphics.md): the launcher icons, the store covers, the store and README images, and the hero.
- [Development](docs/development.md): build, test, preview, sideload, CI and releases.
- [Upstream reports](docs/upstream.md): four problems in Connect IQ and libmtp, reported where they belong.
- [Changelog](CHANGELOG.md).
