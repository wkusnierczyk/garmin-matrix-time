# Fonts

The Matrix Time watch face uses custom fonts:

* [Norfok Matrix Code NFI](https://www.norfok.com) for the digital raing glyphs.
* [SUSEMono Regular](https://fonts.google.com/specimen/SUSE+Mono) for the current time in Lite, at two sizes: the smaller one on the woken screen, and one twice as large on the always-on screen, where the time is all that is drawn and legibility matters most.
* SUSEMono ExtraBold, a static weight-800 instance of the same [variable font](https://fonts.google.com/specimen/SUSE+Mono) under the same SIL Open Font License, for the current time in Premium, at every size; see the Premium table below.

> The development of Garmin watch faces motivated the implementation of two useful tools:
> * A TTF to FNT+PNG converter ([`ttf2bmp`](https://github.com/wkusnierczyk/ttf2bmp)).  
> Garmin watches use non-scalable fixed-size bitmap fonts, and cannot handle variable size True Type fonts directly.
> * An font scaler automation tool ([`garmin-font-scaler`](https://github.com/wkusnierczyk/garmin-font-scaler)).  
> Garmin watches come in a variety of shapes and resolutions, and bitmap fonts need to be scaled for each device proportionally to its resolution.

The font development proceeded as follows:

* The fonts were downloaded from [Google Fonts](https://fonts.google.com/) as True Type  (`.ttf`) fonts.
* The fonts were converted to bitmaps as `.fnt` and `.png` pairs using the open source command-line [`ttf2bmp`](https://github.com/wkusnierczyk/ttf2bmp) converter.
* The font sizes were established on a Garmin epix™ Pro (Gen 2) 47mm watch, 416x416 pixel screen resolution.
This is the reference resolution declared in `resources/fonts/resolutions.json`, and the device the watch face is
verified on; sizes for all other resolutions are derived from it proportionally by the font scaler.
* The fonts were then scaled proportionally to match other screen sizes available on Garmin watches using the [`garmin-font-scaler`](https://github.com/wkusnierczyk/garmin-font-scaler) tool.

## Lite's sizes

The table below lists all font sizes provided for the supported screen resolutions.

| Resolution |   Shape   |  Element   |       Font       | Size |
| ---------: | :-------- | :--------- | :--------------- | ---: |
|  320 x 360 | rectangle | Matrix     | MatrixCodeNFI    |   21 |
|  320 x 360 | rectangle | Time       | SUSEMono regular |   21 |
|  320 x 360 | rectangle | Time large | SUSEMono regular |   42 |
|  360 x 360 | round     | Matrix     | MatrixCodeNFI    |   23 |
|  360 x 360 | round     | Time       | SUSEMono regular |   23 |
|  360 x 360 | round     | Time large | SUSEMono regular |   47 |
|  390 x 390 | round     | Matrix     | MatrixCodeNFI    |   25 |
|  390 x 390 | round     | Time       | SUSEMono regular |   25 |
|  390 x 390 | round     | Time large | SUSEMono regular |   51 |
|  416 x 416 | round     | Matrix     | MatrixCodeNFI    |   27 |
|  416 x 416 | round     | Time       | SUSEMono regular |   27 |
|  416 x 416 | round     | Time large | SUSEMono regular |   54 |
|  454 x 454 | round     | Matrix     | MatrixCodeNFI    |   29 |
|  454 x 454 | round     | Time       | SUSEMono regular |   29 |
|  454 x 454 | round     | Time large | SUSEMono regular |   59 |
|  466 x 466 | round     | Matrix     | MatrixCodeNFI    |   30 |
|  466 x 466 | round     | Time       | SUSEMono regular |   30 |
|  466 x 466 | round     | Time large | SUSEMono regular |   60 |
|  448 x 486 | rectangle | Matrix     | MatrixCodeNFI    |   29 |
|  448 x 486 | rectangle | Time       | SUSEMono regular |   29 |
|  448 x 486 | rectangle | Time large | SUSEMono regular |   58 |

## Lite's sizes by element

The same sizes, one row per font and one column per screen, the reference first:

|  Element   |       Font       | round<br/>416x416 | round<br/>360x360 | round<br/>390x390 | round<br/>454x454 | round<br/>466x466 | rectangle<br/>320x360 | rectangle<br/>448x486 |
| :--------- | :--------------- | ----------------: | ----------------: | ----------------: | ----------------: | ----------------: | --------------------: | --------------------: |
| Matrix     | MatrixCodeNFI    |                27 |                23 |                25 |                29 |                30 |                    21 |                    29 |
| Time       | SUSEMono regular |                27 |                23 |                25 |                29 |                30 |                    21 |                    29 |
| Time large | SUSEMono regular |                54 |                47 |                51 |                59 |                60 |                    42 |                    58 |

## Premium's sizes

The Premium time sizes are all drawn in **SUSEMono ExtraBold**, weight 800, where Lite draws
Regular: on the woken screen and the always-on one, filled and hollow. It is the same typeface in a
heavier weight, and just as monospace, so every character of the time is one equal cell, and the
time changes width only when its hour gains or loses a digit. Unlike Lite, Premium does not pad the
hour to five cells; see **Time alignment** under [Premium settings](settings.md#premium-settings). The weight
is a static instance of the variable font Google Fonts publishes, made with
[`fonttools`](https://github.com/fonttools/fonttools):

```bash
fonttools varLib.instancer "SUSEMono[wght].ttf" wght=800 --update-name-table -o SUSEMono-ExtraBold.ttf
```

Premium's twelve time fonts are therefore all its own. The generated size table below names them
by font id, and the ids predate the names the [time size setting](settings.md#premium-settings) gives the
sizes, which moved two steps down when Extra large and Extra extra large were added. The ids
stayed, since two of them override Lite's. This mapping is written by hand, and so carries no sizes:

| Time size | Element |
| :-- | :-- |
| Extra extra small | Time |
| Extra small | Time medium |
| Small | Time large |
| Medium | Time extra large |
| Large | Time extra extra large |
| Extra large | Time huge |
| Extra extra large | Time extra huge |

Extra extra small and Small are Lite's Time and Time large at the same sizes and under the same
ids, so Premium's bitmaps replace Lite's rather than joining them, and Lite's Regular bitmaps are
not compiled into the Premium app. The other five sizes are ones Lite does not have. The remaining
five fonts are the hollow time of the [time style setting](settings.md#premium-settings): Small to Extra extra
large again, drawn as an outline, and named as their filled twins with *hollow* added.
Their stroke is 1.2 pixels at the reference, scaled per resolution like the size, which is the
Stroke column. All twelve are configured in `premium/resources/fonts/` and generated into
`premium/resources-<family>/` by `garmin-font-scaler --project-dir premium`, from the same reference
resolution. The size table below is the scaler's, written here as Lite's is; see
[Regenerating the tables](#regenerating-the-tables).
The date of the [date setting](settings.md#premium-settings) is drawn in the Extra extra small font, which
holds a hyphen for it besides the time's digits and colon; it has no font of its own, because
the scaler names a bitmap by typeface and size, and a date font at that size would overwrite the
time's bitmap.

| Resolution |   Shape   |            Element            |            Font            | Size | Stroke |
| ---------: | :-------- | :---------------------------- | :------------------------- | ---: | -----: |
|  320 x 360 | rectangle | Time                          | SUSEMono extrabold         |   21 |        |
|  320 x 360 | rectangle | Time extra extra large        | SUSEMono extrabold         |   63 |        |
|  320 x 360 | rectangle | Time extra extra large hollow | SUSEMono extrabold, hollow |   63 |   0.92 |
|  320 x 360 | rectangle | Time extra huge               | SUSEMono extrabold         |   85 |        |
|  320 x 360 | rectangle | Time extra huge hollow        | SUSEMono extrabold, hollow |   85 |   0.92 |
|  320 x 360 | rectangle | Time extra large              | SUSEMono extrabold         |   52 |        |
|  320 x 360 | rectangle | Time extra large hollow       | SUSEMono extrabold, hollow |   52 |   0.92 |
|  320 x 360 | rectangle | Time huge                     | SUSEMono extrabold         |   74 |        |
|  320 x 360 | rectangle | Time huge hollow              | SUSEMono extrabold, hollow |   74 |   0.92 |
|  320 x 360 | rectangle | Time large                    | SUSEMono extrabold         |   42 |        |
|  320 x 360 | rectangle | Time large hollow             | SUSEMono extrabold, hollow |   42 |   0.92 |
|  320 x 360 | rectangle | Time medium                   | SUSEMono extrabold         |   31 |        |
|  360 x 360 | round     | Time                          | SUSEMono extrabold         |   23 |        |
|  360 x 360 | round     | Time extra extra large        | SUSEMono extrabold         |   71 |        |
|  360 x 360 | round     | Time extra extra large hollow | SUSEMono extrabold, hollow |   71 |   1.04 |
|  360 x 360 | round     | Time extra huge               | SUSEMono extrabold         |   95 |        |
|  360 x 360 | round     | Time extra huge hollow        | SUSEMono extrabold, hollow |   95 |   1.04 |
|  360 x 360 | round     | Time extra large              | SUSEMono extrabold         |   59 |        |
|  360 x 360 | round     | Time extra large hollow       | SUSEMono extrabold, hollow |   59 |   1.04 |
|  360 x 360 | round     | Time huge                     | SUSEMono extrabold         |   83 |        |
|  360 x 360 | round     | Time huge hollow              | SUSEMono extrabold, hollow |   83 |   1.04 |
|  360 x 360 | round     | Time large                    | SUSEMono extrabold         |   47 |        |
|  360 x 360 | round     | Time large hollow             | SUSEMono extrabold, hollow |   47 |   1.04 |
|  360 x 360 | round     | Time medium                   | SUSEMono extrabold         |   35 |        |
|  390 x 390 | round     | Time                          | SUSEMono extrabold         |   25 |        |
|  390 x 390 | round     | Time extra extra large        | SUSEMono extrabold         |   77 |        |
|  390 x 390 | round     | Time extra extra large hollow | SUSEMono extrabold, hollow |   77 |   1.12 |
|  390 x 390 | round     | Time extra huge               | SUSEMono extrabold         |  103 |        |
|  390 x 390 | round     | Time extra huge hollow        | SUSEMono extrabold, hollow |  103 |   1.12 |
|  390 x 390 | round     | Time extra large              | SUSEMono extrabold         |   64 |        |
|  390 x 390 | round     | Time extra large hollow       | SUSEMono extrabold, hollow |   64 |   1.12 |
|  390 x 390 | round     | Time huge                     | SUSEMono extrabold         |   90 |        |
|  390 x 390 | round     | Time huge hollow              | SUSEMono extrabold, hollow |   90 |   1.12 |
|  390 x 390 | round     | Time large                    | SUSEMono extrabold         |   51 |        |
|  390 x 390 | round     | Time large hollow             | SUSEMono extrabold, hollow |   51 |   1.12 |
|  390 x 390 | round     | Time medium                   | SUSEMono extrabold         |   38 |        |
|  416 x 416 | round     | Time                          | SUSEMono extrabold         |   27 |        |
|  416 x 416 | round     | Time extra extra large        | SUSEMono extrabold         |   82 |        |
|  416 x 416 | round     | Time extra extra large hollow | SUSEMono extrabold, hollow |   82 |    1.2 |
|  416 x 416 | round     | Time extra huge               | SUSEMono extrabold         |  110 |        |
|  416 x 416 | round     | Time extra huge hollow        | SUSEMono extrabold, hollow |  110 |    1.2 |
|  416 x 416 | round     | Time extra large              | SUSEMono extrabold         |   68 |        |
|  416 x 416 | round     | Time extra large hollow       | SUSEMono extrabold, hollow |   68 |    1.2 |
|  416 x 416 | round     | Time huge                     | SUSEMono extrabold         |   96 |        |
|  416 x 416 | round     | Time huge hollow              | SUSEMono extrabold, hollow |   96 |    1.2 |
|  416 x 416 | round     | Time large                    | SUSEMono extrabold         |   54 |        |
|  416 x 416 | round     | Time large hollow             | SUSEMono extrabold, hollow |   54 |    1.2 |
|  416 x 416 | round     | Time medium                   | SUSEMono extrabold         |   40 |        |
|  454 x 454 | round     | Time                          | SUSEMono extrabold         |   29 |        |
|  454 x 454 | round     | Time extra extra large        | SUSEMono extrabold         |   89 |        |
|  454 x 454 | round     | Time extra extra large hollow | SUSEMono extrabold, hollow |   89 |   1.31 |
|  454 x 454 | round     | Time extra huge               | SUSEMono extrabold         |  120 |        |
|  454 x 454 | round     | Time extra huge hollow        | SUSEMono extrabold, hollow |  120 |   1.31 |
|  454 x 454 | round     | Time extra large              | SUSEMono extrabold         |   74 |        |
|  454 x 454 | round     | Time extra large hollow       | SUSEMono extrabold, hollow |   74 |   1.31 |
|  454 x 454 | round     | Time huge                     | SUSEMono extrabold         |  105 |        |
|  454 x 454 | round     | Time huge hollow              | SUSEMono extrabold, hollow |  105 |   1.31 |
|  454 x 454 | round     | Time large                    | SUSEMono extrabold         |   59 |        |
|  454 x 454 | round     | Time large hollow             | SUSEMono extrabold, hollow |   59 |   1.31 |
|  454 x 454 | round     | Time medium                   | SUSEMono extrabold         |   44 |        |
|  466 x 466 | round     | Time                          | SUSEMono extrabold         |   30 |        |
|  466 x 466 | round     | Time extra extra large        | SUSEMono extrabold         |   92 |        |
|  466 x 466 | round     | Time extra extra large hollow | SUSEMono extrabold, hollow |   92 |   1.34 |
|  466 x 466 | round     | Time extra huge               | SUSEMono extrabold         |  123 |        |
|  466 x 466 | round     | Time extra huge hollow        | SUSEMono extrabold, hollow |  123 |   1.34 |
|  466 x 466 | round     | Time extra large              | SUSEMono extrabold         |   76 |        |
|  466 x 466 | round     | Time extra large hollow       | SUSEMono extrabold, hollow |   76 |   1.34 |
|  466 x 466 | round     | Time huge                     | SUSEMono extrabold         |  108 |        |
|  466 x 466 | round     | Time huge hollow              | SUSEMono extrabold, hollow |  108 |   1.34 |
|  466 x 466 | round     | Time large                    | SUSEMono extrabold         |   60 |        |
|  466 x 466 | round     | Time large hollow             | SUSEMono extrabold, hollow |   60 |   1.34 |
|  466 x 466 | round     | Time medium                   | SUSEMono extrabold         |   45 |        |
|  448 x 486 | rectangle | Time                          | SUSEMono extrabold         |   29 |        |
|  448 x 486 | rectangle | Time extra extra large        | SUSEMono extrabold         |   88 |        |
|  448 x 486 | rectangle | Time extra extra large hollow | SUSEMono extrabold, hollow |   88 |   1.29 |
|  448 x 486 | rectangle | Time extra huge               | SUSEMono extrabold         |  118 |        |
|  448 x 486 | rectangle | Time extra huge hollow        | SUSEMono extrabold, hollow |  118 |   1.29 |
|  448 x 486 | rectangle | Time extra large              | SUSEMono extrabold         |   73 |        |
|  448 x 486 | rectangle | Time extra large hollow       | SUSEMono extrabold, hollow |   73 |   1.29 |
|  448 x 486 | rectangle | Time huge                     | SUSEMono extrabold         |  103 |        |
|  448 x 486 | rectangle | Time huge hollow              | SUSEMono extrabold, hollow |  103 |   1.29 |
|  448 x 486 | rectangle | Time large                    | SUSEMono extrabold         |   58 |        |
|  448 x 486 | rectangle | Time large hollow             | SUSEMono extrabold, hollow |   58 |   1.29 |
|  448 x 486 | rectangle | Time medium                   | SUSEMono extrabold         |   43 |        |

## Premium's sizes by element

The same sizes, one row per font and one column per screen, the reference first. A hollow font's
Font gives its stroke at the reference:

|            Element            |              Font              | round<br/>416x416 | round<br/>360x360 | round<br/>390x390 | round<br/>454x454 | round<br/>466x466 | rectangle<br/>320x360 | rectangle<br/>448x486 |
| :---------------------------- | :----------------------------- | ----------------: | ----------------: | ----------------: | ----------------: | ----------------: | --------------------: | --------------------: |
| Time                          | SUSEMono extrabold             |                27 |                23 |                25 |                29 |                30 |                    21 |                    29 |
| Time medium                   | SUSEMono extrabold             |                40 |                35 |                38 |                44 |                45 |                    31 |                    43 |
| Time large                    | SUSEMono extrabold             |                54 |                47 |                51 |                59 |                60 |                    42 |                    58 |
| Time extra large              | SUSEMono extrabold             |                68 |                59 |                64 |                74 |                76 |                    52 |                    73 |
| Time extra extra large        | SUSEMono extrabold             |                82 |                71 |                77 |                89 |                92 |                    63 |                    88 |
| Time huge                     | SUSEMono extrabold             |                96 |                83 |                90 |               105 |               108 |                    74 |                   103 |
| Time extra huge               | SUSEMono extrabold             |               110 |                95 |               103 |               120 |               123 |                    85 |                   118 |
| Time large hollow             | SUSEMono extrabold, hollow 1.2 |                54 |                47 |                51 |                59 |                60 |                    42 |                    58 |
| Time extra large hollow       | SUSEMono extrabold, hollow 1.2 |                68 |                59 |                64 |                74 |                76 |                    52 |                    73 |
| Time extra extra large hollow | SUSEMono extrabold, hollow 1.2 |                82 |                71 |                77 |                89 |                92 |                    63 |                    88 |
| Time huge hollow              | SUSEMono extrabold, hollow 1.2 |                96 |                83 |                90 |               105 |               108 |                    74 |                   103 |
| Time extra huge hollow        | SUSEMono extrabold, hollow 1.2 |               110 |                95 |               103 |               120 |               123 |                    85 |                   118 |

## Regenerating the tables

All four size tables on this page are **generated output** of `garmin-font-scaler`; do not edit them
by hand. The scaler writes its tables as a whole file only, so
[`tools/font-tables.py`](../tools/font-tables.py) runs it for each edition with `--table` into a
temporary file, takes its *Font sizes by element* and *Font sizes by resolution* tables, and puts each
in place of the table under the edition's heading for it here, leaving the rest of the page alone. From the repository root:

```bash
python3 tools/font-tables.py           # regenerate both editions' fonts and write all four tables here
python3 tools/font-tables.py --check   # compare all four with the scaler's, changing nothing
```

A write run is the scaler's ordinary run, `garmin-font-scaler` for Lite and
`garmin-font-scaler --project-dir premium` for Premium, so it regenerates the bitmaps as well: after
one that changes them, copy `resources-round-416x416/fonts/` over `resources/fonts/`, which the
scaler leaves alone. `--check` runs the scaler on a temporary copy of each edition's
`resources/fonts/`, so it writes nothing in the tree. `make check-fonts` needs no scaler: it rebuilds
all four tables from the configuration as the scaler writes them, and requires each, under its
heading here, to be that line for line: the header, every column of every row, and no row missing,
extra or repeated.

The hollow fonts need `garmin-font-scaler` 0.3.0 and `ttf2bmp` 0.3.0 or later, the first versions with
`stroke`.

The scaler writes under `--project-dir` whatever `--resources-dir` says, which is why Premium's fonts are
generated with `--project-dir premium` and not by pointing the scaler at Premium's configuration from the
root: that overwrites Lite's generated `fonts.xml` in every family directory.
