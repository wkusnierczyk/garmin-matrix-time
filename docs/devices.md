# Devices

Matrix Time runs on 51 Garmin watches, every one with an AMOLED screen. The supported products are
listed in [`manifest.xml`](../manifest.xml), and Premium's
[`manifest-premium.xml`](../manifest-premium.xml) lists the same ones: `make check-manifests` fails if
the two differ.

**AMOLED only.** The digital rain is a colour ramp of many steps: each column fades from its bright
head to black along its trail. A memory-in-pixel (MIP) screen has too few colours to draw that ramp,
which shows as visible bands, and on a 1-bit screen it means nothing at all. So the criterion is the
screen, not the watch's age: watches released in 2026 with MIP screens are left out, and older AMOLED
watches are supported. `make sideload` refuses a watch the manifest does not list, MIP or not.

AMOLED has a cost of its own, burn-in. In always-on mode Garmin's burn-in protector blanks the screen
if more than 10% of its pixels are lit, or if any pixel stays lit for longer than three minutes. The
rain fails both, so the always-on screen shows the time alone, moved every minute; see
[How the face draws](settings.md#how-the-face-draws).

| Screen | Products | Watches |
| :-- | --: | :-- |
| Round 360 | 2 | Forerunner 265s, Venu 2S |
| Round 390 | 19 | Approach S50, Approach S70 42 mm, Descent G2, Descent Mk3 43 mm / Mk3i 43 mm, epix Pro (Gen 2) 42 mm, Forerunner 70, Forerunner 165 and 165 Music, Forerunner 170 and 170 Music, Forerunner 570 42 mm, Instinct 3 AMOLED 45 mm, Instinct Crossover AMOLED, MARQ (Gen 2) Athlete / Adventurer / Captain / Golfer / Carbon / Commander Carbon, MARQ (Gen 2) Aviator, Venu 3S, Venu 4 41 mm, vívoactive 5, vívoactive 6 |
| Round 416 | 12 | D2 Air X10, D2 Mach 1, epix (Gen 2) / quatix 7 Sapphire, epix Pro (Gen 2) 47 mm / quatix 7 Pro, fēnix 8 43 mm, fēnix 9 43 mm, fēnix 9 Pro 43 mm, fēnix E, Forerunner 265, Instinct 3 AMOLED 50 mm, Venu 2, Venu 2 Plus |
| Round 454 | 14 | Approach S70 47 mm, D2 Mach 2, D2 Mach 2 Pro, Descent Mk3i 51 mm, epix Pro (Gen 2) 51 mm / D2 Mach 1 Pro / tactix 7 AMOLED, fēnix 8 47/51 mm / tactix 8 / quatix 8, fēnix 8 Pro 47/51 mm / MicroLED / quatix 8 Pro, fēnix 9 47/51 mm, fēnix 9 Pro 47 mm, Forerunner 570 47 mm, Forerunner 965, Forerunner 970, Venu 3, Venu 4 45 mm / D2 Air X15 |
| Round 466 | 1 | fēnix 9 Pro 51 mm |
| Rectangular 320 × 360 | 2 | Venu Sq 2, Venu Sq 2 Music |
| Rectangular 448 × 486 | 1 | Venu X1 |

A product is one entry in the manifest; several watches can share one, as the names joined by `/`
do. Every screen in the table has its own set of bitmap fonts ([Fonts](fonts.md)), and every product
its own launcher icon ([Launcher icon](graphics.md#launcher-icon)), since the icon size is set per
device, not per screen.
