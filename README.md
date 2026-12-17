# Garmin Matrix Time

[![build](https://github.com/wkusnierczyk/garmin-matrix-time/actions/workflows/build.yml/badge.svg)](https://github.com/wkusnierczyk/garmin-matrix-time/actions/workflows/build.yml)
[![Connect IQ Lite](https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fapps.garmin.com%2Fapi%2FappsLibraryExternalServices%2Fapi%2Fasw%2Fapps%2F71aed235-c2f2-4b33-b29f-836e83497853&query=%24.latestExternalVersion&label=Connect%20IQ%20Lite&logo=garmin&color=007CC3)](https://apps.garmin.com/apps/71aed235-c2f2-4b33-b29f-836e83497853)
[![Connect IQ Premium](https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fapps.garmin.com%2Fapi%2FappsLibraryExternalServices%2Fapi%2Fasw%2Fapps%2F4bd6b567-e204-4eac-8891-4be93eba6de6&query=%24.latestExternalVersion&label=Connect%20IQ%20Premium&prefix=v&logo=garmin&color=007CC3)](https://apps.garmin.com/apps/4bd6b567-e204-4eac-8891-4be93eba6de6)
[![Lite rating](https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fapps.garmin.com%2Fapi%2FappsLibraryExternalServices%2Fapi%2Fasw%2Fapps%2F71aed235-c2f2-4b33-b29f-836e83497853&query=%24%5B%27averageRating%27%2C%27reviewCount%27%5D&label=Lite%20rating&suffix=%20reviews&logo=garmin&color=007CC3)](https://apps.garmin.com/apps/71aed235-c2f2-4b33-b29f-836e83497853)
[![Lite downloads](https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fapps.garmin.com%2Fapi%2FappsLibraryExternalServices%2Fapi%2Fasw%2Fapps%2F71aed235-c2f2-4b33-b29f-836e83497853&query=%24.downloadCount&label=Lite%20downloads&suffix=%2B&logo=garmin&color=007CC3)](https://apps.garmin.com/apps/71aed235-c2f2-4b33-b29f-836e83497853)
[![Premium downloads](https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fapps.garmin.com%2Fapi%2FappsLibraryExternalServices%2Fapi%2Fasw%2Fapps%2F4bd6b567-e204-4eac-8891-4be93eba6de6&query=%24.downloadCount&label=Premium%20downloads&suffix=%2B&logo=garmin&color=007CC3)](https://apps.garmin.com/apps/4bd6b567-e204-4eac-8891-4be93eba6de6)
[![license](https://img.shields.io/badge/license-MIT-blue)](LICENSE)
[![GitHub release](https://img.shields.io/github/v/release/wkusnierczyk/garmin-matrix-time?label=GitHub%20release&logo=github)](https://github.com/wkusnierczyk/garmin-matrix-time/releases/latest)<br/>
A minimalist, elegant, nerdy, typography-focused Garmin Connect IQ watch face that displays the current time with the Digital Rain design in the background.<br/>
![Matrix Time Premium](store/premium/graphics/MatrixTimePremiumHero-small.png)<br/>
The banner shows Premium, the paid edition. Both editions are in the Garmin Connect IQ store, the free
[Lite](https://apps.garmin.com/apps/71aed235-c2f2-4b33-b29f-836e83497853) and the paid
[Premium](https://apps.garmin.com/apps/4bd6b567-e204-4eac-8891-4be93eba6de6), on the web or through
the Connect IQ mobile app; see [Editions](#editions) for what each one offers. What changed
between releases is in [`CHANGELOG.md`](CHANGELOG.md).
> **Note**  
> Matrix Time is part of a [collection of unconventional Garmin watch faces](https://github.com/wkusnierczyk/garmin-watch-faces). It has been developed for fun, as a proof of concept, and as a learning experience.
> It is shared _as is_ as an open source project, with no commitment to long term maintenance and further feature development.
>
> Please use [issues](https://github.com/wkusnierczyk/garmin-matrix-time/issues) to provide bug reports or feature requests.  
> Please use [discussions](https://github.com/wkusnierczyk/garmin-matrix-time/discussions) for any other comments.
>
> All feedback is wholeheartedly welcome.

## Table of Contents

- [Matrix time](#matrix-time)
- [Editions](#editions)
- [Features](#features)
  - [Premium settings](#premium-settings)
- [Fonts](#fonts)
- [Launcher icon](#launcher-icon)
  - [Premium launcher icon](#premium-launcher-icon)
- [Store and README images](#store-and-readme-images)
- [Build, test, deploy](#build-test-deploy)
  - [Git LFS](#git-lfs)
  - [A developer key](#a-developer-key)
  - [From Visual Studio Code](#from-visual-studio-code)
  - [From the command line](#from-the-command-line)
  - [Previewing the settings](#previewing-the-settings)
  - [Editions in the build](#editions-in-the-build)
  - [Unit tests](#unit-tests)
  - [Sideloading to the watch](#sideloading-to-the-watch)
  - [Continuous integration](#continuous-integration)
  - [Releases](#releases)
- [Upstream bug reports](#upstream-bug-reports)
  - [Connect IQ: `Properties.getValue` takes the app down when no property is declared](#connect-iq-propertiesgetvalue-takes-the-app-down-when-no-property-is-declared)
  - [Connect IQ: `onUpdate` runs in always-on before `onEnterSleep`](#connect-iq-onupdate-runs-in-always-on-before-onentersleep)
  - [libmtp: one Garmin USB id listed twice, under a misspelled name](#libmtp-one-garmin-usb-id-listed-twice-under-a-misspelled-name)
  - [Connect IQ store: the app version is free text, unchecked against the bundle](#connect-iq-store-the-app-version-is-free-text-unchecked-against-the-bundle)

<sub>**Navigation:** ↑↑ table of contents · ↑ parent section · ← previous at this level · ↓ subsection · next at this level →</sub>

## Matrix time
<sub>[↑↑ TOC](#table-of-contents) · [Editions →](#editions)</sub>


Matrix Time displays the current time as digits with [Digital Rain](https://en.wikipedia.org/wiki/Digital_rain) in the background.

**Stepped, not smooth**  
Every frame advances each column of rain by exactly one row, and a watch face is given about one frame a second while the watch is awake: that is how often `onUpdate` is called. The rain therefore steps rather than flows. It also steps only while the watch is awake, because the always-on screen leaves the rain out altogether; see **Always-on display** below. The callback that would add frames in low power, `onPartialUpdate`, is a memory-in-pixel mechanism and is deliberately not implemented here: on an AMOLED product it is the burn-in protector, not the frame rate, that decides what the always-on screen may draw.

**Letters only**  
The rain is drawn from the letters `a`-`z` alone. Matrix Code NFI maps letters to katakana-style glyphs but draws digits as recognisable digits, so a charset including `0`-`9` scattered numerals through the rain that competed with the clock for attention. The time is the only number on the screen.

**A different start each time**  
The initial pattern of glyphs and the starting position of each falling column are random, and seeded from both the current time and how long the watch has been switched on, so the rain begins differently on every launch. Two watches side by side do not fall into step, even if they are started at the same moment — they will have been awake for different lengths of time.

**Rain grid**  
The rain glyphs sit on a fixed grid rather than being set as text. Matrix Code NFI is a proportional typeface — its letters vary by around half again in width — so the grid cell is as wide as the widest glyph in the charset, which keeps neighbouring glyphs from touching whatever falls where. That makes the rain slightly sparser than a grid sized to an average letter, and it is the reason the column count is what it is at each resolution.

**Round screens**  
The rain is laid out on a rectangular grid, so on a round watch the corners of that grid fall off the glass and are never drawn. A cell is kept when the cell itself overlaps the visible disc, not merely when its centre does, so the rain reaches the rim at every round resolution instead of stopping a cell short of it.

**Always-on display**  
Every supported device has an AMOLED screen, and Garmin's burn-in protector blanks the display in always-on mode if more than 10% of the pixels are lit, or if any pixel stays lit for longer than three minutes. A full-screen digital rain fails both tests, so the rain is not drawn while the watch is in low-power mode: the always-on screen shows the time alone, shifted to a different corner of a small square every minute. Lite dims it to two thirds of its normal brightness; Premium draws it at full brightness by default, and its **Always-on brightness** setting can dim it the same way. The shift is wide enough to carry each stroke clear of where it stood a minute earlier, so no pixel stays lit long enough to trip the protector. Lite draws the always-on time filled, at twice the size of its woken time. Premium draws it filled at the Extra large size, whatever the time size and style chosen for the woken screen, so it is larger than the woken time at the five sizes below Extra large, the same size at Extra large, and smaller at Extra extra large. Premium's larger, heavier time also moves further each minute: it is shifted a tenth of the screen width each way from the centre, where Lite's is shifted a sixteenth, because at a twelfth a few pixels of the Extra large time stay lit for three minutes. At a tenth the time still stays well inside the glass at every corner of the square. Simulated over a full day in both clock modes, on every supported resolution, neither lights any pixel for three minutes running, and both stay far below the 10% limit: at most 1.40% of the screen for Lite and 5.97% for Premium. Raising the wrist wakes the watch face and brings the rain back.

**Sleep mode**  
Whenever the watch switches its display off, the face draws nothing. The watch still asks a watch face to draw while its display is off, and shows what it draws, so leaving the screen dark is up to the face (#212). In sleep mode this is what makes the face follow the sleep-mode display settings, as Garmin's own watch faces do: once the sleep-mode timeout has passed, the screen stays dark instead of showing the always-on time. Waking the watch brings the face back, at the sleep-mode brightness, and outside the sleep schedule the always-on screen is unchanged.

## Editions
<sub>[↑↑ TOC](#table-of-contents) · [← Matrix time](#matrix-time) · [Features →](#features)</sub>


Matrix Time comes in two editions, built from this one source tree:

* **Lite** is the free edition. It is **frozen** as of 2026-09-24: it gets defect fixes only, and new
  features go to Premium.
* **Premium** is the paid edition. It is Lite plus whatever lives under `premium/`, and it is a
  separate app, with an application id of its own, so it installs alongside Lite rather than over it.
  Its features so far are its settings -- time size, trail length, time style, time alignment, time
  and rain colours, always-on brightness and the date, and presets of them, see
  [Premium settings](#premium-settings) -- the time drawn in SUSEMono ExtraBold rather than Regular,
  see [Fonts](#fonts), and an About entry on the watch that shows the version installed there, see
  [About](#about). Its launcher icon carries a gold star, see
  [Premium launcher icon](#premium-launcher-icon).

Everything Lite and Premium share is in `source/`, `resources/` and `monkey.jungle`. What only Premium
has goes in `premium/`: code in `premium/source/`, resources for every product in
`premium/resources-base/`, per-resolution resources, such as fonts, in `premium/resources-<family>/`, and
per-device launcher icons in `premium/resources-icon-<size>/`.
Each edition has a jungle and a manifest of its own, `lite.jungle` with `manifest.xml` and
`premium.jungle` with `manifest-premium.xml`; see [Editions in the build](#editions-in-the-build) for how
to build each, and for what keeps Premium out of Lite.

## Features
<sub>[↑↑ TOC](#table-of-contents) · [← Editions](#editions) · [↓ Premium settings](#premium-settings) · [Fonts →](#fonts)</sub>


Lite has the first two of these features, and Premium has them all. Each Premium setting is shown on
the face at its defaults with that one setting changed, unless the row says otherwise;
[Premium settings](#premium-settings) describes every setting in full.

|Lite|Premium|Feature|
|:-:|:-:|:-|
|![Lite's digital rain](store/lite/graphics/MatrixTime4.png)|![Premium at its defaults](store/premium/graphics/MatrixTimePremium-default.png)|**Digital rain**<br/> An implementation of the digital rain design is used as a background for the current time. Lite draws a small time on a black box that keeps the rain out of the time field. Premium draws a larger, bolder time with no box, so the rain falls right up to the digits; shown at its defaults.
|![Lite's always-on screen](store/lite/graphics/MatrixTime5.png)|![Premium's always-on screen](store/premium/graphics/MatrixTimePremium5.png)|**Always-on display**<br/> In low-power mode the rain is left out and the time alone is drawn and moved to a different corner of a small square every minute. Lite draws it filled, at twice its woken size; Premium draws it filled at Extra large, whatever the woken time's size and style, at the brightness its settings choose. See **Always-on display** above for why the rain cannot stay.
||![Premium at time size Extra extra large](store/premium/graphics/MatrixTimePremium-timeSize.png)|**Time size**<br/> Seven sizes, from Extra extra small, Lite's size, to Extra extra large; Medium is the default. Shown at Extra extra large.
||![Premium at trail length 25%](store/premium/graphics/MatrixTimePremium-trailLength.png)|**Trail length**<br/> How far each column of rain fades behind its head: 25%, 50% or 75% of the screen; 50%, Lite's, is the default. Shown at 25%, which also draws about half the glyphs each frame.
||![Premium with a hollow time](store/premium/graphics/MatrixTimePremium4.png)|**Time style**<br/> Filled or Hollow; Filled is the default. A hollow time is an outline, with the rain falling through the digits. Shown hollow in white at Extra large over the White to green rain, since a hollow time in the rain's own colour is hard to read.
||![Premium with the time at the right](store/premium/graphics/MatrixTimePremium-timeAlign.png)|**Time alignment**<br/> Left, Centre or Right; Centre, Lite's, is the default. Shown at the right.
||![Premium with an amber time](store/premium/graphics/MatrixTimePremium-timeColor.png)|**Time colour**<br/> Green, White, Cyan, Amber, Orange or Red; Green is the default. Shown in Amber.
||![Premium with orange rain](store/premium/graphics/MatrixTimePremium-rainColor.png)|**Rain colour**<br/> Green, Cyan, Blue, Amber, Orange, Red or White, or a gradient, White to green or Green to teal; Green is the default. Any time colour goes with any rain colour. Shown in Orange.
||![Premium's always-on screen at Dim](store/premium/graphics/MatrixTimePremium-alwaysOnBrightness.png)|**Always-on brightness**<br/> How bright the always-on time is: Bright, Dimmed or Dim; Bright is the default, and Dim is how Lite draws it. Shown at Dim.
||![Premium with the date](store/premium/graphics/MatrixTimePremium-date.png)|**Date**<br/> Off or On: today's date under the time on the woken screen. Off is the default. Shown On.
||![Premium's Red preset](store/premium/graphics/MatrixTimePremium2.png)|**Presets**<br/> Five slots, each a saved look that comes back in one step; three come filled, Green, Red and Blue. Shown: Red. See [Presets](#presets).

Lite has no customisation settings. It does ship a `resources/properties/properties.xml`, but the single property it declares is a schema marker with no entry in any settings screen, so nothing shows up in Connect IQ or on the watch. It is there because a build with no declared property has no property table at all, and reading a property from a table that does not exist takes the app down with an error no `catch` clause sees (#91, #93). It costs 96 bytes in the `.prg`.

### Premium settings
<sub>[↑↑ TOC](#table-of-contents) · [↑ Features](#features)</sub>


Premium adds eight settings, and [presets](#presets) of them. They can be changed in the Connect IQ app, and on the watch from the
face's Customize menu, where each one is a menu item showing its current value; selecting it steps to
the next value. The two preset items at the top of that menu work differently; see
[Presets](#presets). The two are the same settings, so a change made in one shows in the other. A face
installed with `make sideload` rather than from the store has no settings in the Connect IQ app, so
there the watch is the only way to change them. The last item of the menu, About, is not a setting:
it opens a page with the version installed on the watch; see [About](#about).

* **Time size** -- Extra extra small, Extra small, Small, Medium, Large, Extra large or Extra extra
  large: the size of the time on the woken screen. Medium is the default; Extra extra small is the
  size Lite draws. Premium draws every size in SUSEMono ExtraBold, a heavier weight of Lite's
  typeface. At the 416x416 reference the seven are 27, 40, 54, 68, 82, 96 and 110; see
  [Fonts](#fonts) for every resolution. Large is about 60% of the screen width on every resolution,
  and Extra extra large about 80%, which still fits the round screen with the time at the left or
  right. The always-on screen is not affected: it is always drawn filled at Extra large; see
  **Always-on display** above. A change applies at once, and reloads the time font only -- the rain
  is sized from its own font and does not move.

  The sizes were renamed when Extra large and Extra extra large were added: the five sizes offered
  before, Small to Extra extra large, are now Extra extra small to Large. A face that had a size
  chosen keeps drawing it at the same size, under its new name.
* **Trail length** -- 25%, 50% or 75% of the screen: how far behind its head each column of rain
  fades to black. 50% is the length Lite draws, and is the default. Being a share of the screen height
  rather than a count of glyphs, a setting looks the same on every resolution. It is also a battery
  control: the face only draws the lit part of each trail, so 25% draws about half the glyphs of 50%
  each frame, and 75% about half again as many. A change applies from the next frame without
  restarting the rain.
* **Time style** -- Filled or Hollow: the time on the woken screen drawn as solid digits, with the
  rain falling around them, or as an outline, with the rain falling through the digits. Filled is
  the default. Neither is drawn on a box: Lite draws its time as solid digits on a black box that
  keeps the rain out of the whole time field, and that look is Lite's alone. Hollow applies to Small
  and the sizes above it only; at Extra extra small and Extra small the outline is too fine to read
  against the rain, so those stay filled whichever style is chosen. The outline is 1.2 pixels wide
  at the 416x416 reference and scales with the screen, like the font sizes; see [Fonts](#fonts). The
  always-on screen is not affected: it is drawn filled at Extra large whichever style is chosen
  here.
* **Time alignment** -- Left, Centre or Right: where the time sits across the woken screen. Centre
  is where Lite draws it, and is the default. Premium does not pad the hour: at a single-digit hour
  the time is four characters, as in `7:25`, where Lite's is five, with a blank before the hour. So
  a left-aligned time starts at its margin at every hour, and the **Date** under it lines up with
  the hour. In return the time changes width whenever the hour gains or loses a digit: at 10:00, at
  1:00 on a 12-hour clock and at midnight on a 24-hour clock, and on a switch between 12- and
  24-hour mode from 13:00 to 21:59. The colon and the minutes then move by one character at the left
  and by half a character at the centre; at the right only the hour changes. Lite keeps the blank,
  so its centred time never moves. The margin is not fixed: it is worked out from the screen's curve
  at the top and bottom of the time, plus half a character, so no digit is cut off by a round
  screen's edge at any time size. The date's line under the time needs a margin of its own, since a
  round screen is narrower there, and the time and the date take whichever of the two is larger, so
  that they always start, or end, together. At the smallest time sizes that is the date's. The time
  keeps that margin with the date off too, so turning the date on never moves it. At the 416x416
  reference that puts the time 16 pixels in at Extra extra small, 26 at Medium, 33 at Large and 47
  at Extra extra large. A rectangular screen gets the same margin as the circle that fits it, so the
  time sits the same way on every shape. The always-on screen ignores this setting and stays
  centred, so its burn-in figures above hold. Its hour is unpadded as well, and those figures were
  measured again with it.
* **Time colour** -- Green, White, Cyan, Amber, Orange or Red: the colour of the time. Green is the
  colour Lite draws, and is the default. The always-on screen follows it, at the brightness the
  **Always-on brightness** setting chooses. The burn-in protector counts lit pixels, not their
  brightness, so the always-on figures above hold for every colour.
* **Rain colour** -- Green, Cyan, Blue, Amber, Orange, Red, White, White to green or Green to teal:
  the colour of the rain. Green is the colour Lite draws, and is the default. Orange is the time's
  orange, so the two can match. The first seven fade along the trail in their own hue, as Lite's
  green does. The last two also change hue as they fade: White to green has a white-hot head that
  cools to green within a few glyphs, and Green to teal cools from green to teal. Every colour stays
  a visibly stepped fade at the shortest trail length. A change applies from the next frame without
  restarting the rain.

  Any time colour can be paired with any rain colour. The time is drawn with no box, so the rain
  falls right up to its digits, and through them when it is hollow. A hollow time in the same colour
  as the rain is hard to read: pick a time colour that differs from the rain, such as White on the
  default green.
* **Always-on brightness** -- Bright, Dimmed or Dim: how bright the time is on the always-on screen,
  as a share of the time colour. Bright is the full colour, and is the default. Dimmed is five sixths
  of it, and Dim two thirds, which is how Lite draws its always-on time. The watch dims the always-on
  screen further on its own, so Dim can be hard to read. The burn-in protector counts lit pixels, not
  their brightness, so the always-on figures above hold at every level; a brighter time costs some
  battery in always-on, and nothing else. The woken screen is not affected.
* **Date** -- Off or On: today's date under the time on the woken screen, as `2026-09-29`. Off is
  the default, so the face looks as Lite does until it is turned on. The date is drawn at the Extra
  extra small time size whatever the time size, in the time colour, on a black box, so it stays
  legible over the rain whichever time style is chosen. The time itself has no box; the date keeps
  one because it is always drawn that small. It follows the **Time alignment** setting, and at the
  left or right it shares the time's margin: the two start, or end, at the same x at every time
  size, and both stay clear of a round screen's edge. It is a fixed width, ten characters every day.
  The hour has no blank before it (see **Time alignment**), so the date lines up with a single-digit
  hour just as with a double-digit one: at the centre both are centred, and at the left or right
  their edges meet. The always-on screen is not affected: it shows the time alone, so its burn-in
  figures above hold.

#### Presets

A preset is a saved look that can be brought back in one step. There are five slots. A preset holds
the look: time size, trail length, time style, time alignment, time colour and rain colour. Always-on
brightness and the date are not part of it, and loading a preset leaves them as they are.

Three slots come filled, and the other two are empty:

| Slot | Name | Time size | Trail length | Time style | Time alignment | Time colour | Rain colour |
| :-- | :-- | :-- | :-- | :-- | :-- | :-- | :-- |
| 1 | Green<br/><img src="store/premium/graphics/MatrixTimePremium1.png" width="100" alt="Green preset"> | Medium | 25% | Filled | Right | White | Green |
| 2 | Red<br/><img src="store/premium/graphics/MatrixTimePremium2.png" width="100" alt="Red preset"> | Large | 25% | Filled | Left | Orange | Red |
| 3 | Blue<br/><img src="store/premium/graphics/MatrixTimePremium3.png" width="100" alt="Blue preset"> | Extra extra large | 75% | Hollow | Centre | Cyan | Blue |

They are loaded and saved over like any other slot. Saving over one replaces its look for good.

On the watch, **Load preset** and **Save look as preset** are at the top of the Customize menu. Each
opens the five slots by name. An empty slot says Empty, and loading it does nothing. Saving
overwrites the slot.

In the Connect IQ app, **Load preset** and **Save look as preset** are lists of Slot 1 to Slot 5.
Pick a slot and save the settings, and the watch loads or saves it and sets the list back to None.
The lists say Slot 1 to Slot 5 rather than the slots' names because a Connect IQ settings screen
cannot label a list from another setting. The five **Slot N name** fields below them rename the
slots, which are called Green, Red, Blue, Preset 4 and Preset 5 until renamed, and Preset N if a
name is cleared. Names show in the watch's menu. They can only be changed on the phone, since the
watch's menu has no way to type text.

Loading a preset and then changing a setting changes the current look only. A preset changes only
when it is saved over. A setting added in a later version is not in a preset saved before it, and
loading that preset leaves the new setting as it is. The presets themselves are stored on the watch,
not in the Connect IQ app's settings, so a save made on the watch is never overwritten from the phone.

#### About

**About** is the last item of the Customize menu on the watch, with **Build information** under it.
Selecting it opens a page that shows **Version**, the version installed on the watch, as `1.1.0`;
**Build**, the commit of this repository the build was made from, as `11f8ef3`; and **Contact**, the
developer's address, `wacus@pm.me`. The page is text, not a menu, so nothing on it looks selectable:
select does nothing there, and back returns to the menu (#181).

The Connect IQ app shows the latest version in the store and the date it was updated, which is not
necessarily what the watch has, so About is the way to tell whether the watch has caught up; the
Connect IQ Store app on the watch shows the version as unknown, or as developer for a face installed
with `make sideload`. For a face installed from the store, Build is the commit of the release whose
bundle was uploaded, which is the release that gave Premium the version installed: `9150087`,
`v1.1.0`'s, for 1.1.0. A later release that carries Premium's version over, such as `v1.1.1`, rebuilds
the bundle from its own commit, and a watch with that bundle would show the later commit; but a
carried-over bundle is not uploaded to the edition's listing, so no install from it shows that commit
(#248). A face installed with `make sideload` shows the commit it was built from, with `-dirty` after
it, as `11f8ef3-dirty`, when it was built from uncommitted changes. A Connect IQ app cannot read its
own version (see
[the store report](#connect-iq-store-the-app-version-is-free-text-unchecked-against-the-bundle)), so
`make` writes the version in `manifest-premium.xml` and the commit into every Premium build; see
[Editions in the build](#editions-in-the-build). About has no entry in the Connect IQ app's settings,
which show the store's version and date already. Lite has no settings menu, and so no About.

## Fonts
<sub>[↑↑ TOC](#table-of-contents) · [← Features](#features) · [Launcher icon →](#launcher-icon)</sub>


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

The Premium time sizes are all drawn in **SUSEMono ExtraBold**, weight 800, where Lite draws
Regular: on the woken screen and the always-on one, filled and hollow. It is the same typeface in a
heavier weight, and just as monospace, so every character of the time is one equal cell, and the
time changes width only when its hour gains or loses a digit. Unlike Lite, Premium does not pad the
hour to five cells; see **Time alignment** under [Premium settings](#premium-settings). The weight
is a static instance of the variable font Google Fonts publishes, made with
[`fonttools`](https://github.com/fonttools/fonttools):

```bash
fonttools varLib.instancer "SUSEMono[wght].ttf" wght=800 --update-name-table -o SUSEMono-ExtraBold.ttf
```

Premium's twelve time fonts are therefore all its own. The generated size table below names them
by font id, and the ids predate the names the [time size setting](#premium-settings) gives the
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
five fonts are the hollow time of the [time style setting](#premium-settings): Small to Extra extra
large again, drawn as an outline, and named as their filled twins with *hollow* added.
Their stroke is 1.2 pixels at the reference, scaled per resolution like the size, which is the
Stroke column. All twelve are configured in `premium/resources/fonts/` and generated into
`premium/resources-<family>/` by `garmin-font-scaler --project-dir premium`, from the same reference
resolution. The size table below is a copy of [`premium/fonts.md`](premium/fonts.md), which the
scaler writes.
The date of the [date setting](#premium-settings) is drawn in the Extra extra small font, which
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

To regenerate them, from the repository root:

```bash
garmin-font-scaler --project-dir premium
garmin-font-scaler --project-dir premium --table fonts.md    # writes premium/fonts.md
```

The hollow fonts need `garmin-font-scaler` 0.3.0 and `ttf2bmp` 0.3.0 or later, the first versions with
`stroke`.

The scaler writes under `--project-dir` whatever `--resources-dir` says, which is why Premium's fonts are
generated with `--project-dir premium` and not by pointing the scaler at Premium's configuration from the
root: that overwrites Lite's generated `fonts.xml` in every family directory.

## Launcher icon
<sub>[↑↑ TOC](#table-of-contents) · [← Fonts](#fonts) · [↓ Premium launcher icon](#premium-launcher-icon) · [Store and README images →](#store-and-readme-images)</sub>


The launcher icon is the digital rain held still: glyphs from the same typeface, in the same green
and from the same letters-only charset, that the watch face draws with.

Garmin sets the launcher icon size per device. The 51 supported products ask for eight different
sizes, from 38 x 38 on the Instinct Crossover AMOLED to 70 x 70 on the Venu 3. The size does not
follow the screen, and so cannot be served by the `deviceFamily` qualifier the fonts use: the
`round-390x390` family alone spans 38 x 38, 54 x 54, 56 x 56, 60 x 60 and 70 x 70. Every device is
therefore mapped to its own icon individually, by a per-product `resourcePath` entry in
`monkey.jungle`.

Each size is drawn at its own resolution rather than scaled down from a single master. Digital rain
is thin strokes at a high spatial frequency, which is what naive downscaling destroys first: a
100 x 100 still resampled to 38 x 38 stops being characters and becomes noise. The glyph cell is a
constant 10 pixels at every size, so a larger icon shows more rain rather than the same rain drawn
larger -- the grid runs from 4 x 3 glyphs at 38 x 38 to 7 x 6 at 70 x 70.

Each supported product is mapped to the icon its device asks for:

| Product                 |    Icon |
| :---------------------- | ------: |
| approachs7047mm         | 70 x 70 |
| d2airx10                | 70 x 70 |
| venu2                   | 70 x 70 |
| venu2plus               | 70 x 70 |
| venu3                   | 70 x 70 |
| venu3s                  | 70 x 70 |
| d2mach2                 | 65 x 65 |
| d2mach2pro              | 65 x 65 |
| fenix847mm              | 65 x 65 |
| fenix8pro47mm           | 65 x 65 |
| fenix947mm              | 65 x 65 |
| fenix9pro47mm           | 65 x 65 |
| fenix9pro51mm           | 65 x 65 |
| fr57047mm               | 65 x 65 |
| fr965                   | 65 x 65 |
| fr970                   | 65 x 65 |
| venu445mm               | 65 x 65 |
| venux1                  | 65 x 65 |
| venu2s                  | 61 x 61 |
| approachs7042mm         | 60 x 60 |
| d2mach1                 | 60 x 60 |
| descentg2               | 60 x 60 |
| descentmk343mm          | 60 x 60 |
| descentmk351mm          | 60 x 60 |
| epix2                   | 60 x 60 |
| epix2pro42mm            | 60 x 60 |
| epix2pro47mm            | 60 x 60 |
| epix2pro51mm            | 60 x 60 |
| fenix843mm              | 60 x 60 |
| fenix943mm              | 60 x 60 |
| fenix9pro43mm           | 60 x 60 |
| fenixe                  | 60 x 60 |
| fr265                   | 60 x 60 |
| fr265s                  | 60 x 60 |
| instinct3amoled45mm     | 60 x 60 |
| instinct3amoled50mm     | 60 x 60 |
| marq2                   | 60 x 60 |
| marq2aviator            | 60 x 60 |
| approachs50             | 56 x 56 |
| vivoactive5             | 56 x 56 |
| fr165                   | 54 x 54 |
| fr165m                  | 54 x 54 |
| fr170                   | 54 x 54 |
| fr170m                  | 54 x 54 |
| fr57042mm               | 54 x 54 |
| fr70                    | 54 x 54 |
| venu441mm               | 54 x 54 |
| vivoactive6             | 54 x 54 |
| venusq2                 | 40 x 40 |
| venusq2m                | 40 x 40 |
| instinctcrossoveramoled | 38 x 38 |

The icons, the mapping block in `monkey.jungle` and the table above are **generated output** of
the shared [`garmin-graphics-generator`](https://github.com/wkusnierczyk/garmin-graphics-generator)
`icons` command, which reads the sizes from the SDK's own device definitions and draws each icon
with Lite's renderer, `tools/launcher_icon.py` (#78). It finds the table by the sentence that
introduces it, so that sentence changes only together with `LITE_ICONS` in the `Makefile`.
Regenerate them with `make icons`; do not hand-edit them. `make check-icons` verifies that every
supported product has a mapping, that every icon is the size its directory promises, that the
fallback below is the largest size mapped, that the table above agrees with the mapping, and -- when
the SDK is installed -- that every mapping matches the size the SDK declares for that device. It
needs no SDK.

`resources/drawables/launcher_icon.png` is a 70 x 70 copy of the icon, the largest size any supported
device asks for. It is a fallback only: it applies to a product added to `manifest.xml` before
`make icons` has been rerun.

The same renderer, run as a script, draws Lite's **store cover**,
`store/lite/graphics/MatrixTimeCover.png`: the 70 x 70 icon's seven columns of rain, drawn at
500 x 500 rather than scaled up (#219). `make check-icons` checks that it is 500 x 500 and under the
store's 300 KB. Premium's cover is this one with its star; see
[Premium launcher icon](#premium-launcher-icon).

### Premium launcher icon
<sub>[↑↑ TOC](#table-of-contents) · [↑ Launcher icon](#launcher-icon)</sub>


Premium's launcher icon is Lite's with a **gold star** in the top-right corner, on a small black disc
so that it reads against the rain. The rain is Lite's to the pixel, drawn by Lite's own renderer, so
the two editions differ only by the star, and only within about two pixels of its disc. The star was
chosen over a crown, a gold corner and a gold rim by rendering all four at every size: at 38 x 38 it
keeps the clearest outline and hides the least rain, and a corner would vanish on a launcher that
crops icons to a circle.

Premium needs the same eight sizes as Lite, product for product, so the table above serves both
editions, and `make check-icons` checks it against both mappings. Its icons are generated by the
same `icons` command, with `premium/tools/launcher_icon.py` as the renderer:

* the icons into `premium/resources-icon-<size>/`;
* the per-product mapping into a generated block in `premium.jungle`, which only a Premium build
  reads, so Lite never sees them;
* the 70 x 70 fallback into `premium/resources-base/drawables/`.

The same `make icons` writes them alongside Lite's, and `make check-icons` checks them alongside
Lite's. Beyond what it checks for Lite, it compares every Premium icon with Lite's, pixel by pixel,
and fails if they differ anywhere but at the star. So regenerating Lite's icons alone cannot leave
Premium on the old artwork unnoticed. It also checks that Premium's fallback is the largest size
mapped, and that the `drawables.xml` declaring it is in place: without it, Premium falls back to
Lite's icon.

The two **store covers** are written by `make icons` too (#219). Lite's is
`store/lite/graphics/MatrixTimeCover.png`, drawn by `tools/launcher_icon.py`, and Premium's is
`store/premium/graphics/MatrixTimePremiumCover.png`: Lite's, with the same star. Both are 500 x 500,
the size the store's dashboard asks for, and about 26 KB against its 300 KB limit. They show the 70 x 70
icon's rain, its seven columns drawn at the cover's size rather than scaled up. On Premium's, a glyph
whose cell reaches under the star's disc is left out whole: at the cover's size, the disc would
otherwise cut it into fragments. `make check-icons` checks that both covers are 500 x 500 and under
the limit, and that Premium's is Lite's pixel for pixel away from the star and the cells it clears.
So regenerating one cover alone cannot leave the two editions on different artwork unnoticed.

Both targets need `garmin-graphics-generator` 0.8.1 or newer. 0.7.0 is the first release that can
write an edition's icons into a directory and jungle of its own, 0.8.0 the first that writes and
checks the table above and checks the fallback, which Lite's own script did until #78, and 0.8.1 the
first whose `Regenerate with:` line in each jungle's mapping block names the renderer, so that the
command it records works when pasted at the repository root. 0.8.1 is the minimum, not just the
release installed below, so that every machine writes that line the same way: with 0.8.0 on one and
0.8.1 on another, each `make icons` would rewrite it back (#231). The recorded command redoes one
edition's icons and neither cover, so `make icons` stays the way to regenerate them. The tool brings
[Pillow](https://python-pillow.org) with it, which every icon is drawn with.

Install it for the `python3` on `PATH`, not with pipx or into a separate venv: the Makefile runs the
tool through that `python3`, so that one Pillow draws Lite's icons, Premium's and the covers. A
different Pillow can antialias the glyphs differently, and the icons were generated with 12.1.0.
`make check-icons` would catch Premium drifting from Lite, but not both drifting together, so
regenerate with 12.1.0 unless the artwork is meant to change.

```bash
python3 -m pip install 'garmin-graphics-generator @ git+https://github.com/wkusnierczyk/garmin-graphics-generator@v0.8.1' 'Pillow==12.1.0'
```

## Store and README images
<sub>[↑↑ TOC](#table-of-contents) · [← Launcher icon](#launcher-icon) · [Build, test, deploy →](#build-test-deploy)</sub>


Each edition has a store listing of its own, and so a set of images of its own: Lite's in
`store/lite/graphics/`, which also illustrate this file, and Premium's in `store/premium/graphics/`,
each beside its edition's [store texts](#releases) (#256). No build reads them. Most of them are
**generated output** of `make graphics`; do not edit those by hand. The exceptions are the
published heroes and their banners, which are composed with an image model and picked by hand -- with
`make hero` for Premium's, and before `make hero` existed for Lite's -- and which `make graphics`
deliberately does not write; and the two store covers, which are drawn from the launcher icon's
artwork by `make icons`; see [Premium launcher icon](#premium-launcher-icon).

Lite's, in `store/lite/graphics/`:

| file | what it is | where it is used | made by |
|:--|:--|:--|:--|
| `MatrixTimeCapture.png` | one raw device framebuffer, 416 x 416, nothing composited over it | reference capture | `make graphics` |
| `MatrixTime1.png` to `MatrixTime3.png` | captures set into the watch render, 200 px wide | store gallery | `make graphics` |
| `MatrixTime4.png` | the same | the [Features](#features) table above | `make graphics` |
| `MatrixTime5.png` | the same, of the always-on screen | store gallery, and the [Features](#features) table | `make graphics` |
| `MatrixTimeHero.png` | the five captures recomposed at 1440 x 720, watches overlapping and seen from several viewpoints | store listing, social | composed by hand |
| `MatrixTimeHero-small.png` | the same composition at 900 x 450 | the banner at the top of this file, until Premium's replaced it | composed by hand |
| `MatrixTimeHero-draft.png` | the five captures scattered across 1440 x 720, face-on | fallback, and what a composed hero is judged against | `make graphics` |
| `MatrixTimeHero-draft-small.png` | the same composition at 900 x 450 | the same | `make graphics` |
| `MatrixTimeCover.png` | the launcher icon's artwork, 500 x 500 | store listing | `make icons` |

Premium's, in `store/premium/graphics/`:

| file | what it is | where it is used | made by |
|:--|:--|:--|:--|
| `MatrixTimePremium1.png` to `MatrixTimePremium3.png` | the three built-in presets, Green, Red and Blue, set into the watch render, 200 px wide | store gallery, and the [Features](#features) and [Presets](#presets) tables | `make graphics EDITION=premium` |
| `MatrixTimePremium4.png` | the same, of white-to-green rain under a hollow white time at Extra large | store gallery, and the [Features](#features) table | `make graphics EDITION=premium` |
| `MatrixTimePremium5.png` | the same, of the always-on screen | store gallery, and the [Features](#features) table | `make graphics EDITION=premium` |
| `MatrixTimePremiumHero.png` | the five captures recomposed at 1440 x 720, watches overlapping and seen from several viewpoints | store listing | `make hero EDITION=premium`, picked by hand |
| `MatrixTimePremiumHero-small.png` | the same composition at 900 x 450 | the banner at the top of this file | `make hero EDITION=premium`, with the hero |
| `MatrixTimePremiumHero-draft.png` | the five captures scattered across 1440 x 720, face-on | fallback, and what a composed hero is judged against | `make graphics EDITION=premium` |
| `MatrixTimePremium-default.png` | the face at its defaults, set into the watch render, 200 px wide | the [Features](#features) table | `make graphics EDITION=premium` |
| `MatrixTimePremium-<setting>.png`, for `timeSize`, `trailLength`, `timeAlign`, `timeColor`, `rainColor`, `alwaysOnBrightness` and `date` | the same, with that one setting changed from its default | the [Features](#features) table | `make graphics EDITION=premium` |
| `MatrixTimePremiumCover.png` | Lite's cover with the star, 500 x 500 | store listing | `make icons` |

Premium has no raw capture, since nothing in its listing uses one, and no draft banner. The banner at
the top of this file is Premium's published hero at 900 x 450, written by `make hero` beside the hero
from the same image; Lite's, from before Premium had a hero, is kept with the hero it was cut from.

**Each Premium image is a look, not a moment.** Lite's four woken images are four frames of one build;
Premium's are four builds, and with the always-on one that makes five, each compiled with its settings
as the property defaults in a copy of the tree, so the tree itself is never written to. The eight
feature images are eight more builds, and all thirteen are captured in one container. The presets are
not restated anywhere: each preset build sets `presetLoad`, the phone's *Load preset* request, to its
slot, and the face loads that slot's built-in look as it starts, exactly as it would a request from the
phone. So the first three images show whatever `Presets.builtIn` holds, and follow it when it changes.
The fourth is no preset, so its settings are stated in `PREMIUM_LOOKS` in `tools/make-graphics.py`,
which checks every value against `settings.xml` before building, since a value no setting lists would
be clamped to the default by the face and captured as the wrong look without a word. The always-on
image is at the defaults, which is how a new install draws it.

**The published hero is composed with an image model**, from the same five captures the gallery is cut
from. A composition of face-on renders can only scatter them; the listing image wants watches that
overlap, that are seen from more than one viewpoint, and that share a light, and none of that can be
had by transforming a flat render. `make graphics` writes a draft hero instead, so a capture run
cannot overwrite an adopted one, and keeps the full-size watch renders in
`.dev/scratchpad/hero/<edition>/captures/`, which is gitignored, for `make hero` to send to the model.
The 200 px gallery images are too small for it to read the glyphs from.

`make hero` is two steps with the model between them, both through `garmin-graphics-generator compose`:

```bash
# fill in the edition's prompt, print it and save it to .dev/scratchpad/hero/premium/prompt.txt
make hero EDITION=premium

# paste the prompt into the Gemini app with the five captures attached, download what it makes,
# and size and screen each image
make hero EDITION=premium CANDIDATES="~/Downloads/gemini-1.png ~/Downloads/gemini-2.png" \
  GEMINI_KEY_FILE=~/.config/gemini/key

# a name with spaces goes in quotes inside the list, split as a shell would split it, though never run
make hero EDITION=premium CANDIDATES="'$HOME/Downloads/Gemini Generated Image.png'" \
  GEMINI_KEY_FILE=~/.config/gemini/key
```

The prompts are [`tools/hero-prompt.txt`](tools/hero-prompt.txt) for Lite and
[`premium/tools/hero-prompt.txt`](premium/tools/hero-prompt.txt) for Premium. Each states what must not
change -- five watches, the screens believable, and no Arabic numerals in the rain, which the model
will otherwise put back -- alongside the limits on overlap, relative size and rotation, and asks for
2:1 at the largest size the model can produce. Premium's adds that the screens differ on purpose, in
rain colour and in the time's colour, size, position and style, and that each keeps its own look,
hollow digits included.

The second step crops each image about its centre to 2:1 and resizes it to **exactly 1440 x 720**,
which the store validates and rejects anything else for, and to the 900 x 450 banner too, as the
same image rather than a second composition. It then screens it: the size, the store's 2048 KB
limit, and that the crop was not enlarged, locally; and the watch count, any case cut off by the edge,
and the edition's own checks, [`tools/hero-checks.json`](tools/hero-checks.json) or
[`premium/tools/hero-checks.json`](premium/tools/hero-checks.json), by a vision model. Those ask, among
other things, whether a numeral has crept into the rain and whether the always-on screen stayed
without rain; Premium's also ask for at least three rain colours and a hollow time. Screening needs a
Gemini API key, `GEMINI_API_KEY` or `GEMINI_KEY_FILE`. A key whose project has no credit is refused
with HTTP 402, and every candidate is then rejected for want of a screen. `NO_SCREEN=1` runs the local
checks alone and needs no key; the watch count, the numerals and the rest of the checks file are then
yours to check by eye, screen by screen at full size.
Candidates land in `.dev/scratchpad/hero/<edition>/candidates/`, numbered on from any already there, a
rejected one marked `-rejected` rather than deleted, each beside a JSON record of every check. Nothing
is ever written over the published hero. Copying the chosen candidate into place is yours to do, both
files of it: `candidate-NN.png` over the hero, and `candidate-NN-900x450.png` over its banner, the
`-small` file beside it. A pass narrows the field rather than replacing a look.

The candidates come from the Gemini app rather than the API because image generation through the API
is paid, and a subscription covers the app. `compose -g N` generates through the API instead,
for whoever wants to pay for it.

Lite's published hero predates `make hero`: it was composed from the same prompt with an image model
and trimmed and resized by hand, which is the work the second step now does.

Two consequences worth stating plainly. The hero is **not reproducible from this repository**: the
model is not deterministic, and choosing a candidate is a judgement. And it has to be **recomposed
whenever what the face draws changes**, which is the same debt the captures carry but one no `make`
target pays by itself. The draft is regenerated on every capture run and is the honest fallback if a
composed hero is ever out of date.

Screens are pixel-exact in the gallery images and only faithful in the hero, where the watches are
small. That is the reason the gallery is never composed this way: those are the images a prospective
user inspects.

`MatrixTime5.png` and `MatrixTimePremium5.png` are captured from a build in which `onUpdate` takes the
low-power branch on every frame, because the simulator will not enter always-on without a hand on its
menus: Display Mode is a GUI-only setting and is not one of the keys the simulator persists, so it
resets to High Power on every launch. The forcing is two annotated definitions of one function in
`source/View.mc`, of which exactly one is ever compiled -- `monkey.jungle` excludes the forced one, and
`graphics.jungle`, layered over it for this capture alone, excludes the real one instead. Every build
the store or a watch ever sees therefore picks the branch from the sleep callbacks and
`System.getDisplayMode()`, and the forced definition is absent from the `.prg` rather than merely
unreached. What `drawLowPower` paints depends on the clock, the screen width and the settings, and on
nothing the system sets in always-on, so the captured frame is a real always-on frame with only its
trigger forced.

The same reset is what the woken captures rely on. The real branch draws the rain only when
`System.getDisplayMode()` reports high power, so a simulator that came up in any other mode would
capture the always-on time in place of the rain. Today it always comes up in High Power, and a capture
shows the rain.

The capture builds are `monkey.jungle;graphics.jungle;lite.jungle` and
`monkey.jungle;graphics.jungle;premium.jungle`: the edition jungle still comes last, as it does in every
build; see [Editions in the build](#editions-in-the-build) for why the order matters.

`make graphics` captures the face on `epix2pro47mm`, the reference device, and needs Docker running
and [`garmin-graphics-generator`](https://github.com/wkusnierczyk/garmin-graphics-generator): 0.5.1 or
newer for Lite, 0.6.0 or newer for Premium, and 0.7.0 or newer for `make hero`. `make icons` needs
0.8.1, and a pinned Pillow for the `python3` on `PATH`, so install it the way
[Premium launcher icon](#premium-launcher-icon) says, which serves every target here:

```bash
python3 -m pip install 'garmin-graphics-generator @ git+https://github.com/wkusnierczyk/garmin-graphics-generator@v0.8.1' 'Pillow==12.1.0'
```

0.5.0 is the first release carrying the `shots` command; 0.5.1 is the first whose `hero` retries an
arrangement it cannot place rather than dropping a watch from it, which is what a five-watch
composition needs, and the first whose `shots` takes a list of jungle files, which is how the
always-on capture selects its build. 0.6.0 is the first that captures several builds in one container,
each with its own property defaults, which is what Premium's looks are; 0.7.0 is the first with
`compose`. `tools/make-graphics.py` and `make hero` check the installed version and say so rather than
failing later in a way that looks like a bad capture. Neither needs a Connect IQ SDK or a simulator on
the desktop: the capture runs the simulator inside a container under a virtual display, and the device
definition it cuts frames against is taken out of that container, so the artwork a frame is composed
onto is always the artwork that rendered it.

```bash
# regenerate all eight Lite images it owns
make graphics

# regenerate the fourteen Premium ones
make graphics EDITION=premium

# on an arm64 machine, where the Connect IQ tester image runs emulated
make graphics PLATFORM=linux/amd64

# fix the clock the captured face shows
make graphics TZ_NAME=Asia/Tokyo
```

Premium's five builds share one container, and took about three and a half minutes on an arm64 Mac;
Lite's two capture runs start a container each.

**Rerun it whenever what the face draws changes**, in the same change and for each edition the change
reaches, and recompose the published hero with it. Nothing reports these stale the way
`make check-fonts` reports a stale size table: a capture is derived from the app but is not generated
output in the sense a build is, so it drifts silently. That is how #54 could drop `0-9` from the rain
charset and leave every one of the images then in the directory showing numerals for months (#80).

## Build, test, deploy
<sub>[↑↑ TOC](#table-of-contents) · [← Store and README images](#store-and-readme-images) · [↓ Git LFS](#git-lfs) · [Upstream bug reports →](#upstream-bug-reports)</sub>


To modify and build the sources, you need to have installed:

* [Visual Studio Code](https://code.visualstudio.com/) with [Monkey C extension](https://developer.garmin.com/connect-iq/reference-guides/visual-studio-code-extension/).
* [Garmin Connect IQ SDK](https://developer.garmin.com/connect-iq/sdk/).
* [Git LFS](https://git-lfs.com) -- the typefaces, the launcher icon fallback and the graphics are
  LFS objects, and a clone made without it builds from pointer files without complaining.

The [Monkey C Visual Studio Code Extension](https://developer.garmin.com/connect-iq/reference-guides/visual-studio-code-extension/)
reference guide covers the extension in full; what follows is the part of it this project actually uses.

### Git LFS
<sub>[↑↑ TOC](#table-of-contents) · [↑ Build, test, deploy](#build-test-deploy) · [A developer key →](#a-developer-key)</sub>


Thirty binaries in this repository are [Git LFS](https://git-lfs.com) objects: the three source
typefaces, `resources/fonts/MatrixCodeNFI.ttf`, `resources/fonts/SUSEMono-Regular.ttf` and Premium's
`premium/resources/fonts/SUSEMono-ExtraBold.ttf`; the launcher icon
fallback, `resources/drawables/launcher_icon.png`; the ten hero and screenshot graphics under
`store/lite/graphics/`; and Premium's sixteen under `store/premium/graphics/`. Everything else is
stored normally, the generated bitmap fonts, the per-device launcher icons and both store covers
included -- they are build output of the typefaces and the icon artwork, small, and worth diffing.

`git lfs install` is once per machine, not once per repository, and wants doing before the clone:

```bash
brew install git-lfs        # apt install git-lfs, dnf install git-lfs, ...
git lfs install
git clone https://github.com/wkusnierczyk/garmin-matrix-time.git
```

For a clone already made without it, install `git-lfs` and then run both of these in the working
tree:

```bash
git lfs install
git lfs pull
```

`git lfs pull` on its own does replace the pointers that are in the tree now, so it is tempting to
stop there. It is `git lfs install` that registers the clean and smudge filters in your Git
configuration, and installing the package does not reliably do that for you. Without the filters the
next `git checkout` writes the pointers straight back, and a commit touching one of these files
stores the binary itself instead of a pointer: a filter that `.gitattributes` names but the
configuration does not define is skipped rather than reported.

**What a clone without it looks like is worth reading before the first build, because nothing
announces it.** Each of the ten files is a three-line text pointer of about 130 bytes, beginning
`version https://git-lfs.github.com/spec/v1`, and each tool takes it for the file it stands in for:

* `monkeyc` compiles the pointer as a drawable without a word. The shipped icon survives that only
  by luck -- every product overrides `LauncherIcon` from its own generated icon directory -- but the
  fallback that mapping exists to provide is garbage, which is exactly what a newly added product
  falls back to.
* `make icons` renders the per-device icons from `resources/fonts/MatrixCodeNFI.ttf` and can do
  nothing sensible with a pointer file.
* `make check-icons` fails, naming the symptom rather than the cause:

      FAIL  ./resources/drawables/launcher_icon.png is not a PNG, the largest size mapped is 70x70

  A fallback that is not a PNG, or a font tool that cannot read a typeface, is this and not a real
  inconsistency. `head -c 8 resources/drawables/launcher_icon.png` settles it: a real PNG starts
  with a `PNG` signature, a pointer with `version`.
* `make check-fonts` passes -- nothing it inspects is an LFS object -- so a green `check-fonts` is no
  evidence that the clone is whole.
* The images in this file render as broken links locally. On GitHub they are fine, which is why this
  is easy to miss.

This is how the first CI run failed (#102): `actions/checkout` does not fetch LFS objects unless
asked, so the runner reproduced a `git-lfs`-less clone exactly.

### A developer key
<sub>[↑↑ TOC](#table-of-contents) · [↑ Build, test, deploy](#build-test-deploy) · [← Git LFS](#git-lfs) · [From Visual Studio Code →](#from-visual-studio-code)</sub>


Every build is signed, so nothing compiles until a developer key exists. Generate one from the command
palette with `Monkey C: Generate a Developer Key`, or by hand:

```bash
openssl genrsa -out developer_key.pem 4096
openssl pkcs8 -topk8 -inform PEM -outform DER -in developer_key.pem -out developer_key -nocrypt
```

`monkeyc` wants the DER file, `developer_key`. Point the extension at it with the `monkeyC.developerKeyPath`
setting, and the `Makefile` at it with `DEV_KEY`, which defaults to `../garmin-keys/developer_key`, that is,
outside the working tree. `DEV_KEY` is a path relative to the project directory, so that default names the
sibling of this project and keeps naming it wherever the tree is moved; override it per invocation with
`make build DEV_KEY=/path/to/developer_key` to try another key without editing anything. Keep the key outside
the working tree: it is the identity every app you publish is signed with, and losing it or leaking it cannot
be undone by a new one. `.gitignore` guards `developer_key*` as a second line of defence, not as a licence to
keep the key in the repository.

### From Visual Studio Code
<sub>[↑↑ TOC](#table-of-contents) · [↑ Build, test, deploy](#build-test-deploy) · [← A developer key](#a-developer-key) · [From the command line →](#from-the-command-line)</sub>


`Cmd+Shift+P` on macOS, `Ctrl+Shift+P` on Windows and Linux, opens the command palette. The commands
that matter here:

| Command | What it does |
| :------ | :----------- |
| `Monkey C: Build Current Project` | compiles for one device and writes the `.prg` into `bin/` |
| `Monkey C: Build for Device` | the same build, written to a folder you choose, for sideloading |
| `Monkey C: Run Tests` | runs the unit test suite in the simulator, reporting into the Test Explorer |
| `Monkey C: Export Project` | builds the signed `.iq` bundle to upload to the store |
| `Monkey C: Edit Products` | edits the supported device list in `manifest.xml` |
| `Monkey C: Verify Installation` | checks that a current SDK is selected, that its version is supported, and that device definitions have been downloaded |

`F5` runs the watch face in the simulator under the debugger, `Ctrl+F5` without it. Both read a `monkeyc`
launch configuration from `.vscode/launch.json`; the extension offers to write one the first time.

Each build asks which device to build for, choosing from the products listed in `manifest.xml`, with the
device you built last offered at the top. A launch configuration whose `device` is `${command:GetTargetDevice}`
asks that same question on every run; replacing it with a product id, `"device": "epix2pro47mm"`, pins it.
`.vscode/` is not committed, so the launch configuration and the key path are per clone, not per project.

**Pick an edition before the first build.** The extension builds from `monkey.jungle` by default, and
that file names no manifest, so on its own it fails with "A valid 'project.manifest' property was not
defined within a jungle file". Set `monkeyC.jungleFiles` in `.vscode/settings.json` to the pair for the
edition you want, shared jungle first:

```json
{ "monkeyC.jungleFiles": "monkey.jungle;lite.jungle" }
```

`monkey.jungle;premium.jungle` builds Premium. The setting is per clone, like the rest of `.vscode/`.

`Monkey C: Export Project` has a `Makefile` equivalent as of `make export`, described below, which
builds the same store bundle. Two of these have none, and want none: `Monkey C: Edit Products` edits
the product list in `manifest.xml`, and `Monkey C: Verify Installation` inspects the SDK installation
rather than the project. `Edit Products` edits one edition's manifest; copy the change into the other,
or `make check-manifests` fails (see [Editions in the build](#editions-in-the-build)).

### From the command line
<sub>[↑↑ TOC](#table-of-contents) · [↑ Build, test, deploy](#build-test-deploy) · [← From Visual Studio Code](#from-visual-studio-code) · [Previewing the settings →](#previewing-the-settings)</sub>


The included `Makefile` covers every build the project does, the store bundle included.
`make help` lists every target with what it does and the variables it takes, and every variable
with its value; it needs no SDK. `SDK_BIN` and `DEV_KEY` are left out of the targets' lists, since
every target that runs the SDK locally takes them.

```bash
# list every target and variable
make help

# build binaries from sources -- Lite, unless EDITION says otherwise
make build

# ... the Premium edition; every compiling target takes EDITION
make build EDITION=premium

# start the simulator if it is not already running
make sim

# run the unit tests
make test

# run the simulation
make run

# build the signed .iq store bundle, for every supported device
make export

# ... Premium's, under the id of its store beta, as export/MatrixTimePremium-<version>-beta.iq
make export EDITION=premium VERSION=beta


# build for the connected watch and install the binary on it, waiting up to five
# minutes for the watch to appear and retrying what fails
make sideload

# ... and skip the wait, when the watch is on its cable already; the detection and
# the installation are still retried
make sideload WAIT=0

# regenerate both editions' launcher icons and their jungle mappings, and both store
# covers
make icons

# regenerate the eight generated images in store/lite/graphics; the composed hero,
# its banner and the cover are left alone
make graphics

# ... Premium's fourteen in store/premium/graphics instead; its composed hero, banner
# and cover are left alone
make graphics EDITION=premium

# ... on an arm64 machine, where the simulator container runs emulated
make graphics PLATFORM=linux/amd64

# print the prompt for a composed hero, then size and screen what the image model made
make hero EDITION=premium
make hero EDITION=premium CANDIDATES="a.png b.png" GEMINI_KEY_FILE=~/.config/gemini/key

# a labelled contact sheet of the face across its settings, for review
make preview EDITION=premium

# check that the font and launcher icon configurations are consistent
make check-fonts
make check-icons

# check that the two edition manifests agree, and that Premium leaves Lite alone
make check-manifests
make check-lite

# check that every target and variable has a line in make help
make check-help

# clean up the project directory
make clean
```

Every target that compiles builds for `DEVICE`, which defaults to `epix2pro47mm`, the reference device;
override it with `make build DEVICE=venu3` for any other product listed in `manifest.xml`. `make build`
needs no arguments at all.

Every target that compiles also builds one edition, `EDITION`, which defaults to `lite`. With
`EDITION=premium` the same targets build Premium instead -- `build`, `run`, `test`, `sideload` and
`export` alike -- and write `MatrixTimePremium.prg` and `export/MatrixTimePremium-<version>.iq`, so
neither edition's output overwrites the other's. Any other value is refused before anything runs.
`graphics` and `hero` follow `EDITION` too, and so does `preview`, though none of the three compiles
on the desktop.

`make export` is the exception, and the only compiling target that ignores `DEVICE`: it packages every
product the edition's manifest names -- `manifest.xml` for Lite, `manifest-premium.xml` for Premium --
into one signed `.iq` under `export/`, which is the file the Connect IQ store takes. The file is named
by edition and by the version in that manifest, `export/MatrixTime-1.0.1.iq`, so bundles of two
versions never share a name (#216). There is no `v`: that is how the tag is spelt, and an export reads
the manifest, often on a commit no tag names. Each run removes the bundle it is about to write before
it builds, so a failed run cannot leave an old one at the path that gets uploaded. The bundle is built
as `<app>.iq` under `export/.stage/` and only then moved to its versioned name, because `monkeyc`
names the `.prg` files inside a bundle after the bundle itself: the inner names stay `<app>.prg`,
`MatrixTime.prg` or `MatrixTimePremium.prg`, as in every public bundle the store has taken (#221). The
export also strips debug information, which `make build` deliberately keeps so that the simulator and
the profiler have something to say. `monkeyc` counts part numbers rather than products as it works, so
it reports more devices than the manifest lists -- several products ship under more than one part, and
`venu2` under four. The whole set builds in well under a minute, and this is the only build that
exercises the packaging step, so it is worth running before a release even when nothing about the
devices has changed. A `v*` tag runs the same target in CI for both editions, each at its manifest's
version, and attaches the output to a draft release (see [Releases](#releases)); uploading a bundle to
the store is manual either way, through the store's web form.

`VERSION` chooses which store app `make export` packages for (#201). `public`, the default, is the
edition's own listing, under the application id in its manifest; it is what the release workflow
exports, and it refuses a manifest that carries the beta id. `beta` is the edition's store beta, a
separate Connect IQ app with an id of its own, which the Makefile records per edition as `BETA_ID`.
[`tools/export-beta.sh`](tools/export-beta.sh) copies the tree as `make check-lite` does, puts the
beta id into the copy's manifest, runs the ordinary export there, checks the id inside the finished
bundle, and only then writes `export/<app>-<version>-beta.iq`, removing the previous one first as the
public export does. The tracked manifest keeps the public id throughout, even if the run is
interrupted. A copy rather than a jungle setting, because `monkeyc` will not let a second jungle set
`project.manifest` again, nor take `-m` together with `-f`. The bundle is a 7-zip archive, so the
check needs a `tar` that reads 7-zip, which macOS's does; on Linux install `bsdtar` (Debian and
Ubuntu: `libarchive-tools`). It is looked for before the build. A beta keeps the manifest's version,
and the beta app, like the listing, takes a version once, so a second beta of one release needs a new
version. Lite has no store beta, so `make export VERSION=beta` refuses Lite until its `BETA_ID` is
set. Only `export` reads `VERSION`, and only from the command line: one exported in the shell is
ignored.

`make graphics` regenerates the images an edition's store listing uses that it owns -- the gallery
and the draft hero -- from whatever the face currently draws: eight in `store/lite/graphics/` for
Lite, fourteen in `store/premium/graphics/` for Premium. The published heroes, their banners and the
covers are left alone. It needs Docker running and
[`garmin-graphics-generator`](https://github.com/wkusnierczyk/garmin-graphics-generator) 0.5.1 or
newer for Lite, 0.6.0 or newer for Premium, and no SDK: the capture runs the Connect IQ simulator
inside a container under a virtual display, so there is no GUI to drive and no macOS
screen-recording permission to grant. `make hero` composes the published hero from its captures
with an image model, and needs 0.7.0. See [Store and README images](#store-and-readme-images).

`make check-fonts` and `make check-icons` are consistency checks rather than builds, and need no
SDK. `check-fonts` verifies that `fonts.xml`, `resolutions.json` and `charsets.json` agree with one
another and with the bitmaps on disk, that the rain charset is the same string in
`source/Matrix.mc`, `resources/fonts/charsets.json` and `tools/launcher_icon.py`, that the
base fonts are byte-identical to the generated reference-resolution ones, and that the size tables
in this file and in `fonts.md` are what the scaler produced. It checks Premium's fonts the same way,
against `premium/resources/fonts/` and `premium/fonts.md`, and also that Premium's
`resolutions.json` is Lite's, that `premium.jungle` adds the Premium font directory for every
family, that the seven time sizes grow at every resolution, and that the only Lite font ids Premium
repeats are the two it redraws in ExtraBold, `Time` and `TimeLarge`, at Lite's sizes. It also checks
that every time font holds exactly its edition's time charset -- digits, space and colon in Lite,
digits and colon in Premium, which draws no space since its hour is unpadded -- and Premium's Extra
extra small the date's `-` as well, with one advance in every family, since the time depends on
equal cells: Lite's is always five wide, and Premium's changes width only when its hour gains or
loses a digit. It also checks that every glyph of a Premium time font fills its whole cell, as wide
as its advance and as tall as the line, since the time alignment setting keeps that box on the glass
and counts on no digit reaching outside it. For the hollow fonts it also checks that each file
carries the stroke the scaler's rule gives for its family, that the size tables give the same
strokes and label exactly those fonts hollow, that no generated `fonts.xml` keeps the `stroke`
attribute, and that every hollow `.fnt` has its filled twin's metrics in every family, so switching
style never moves the time. `check-icons` does the same for both editions' launcher icons and their
per-product mappings in `monkey.jungle` and `premium.jungle`, and for both store covers; see
[Launcher icon](#launcher-icon).

`make run` and `make test` start the simulator themselves when it is not already up, wait for it to
accept connections, and then load the binary into it. Neither hangs waiting for the simulator: both
give up with a message after 60 seconds. The simulator port is assumed to be 1234; override it with
`make run SIM_PORT=<port>` if yours differs.

`make run` does not return once the binary is loaded. `monkeydo` stays attached for the life of the
app session to relay the app's console output to your terminal, so the command sits in the
foreground while the watch face runs; press Ctrl-C when you are done. `make test` also uses
`monkeydo`, but captures its output and does return.

### Previewing the settings
<sub>[↑↑ TOC](#table-of-contents) · [↑ Build, test, deploy](#build-test-deploy) · [← From the command line](#from-the-command-line) · [Editions in the build →](#editions-in-the-build)</sub>


`make preview` captures the face once per combination of its settings and lays the frames out as one
labelled contact sheet, which is how a setting is reviewed before it merges (#140). It is for review,
not for the store: the output goes to `.dev/scratchpad/preview/<edition>/`, which is gitignored, as
`contact-sheet.png`, one directory of frames per build, and an `index.json` naming the settings each
directory holds.

```bash
# every Premium setting, one at a time, the others at their defaults; the preset lists
# are actions, not a look, and are left out
make preview EDITION=premium

# only the settings named
make preview EDITION=premium VARY="timeSize timeStyle"

# every pair of values of two settings: styles across, sizes down
make preview EDITION=premium GRID="timeStyle timeSize"

# only the combinations a JSON list names, e.g. [{"timeSize": "6", "timeStyle": "1"}, {}]
make preview EDITION=premium CASES=cases.json

# the woken screen only
make preview EDITION=premium VARY=timeColor SCENES=woken

# anything else garmin-graphics-generator shots takes, such as a narrower list of values
make preview EDITION=premium PREVIEW_FLAGS="--set timeSize=0,6"
```

Every combination is captured in two scenes, each a block of the sheet under its own heading, so every
tile says which screen it shows: `woken`, and `always-on`, from the same forced build `make graphics`
captures `MatrixTime5.png` from (see [Store and README images](#store-and-readme-images)). The time
colour and the always-on brightness reach the always-on screen, and a preview of the woken screen
alone would not show them. The time size, style and alignment deliberately do not: the always-on time
is the filled Extra large, centred, whatever they hold, so for those `SCENES=woken` halves the wait.
`SCENES=woken` or `SCENES=always-on` keeps one.

Lite has no settings, so `make preview` without `EDITION=premium` captures Lite's defaults, one build
per scene, and refuses `VARY`, `GRID` and `CASES`.

A setting is applied by rewriting its property's default in a copy of the tree inside the container
and building that, so the tree is never written to, and nothing about the simulator's saved settings
can leak into a tile. It is slow: each combination is a build of its own, compiled and then captured
on a freshly started simulator, and on an arm64 Mac, where the image runs emulated, that is about a
minute a build: one setting of three values, in both scenes, took six minutes. The full Premium sweep
is 28 builds in each scene, about an hour, so narrow it with `VARY` when one setting is what
changed. Tiles taken a minute apart show different times, and the rain differs in every frame;
neither is a difference between settings.

It needs what `make graphics` needs -- Docker, and no SDK -- and
[`garmin-graphics-generator`](https://github.com/wkusnierczyk/garmin-graphics-generator) 0.6.0 or
newer, the first release that captures across settings. `PLATFORM`, `TZ_NAME` and `DEVICE` apply as
they do to the other targets.

```bash
pip install 'garmin-graphics-generator @ git+https://github.com/wkusnierczyk/garmin-graphics-generator@v0.6.0'
```

### Editions in the build
<sub>[↑↑ TOC](#table-of-contents) · [↑ Build, test, deploy](#build-test-deploy) · [← Previewing the settings](#previewing-the-settings) · [Unit tests →](#unit-tests)</sub>


Each edition is `monkey.jungle`, which holds every setting the two share, followed by the edition's own
jungle, which names its manifest and adds what is its alone:

| Edition | `monkeyc -f` | Manifest | Output |
| :------ | :----------- | :------- | :----- |
| Lite | `monkey.jungle;lite.jungle` | `manifest.xml` | `MatrixTime.prg`, `export/MatrixTime-<version>.iq` |
| Premium | `monkey.jungle;premium.jungle` | `manifest-premium.xml` | `MatrixTimePremium.prg`, `export/MatrixTimePremium-<version>.iq` |

The split is forced by `monkeyc`, which will not set `project.manifest` twice in one build: every other
jungle property is simply overridden by a later file, but a second manifest is an error. So the shared
jungle names none, and building it alone fails loudly instead of building one edition by default.

**The edition jungle always comes last.** Each edition keeps the other's code out by *appending* an
annotation to the exclusion list: `lite.jungle` excludes `(:premium)`, `premium.jungle` excludes
`(:lite)`. A jungle layered after it that *replaced* the list would drop that exclusion without a word
-- `graphics.jungle` replaces the list, which is why the always-on captures build
`monkey.jungle;graphics.jungle;lite.jungle` and `monkey.jungle;graphics.jungle;premium.jungle`, and
never put the edition jungle before it.

Premium-only code goes in `premium/source/`, which is on Premium's source path and on no other. Small
differences inside a shared file take a `(:premium)` or `(:lite)` annotation instead. A whole
Premium-only file belongs in `premium/` rather than in `source/` under an annotation, because a file on
Lite's path costs Lite bytes even when every declaration in it is excluded.

`premium/resources/` is deliberately on no resource path. It holds the configuration for
`garmin-font-scaler` that Premium's fonts are generated from -- the scaler is run with
`--project-dir premium`, which writes to `premium/resources-<family>/` and leaves Lite's font directories
alone -- and its `fonts.xml` declares the same `jsonData` ids Lite's does, so compiling it would collide.
Its typeface is a symlink to Lite's, so there is one copy in LFS, not two.

Premium's settings are resources in `premium/resources-base/`: `settings/settings.xml`, and a
`properties/properties.xml` that joins Lite's property table rather than replacing it, so the schema
marker Lite depends on is still there. Code that reads a setting is Premium-only and lives in
`premium/source/`. So does the watch's menu for the same settings, in `SettingsMenu.mc`:
`App.getSettingsView` returns its `SettingsMenuView` and `SettingsMenuDelegate`. What a shared file
needs to react to a setting is annotated `(:premium)`, with a `(:lite)` twin where Lite must keep its
own version, as `App.getInitialView` does.

The [About](#about) entry's version and commit are written by `make` into every Premium build
(#181), since an app cannot read its own version. Before `build`, `test` and `export` compile Premium,
they write `premium/resources-stamp/strings/stamp.xml`, whose `AppVersion` is the version in
`manifest-premium.xml`, read as `make export` reads it for the bundle's name, and whose `AppCommit` is
the first seven hex digits of the commit checked out, with `-dirty` after them when the tree differs
from it: a tracked file changed, or a new file git does not ignore. Seven exactly, rather than git's
`--short`, whose length grows with the repository, so a commit always reads the same. A manifest with
no `MAJOR.MINOR.PATCH` version, or a tree that is not a git checkout, fails the build. The commit
rather than the day of the build, so that a Premium build depends on its commit, not on when it is
made: with the same SDK, device definitions and key, two release builds of one tree (`make export`, or
`make build RELEASE=1`) give byte-identical `.prg` files, and a release's `.prg` files can be made
again from its tag byte for byte. A debug build cannot be compared so, since it embeds the absolute
build path. The release's bundle as a whole cannot be made again either: each `debug.xml` in an `.iq`
holds the temporary path `monkeyc` exported through, which differs on every export, and the archive
records each file's time of export (#251). [Releases](#releases) says how to rebuild a release's `.prg`
files and compare them. `tools/export-beta.sh` builds in a copy with no `.git`, so it passes the commit
in as `APP_COMMIT`, which is checked for its shape before use. `premium.jungle` puts
`premium/resources-stamp` after `premium/resources-base`, so the two strings replace the `Unknown`
fallbacks committed there. The directory is gitignored, and `make clean` removes it. A build that does
not go through `make`, such as the capture tools' container builds, shows the stamp the last `make`
build left, or `Unknown` on a clean tree: `monkeyc` skips a resource path that does not exist.
`AboutTest` fails on a build that was not stamped, and CI's export step deletes the stamp first and
fails unless the export wrote it again: a stamp left by an earlier build would otherwise pass for the
export's own; it also requires the commit without `-dirty`, since nothing before the export may change
a tracked file. Lite reads none of it, so `make check-lite` holds.

Three checks keep the editions honest:

* `make check-manifests` fails if `manifest-premium.xml` differs from `manifest.xml` in anything but
  the application id, which must differ, and the version. The product list lives in both, and a product
  added to one alone would ship one edition to a watch the other does not support. It is a check rather
  than a generator: the copy is small, and a check in CI cannot be forgotten before a commit. Pure
  Python, no SDK.
* `make check-lite` builds Lite twice per product, once from the tree and once from a copy with
  every Premium-only file the build reads deleted (`premium/`, `premium.jungle`,
  `manifest-premium.xml`; not `store/premium/`, its store texts and images, which no build reads),
  and fails unless the two PRGs are byte for byte identical. They are **release** builds: a debug
  build embeds the absolute build path and line numbers, so it would differ whatever the copy
  contained. It builds `DEVICE`, or the list in `DEVICES`; CI passes one product per device family.
* `source/tests/EditionTest.mc` holds one `(:lite)` test and one `(:premium)` test, each asserting its
  own edition's name. Compiled into the other edition -- because an exclusion was dropped -- either one
  fails there. `premium/source/tests/EditionTest.mc` does the same for `premium/source/`, and is the
  proof that the directory compiles at all before any Premium feature has put code in it.

`make check-lite` cannot see a `(:premium)` declaration leaking out of a shared file, since the copy
has the same file and the same `lite.jungle`; that is the unit tests' job.

### Unit tests
<sub>[↑↑ TOC](#table-of-contents) · [↑ Build, test, deploy](#build-test-deploy) · [← Editions in the build](#editions-in-the-build) · [Sideloading to the watch →](#sideloading-to-the-watch)</sub>


`make test` compiles a unit-test binary, loads it into the simulator and reports the result. The suite
lives in `source/tests/` and runs on Garmin's Run No Evil framework, which only exists inside the
simulator -- there is no way to run these on a watch, or without the SDK.

The tests cover the arithmetic behind the scene rather than the pixels: the trail's colour ramp, the
grid's size and origin, the round-display cull, the always-on jitter and the clock string all live in
`source/utils/RainMath.mc` as pure functions, and `RainMathTest` checks them against expected values
and against the properties they are supposed to hold, including the size of each edition's jitter
square and each edition's clock string: Lite's always five characters, Premium's with no blank
before a single-digit hour. `DigitalRainTest` covers what cannot be reduced
to numbers -- the head and shade indices inside the drawing loop -- by drawing enough frames into a
scratch bitmap for every index the ring can produce.

`EditionTest`, in `source/tests/` and `premium/source/tests/`, checks that each edition carries its own
name and none of the other's code; see [Editions in the build](#editions-in-the-build).

`PropertyUtilsTest` covers `source/utils/PropertyUtils.mc`, whose one function Lite never calls. What
it really checks is the resource: `resources/properties/properties.xml` declares one property, and that
declaration is what lets `Properties.getValue` fall back to the default on an unknown key instead of
taking the app down with an error no `catch` clause sees (#91, #93). Remove the resource, or empty it
out, and both tests report an error rather than a failure.

`TimeSizeTest`, in `premium/source/tests/`, covers the Premium time size setting: that Premium's
property joins Lite's table instead of replacing it, that each of the seven sizes is kept and
anything else, of any type, falls back to Medium, the default, that each stored value draws the font
it drew before the sizes were renamed, that a settings change reaches the font the face draws, and
that the seven fonts really do grow in height on the product under test.

`LowPowerFontTest`, also in `premium/source/tests/`, covers Premium's always-on font: that it is
Extra large under all fourteen combinations of time size and style, that it is loaded from the
filled font's id and not the hollow one's (which share every metric, so only the id can tell them
apart), that a filled Extra large woken time is drawn in that same font rather than a second
copy of it, that every other combination loads a font of its own, and that the always-on scene draws
in it at every corner of the jitter square.

`TrailLengthTest`, also in `premium/source/tests/`, covers the trail length setting: that the property
is declared, that each offered length is kept and anything that is not a percentage strictly between 0
and 100 falls back to 50%, that 50% is exactly Lite's half screen on every ring, that a trail always
keeps at least one lit row and, on any ring of two rows or more, one black one, and that a settings
change reaches the ramp a falling rain draws.

`TimeColorTest`, also in `premium/source/tests/`, covers the time colour setting: that the property is
declared, that anything but an index into the palette falls back to Green, that Green is Lite's colour
both woken and always-on, that the always-on colour is each brightness level's share of each channel,
and that a settings change reaches both colours the face draws the time in.

`AlwaysOnBrightnessTest`, also in `premium/source/tests/`, covers the always-on brightness setting:
that the property is declared, that anything but Bright, Dimmed or Dim falls back to Bright, that each
level is dimmer than the one before it and Dim is Lite's two thirds, and that a settings change reaches
the always-on colour without touching the woken one.

`RainColorTest`, also in `premium/source/tests/`, covers the rain colour setting and the two-colour ramp
it builds, `RainMath.gradient`: that the property is declared, that anything but an index into the
palette falls back to Green, that a plain colour gives exactly Lite's one-colour ramp at every trail
length, that every gradient starts at its head colour and has cooled to its tail colour by the last lit row,
that every palette entry fades in distinct, lit steps at the shortest trail length and is no darker than
pure red, and that a settings
change reaches the ramp a falling rain draws.

`TimeStyleTest`, also in `premium/source/tests/`, covers the time style setting: that the property
is declared, that anything but Hollow falls back to Filled, that hollow Small and every size above
it map to their hollow fonts and every other size and style maps to none, that a hollow
font is exactly as tall and as wide as its filled twin, so switching style never moves the time,
that no time size or style draws the woken time on a box, and that the style never changes the
size. The mapping is the one value `reloadTimeFont` loads the font from; which of two fonts of the
same size was loaded cannot itself be observed from a test.

`TimeAlignTest`, also in `premium/source/tests/`, covers the time alignment setting: that the property
is declared, that anything but Left, Centre or Right falls back to Centre, the margin against values
worked by hand, that the box every time font fills stays on the glass at the left and the right and
keeps a gap from the edge, that a settings change reaches the `drawText` the woken time is drawn
with, and that the always-on time stays centred under every alignment. The last two draw a frame into
`RecordingDc`, a stand-in for the screen's `Dc` that records the last text drawn and where. CI runs the suite
on one product; the margin was checked on one product per supported resolution when the setting
landed, and again when Extra large and Extra extra large were added.

`DateFieldTest`, also in `premium/source/tests/`, covers the date setting: that the property is
declared, that anything but On falls back to Off, that the date is ISO and zero-padded, its position
against values worked by hand, that at every time size and alignment the date's box stays on the
glass under the time's and never sits outside the time's edge, that a settings change reaches the
`drawText` the date is drawn with, that no date is drawn when it is off or on the always-on screen,
and that the date font is held only while the date is on, and is the time's own font at Extra extra
small.

`SettingsMenuTest`, also in `premium/source/tests/`, covers the settings menu on the watch: that
every value it offers has a label and is kept as it is by the setting it belongs to, so the menu can
never write a value the face would ignore, that each value is shown with its own label, that the
open menu shows a value changed from the phone, that selecting steps to the next value and wraps,
Extra extra large back to Extra extra small, and that a trail length the list does not offer steps
to the next offered one.

`AboutTest`, also in `premium/source/tests/`, covers the About entry: that the build under test
carries a stamped version and commit, `MAJOR.MINOR.PATCH` and seven hex digits, rather than the
`Unknown` fallbacks, so it fails if the stamp stops reaching the build; that About is the settings
menu's last item, with Build information under it; that selecting it opens its page, the preset items
theirs and a setting none; that the page draws the version, the build and the contact address, each
under its label, centred and in order, and nothing else; that every line of it stays on the glass, a
`-dirty` build included; and that select on the page does nothing.

`PresetsTest`, also in `premium/source/tests/`, covers the presets: that a load brings back every
setting of the saved look and leaves always-on brightness and the date alone, that an empty slot loads
nothing and a setting missing from a saved preset is left as it is, that a load or save picked on the
phone is acted on and the list set back to None, that only a slot number counts as a request, that a
slot with no name is Preset N, that slots 1 to 3 ship with the Green, Red and Blue looks and slots 4
and 5 empty, and that saving over a shipped look replaces it.

Run No Evil strips every `(:test)` function from ordinary builds, so none of this reaches a watch. The
edition tests are module-level functions rather than classes and leave nothing behind in a release
build; `make check-lite` depends on that. The test classes carry the annotation themselves, which drops their bodies too. Lite has three, which
leave 240 bytes of class shell in its `.prg` -- 0.22% of it, and nothing at all in the memory budget,
since none of them is ever instantiated. Premium adds fourteen, `TimeSizeTest`, `LowPowerFontTest`,
`TrailLengthTest`, `TimeColorTest`, `RainColorTest`, `TimeStyleTest`, `TimeAlignTest`, `RecordingDc`,
`AlwaysOnBrightnessTest`, `DateFieldTest`, `SettingsMenuTest`, `AboutTest`, `PageRecorder` and
`PresetsTest`.

Note that `monkeydo` exits non-zero whether the suite passes or fails, so `make test` reads the summary
line rather than the exit status. A run that cannot reach the simulator prints no summary and is
reported as a failure, which is the intended behaviour.

### Sideloading to the watch
<sub>[↑↑ TOC](#table-of-contents) · [↑ Build, test, deploy](#build-test-deploy) · [← Unit tests](#unit-tests) · [Continuous integration →](#continuous-integration)</sub>


`make sideload` builds the binary and copies it into `GARMIN/Apps` on a watch connected by USB, which
is the whole of what installing a development build takes: the watch face appears in the watch face
list on the device, with no store submission and no phone involved.

The transfer goes over MTP rather than mass storage. macOS does not mount MTP devices as volumes --
that is what OpenMTP exists to work around -- and the reference device presents nothing macOS will
mount: with the watch attached, nothing appears under `/Volumes`. The target therefore needs a
command-line MTP client, which is the one dependency it adds:

```bash
brew install libmtp
```

The device is read off the watch rather than assumed. `tools/sideload.sh` pulls `GarminDevice.xml` off
the watch, takes the part number out of it, matches that against the SDK's own device definitions, and
builds for whatever comes back. `make sideload` therefore needs no `DEVICE`, and a `DEVICE` passed
anyway is checked against the watch and refused when the two disagree: a `.prg` built for another
product installs without complaint and fails only once the watch tries to run it, which is a slow way
to find out.

What landed is verified rather than assumed. The size is read back off the watch and compared with the
local file, and a short copy is deleted instead of being left to fail on the wrist. So is whatever a
transfer that failed leaves behind, whether it was stopped, crashed or exited with an error, and a
copy whose size cannot be read back afterwards, complete or not (#265). The copy already on the
watch is deleted before the transfer, so once the removal of what the transfer left is confirmed,
the watch has no copy of the `.prg` rather than part of one, and the run says so. When it cannot be
confirmed -- a delete or a listing that was itself stopped, failed or crashed, or a listing that
found no watch -- the run says instead that a partial copy may be left, and the next
`make sideload` removes it before it sends. It also removes what a run interrupted with Ctrl-C
during the transfer leaves, since that run removes nothing on its way out. None of this can
lean on exit statuses -- `mtp-sendfile` exits 0 whether it transferred the file or skipped it
entirely -- so the script reads the tools' output instead, and the comments in it say where each of
those quirks was measured.

`make sideload` does not give up on a watch that is slow to show up. A watch just plugged in or
restarted can take tens of seconds to offer MTP, while already showing its USB screen: at first it is
not on the USB bus at all, then it is there under a Garmin id that libmtp cannot open, and the first
read once it answers can still fail. One probe against a watch in that state hung for nearly five
minutes. So the target waits for the watch, retries what fails, and puts a time limit on every libmtp
call (#254):

* **It waits** up to five minutes for a watch to appear, looking every 5 seconds. Each look, and the
  time spent so far, is reported, so a run left in a terminal says what it is doing, and the run
  carries on as soon as a watch is on the bus. The look is `mtp-detect`, which answers in about
  0.2 s, rather than the four-second file listing the detection proper uses.
* **It retries** the detection, and then the installation, up to six times each when no watch
  answered or when a read or a transfer failed: 5 seconds before the second attempt, and twice as
  long before each one after, 5, 10, 20, 40 and 80 s. A retried installation first deletes whatever
  copy the failed one left. What would only fail the same way again -- a watch this face does not
  support, a device definition that is not downloaded -- is reported at once, and a build that fails
  is not retried.
* **Every libmtp call has a time limit**: 15 s for a look, 60 s for a listing, a read or a delete,
  300 s for the transfer. A look that runs out counts as no watch yet, and any other call that runs
  out as a failed attempt. A call that crashes -- a libmtp broken by an upgrade, say -- ends the run
  at once, with what it printed and the signal that ended it: it is libmtp failing, not a watch that
  is slow to answer, and it is not retried. That includes a delete, and a transfer that crashes first
  has what it left removed. macOS has no `timeout`, so the limit is set with `perl`, which macOS and
  Linux both ship.

Each of these is a variable:

```bash
make sideload                   # wait up to five minutes, look every 5 s, six attempts each
make sideload WAIT=0            # the watch is on its cable already: no wait, still retried
make sideload WAIT=0 TRIES=1    # look once, try once, and stop at the first failure
make sideload WAIT=60 EVERY=10  # give up after a minute, looking every 10 seconds
make sideload TRIES=1           # one attempt at the detection, one at the installation
make sideload BACKOFF=2         # 2, 4, 8, 16 and 32 s between the attempts
```

`WAIT=1` means "yes, wait", for five minutes, rather than "wait one second", since a one-second wait
is no different from not waiting at all. `WAIT=0`, `no` or an empty `WAIT` skips the wait and goes
straight to the detection, which is still retried up to `TRIES` times: with no watch on the cable,
that is six listings and 155 s of backoff before it gives up, so `WAIT=0 TRIES=1` is the way to look
just once. The wait is always bounded -- there is no spelling of it that polls for ever. A look starts
only before the end of `WAIT`, and its time limit is cut to what is left of it, but never below 5 s,
since a watch can take a couple of seconds to answer: the wait can therefore run up to 5 s past
`WAIT`, never the full 15 s of a look that hangs. `WAIT` goes up to 3600 s and `EVERY` up to 600 s,
`TRIES` up to 20 and `BACKOFF` up to 600 s, and a gap never grows past an hour.

The SDK's device definitions, which the detection matches the part number against, are read from
`CIQ_HOME`, the SDK manager's directory. Its default is the macOS path; on Linux, pass the directory
that holds `Devices/` as `CIQ_HOME`, as well as `SDK_BIN`.

For the manual route, or for sideloading from another platform, see
[developer.garmin.com/connect-iq/connect-iq-basics/your-first-app](https://developer.garmin.com/connect-iq/connect-iq-basics/your-first-app/).

### Continuous integration
<sub>[↑↑ TOC](#table-of-contents) · [↑ Build, test, deploy](#build-test-deploy) · [← Sideloading to the watch](#sideloading-to-the-watch) · [Releases →](#releases)</sub>


Every push to `main`, every push to a `dev-<version>` release branch (`dev-*`) and every pull request
runs [`.github/workflows/build.yml`](.github/workflows/build.yml), which does three things (a pull
request from a fork, only the first; see the private image below):

| Job | What it proves |
| :-- | :------------- |
| `consistency checks` | `make check-fonts`, `make check-icons`, `make check-manifests` and `make check-help` pass, and `make help` runs. Python, with `garmin-graphics-generator` and Pillow for `check-icons`, no SDK, seconds. |
| `build (lite)`, `build (premium)` | the edition compiles, for one product per `deviceFamily`, and `make export` produces its store bundle. The Lite leg also runs `make check-lite` on the same products. |
| `unit tests (lite)`, `unit tests (premium)` | `make test` passes for the edition: the Run No Evil suite, in the simulator, under a virtual display. |

Both editions go through the same steps, as a matrix over `EDITION`. Each test leg gets a simulator of
its own because a second `monkeydo` session against a simulator the first still holds hangs rather than
fails.

Building one product per family rather than all fifty-one is the cheapest set that still compiles
every resolution and shape the face ships: resource qualifiers resolve per family, so within a family
the compiler sees the same sources, the same bitmaps and the same layout. The set is derived at run
time by `tools/ci-devices.py`, from `manifest.xml` and the SDK's device definitions, so a newly
supported product is covered the moment it is added and there is no list in the workflow to forget.
A product the manifest names but the SDK has no definition for fails the job rather than being
skipped -- that is the state in which the store bundle fails to build, and CI is the right place to
hear about it first.

The export step is a different check rather than a larger one. `monkeyc -e` builds every product in the
edition's manifest, `manifest.xml` or `manifest-premium.xml`, and fails if any single one of them lacks
a device definition -- so it covers what one-product-per-family cannot, and the `.iq` that gets
uploaded is proved on every CI run that builds (all but a fork's pull request) instead of on release
day. It is the same `make export` a developer runs, with the same flags, so there is no second spelling
of the build in the workflow; the bundle's size is logged and then discarded, since publishing it is
release automation's business rather than this job's.

The `build` and `unit tests` jobs run in our own tester image, `ghcr.io/wkusnierczyk/connectiq-tester`,
which carries the SDK, the device definitions and the simulator: tag `9.3.1-2026-12-16-4`, SDK 9.3.1 on
Ubuntu 24.04 with the device definitions of 2026-12-16, 180 of them, among them every product both
manifests name. The container is not a convenience: the SDK itself is a public download, but the device
definitions `monkeyc` needs are fetched by the SDK manager from Garmin behind an account sign-in, one
product at a time, and are not in the SDK archive. There is no fetch without a Garmin account's
credentials, which CI does not hold, so they have to arrive in the image. The image is ours rather than
[`ghcr.io/matco/connectiq-tester`](https://github.com/matco/connectiq-tester), which CI used until
1.2.0 (#257): it is built from a recipe derived from matco's, with the device definitions taken from
our own SDK manager installation, so that no third party redistributes Garmin's definitions on our
behalf. The image is pinned by digest rather than by tag -- a tag is mutable, and a retag would swap
both the build environment and the code CI runs with no diff here to show it -- so an SDK bump is a
deliberate, visible change with a green run behind it. The `Makefile`, by contrast, deliberately
follows whatever SDK the SDK manager has selected.

The image is a private package. Each container job logs in to `ghcr.io` with the run's own
`GITHUB_TOKEN`, which those jobs alone are given `packages: read` for, and the package grants this
repository read access (its *Manage Actions access* setting); without the grant the pull is refused.
Whether a pull request from a fork can pull it is not confirmed: its run gets this repository's
`GITHUB_TOKEN`, read-only, and no secrets. So for a fork's pull request the `build` and `unit tests`
jobs are skipped and only the `consistency checks` run, which saves it a red run that would say nothing
about the change; the push that lands it builds and tests it in full. That skip is not a security
boundary: a `pull_request` run uses the pull request's own `build.yml`, so a fork can remove it. What
keeps a fork's code from running here is the repository's approval policy for workflow runs from forks,
*all external contributors* (`all_external_contributors`; owner, 2026-12-17): every run from a fork
waits for the owner's approval.

No workflow in this repository selects anything by a mutable name. The image is pinned by digest, and
every action -- in `build.yml` and in [`release.yml`](#releases) alike -- by commit SHA, with the
release it was published as in a trailing comment. So is the `garmin-graphics-generator` that
`build.yml` installs for `check-icons`, and the Pillow beside it by exact version. A retargeted tag,
through upstream compromise or a maintainer's mistake, would change the code a workflow runs with no
diff here to show it. In `build.yml`, which holds no secret and is read-only, that costs a wrong CI
result -- a red run turned green. In `release.yml` it costs more: that workflow has the signing key on
the `bundle` job's filesystem and a `contents: write` token in the `release` job's environment, and an
action step can change `PATH` and the workspace for the steps after it, so "it only checks out the
code" bounds nothing. Bump a pin deliberately, and in every workflow that uses it.

No developer key is involved in any of these three jobs. CI generates a throwaway one per run and
discards it: `monkeyc` signs, it does not authenticate, so a build signed with a key made up on the
spot proves everything one signed with the real key would, and a secret is something no pull
request should be able to reach. The real key, the identity every published app is signed with,
appears only in the release workflow; see [Releases](#releases).

Every job checks out with Git LFS fetched. Several binaries here are LFS objects -- the launcher icon
fallback and both source typefaces among them -- and a checkout without it leaves a pointer file where
the `.png` should be: `check-icons` then fails on the fallback, which is not a PNG, and `monkeyc`
compiles the pointer as a drawable without a word. The first run of this workflow found exactly that;
see [Git LFS](#git-lfs) for what it looks like locally.

The unit tests run in a job of their own rather than as another step of `build`, because the two prove
different things and fail for different reasons: a red there is a compile failure, a red here is a
test failure, and reading one as the other wastes the first ten minutes of every investigation. They
need the simulator, which is a GUI application -- `monkeydo` pushes the test build into a *running*
one -- so the job starts an X server with `xvfb-run` and runs `make test` inside it. The same
`make test` a developer runs: `make sim` still probes port 1234 until the simulator accepts
connections rather than sleeping a fixed interval, which is why the job installs `netcat`, and the
suite's verdict is still read off the anchored `PASSED (` line rather than `monkeydo`'s exit status,
which is `1` whether every test passed or one failed (#23).

### Releases
<sub>[↑↑ TOC](#table-of-contents) · [↑ Build, test, deploy](#build-test-deploy) · [← Continuous integration](#continuous-integration)</sub>


A tag is a **code release** of the repository: one tag, one GitHub release, one `CHANGELOG.md`
section, shared by Lite and Premium. Each edition's **version** is the `version` in its own manifest,
`manifest.xml` for Lite and `manifest-premium.xml` for Premium. That is this repository's convention,
not Garmin's: for an app, neither the store nor the watch reads the attribute, and the version the
store shows is the one typed at upload (see
[the store report](#connect-iq-store-the-app-version-is-free-text-unchecked-against-the-bundle)). The
manifest is kept as the record because tooling can use it there: `tools/release-notes.py` checks it
against the tag, `make export` names the bundle after it, which is the name the version is copied
from, character for character, at upload, and every Premium build carries it for Premium's
[About](#about) entry to show on the watch (#181). The owner decides which editions get a new version
in a release (#186):

* a release that gives only Premium a new version sets `manifest-premium.xml` to the tag's version and
  leaves `manifest.xml` where it is;
* a release that gives both a new version sets both manifests;
* a release that gives neither a new version, one that changes only the tooling say, sets neither;
* so the two versions can differ, from each other and from the tag, but neither is ever ahead of it.
  `v1.0.2` is one: tooling only, with both editions left at 1.0.1. `v1.1.0` is another: Premium went
  to 1.1.0 for its About entry, and Lite stayed at 1.0.1.

Every release carries a bundle for both editions, each at its own manifest's version, so that one
release holds everything (#223). `v1.1.0`, which gave Premium a new version and left Lite at 1.0.1,
carries `MatrixTimePremium-1.1.0.iq` and `MatrixTime-1.0.1.iq`, the second built from 1.1.0's code at
the version in Lite's manifest. Where neither Lite's code and resources nor the build environment (the
SDK and device definitions, pinned by the container image) has changed, its `.prg` files are
byte-identical to those in the previous release's bundle, here `v1.0.3`'s `MatrixTime-1.0.1.iq`.
Premium's `.prg` files carry the commit they were built from, for its [About](#about) entry (#181), and
each closes with two 512-byte signatures by the developer key over all the bytes before them. So a
carried-over Premium bundle's `.prg` files differ from the previous release's in the commit and in the
signatures over it, by 1,024 to 1,030 bytes each between `v1.1.0` and `v1.1.1`, and the two never
compare equal. A build is byte for byte the same when its code and resources, the commit stamped in,
the build environment and the key all are. So the check holds all but the code fixed: rebuild the new
tag's bundle in the container image the previous release was built in (the digest its `release.yml`
pins), with the key the release secret holds and, for Premium, the previous release's commit stamped
in, and compare its `.prg` files with those in the previous release's bundle (#248). Equal `.prg` files
mean the carried-over edition's code and resources have not changed. `ghcr.io/matco/connectiq-tester`
has neither `git` nor `make`, so the command installs `make` and gives `APP_COMMIT` explicitly; it works
unchanged in our own image. From a clean checkout of the new tag, with its LFS files, for Premium:

```sh
docker run --rm --init --platform linux/amd64 --entrypoint /bin/bash \
  -v "$PWD":/src:ro -v <developer_key>:/key:ro -v <a scratch directory>:/out \
  <the image the previous tag pins> -c '
    apt-get update -qq && apt-get install -y -qq --no-install-recommends make >/dev/null &&
    cp -a /src /w && cd /w &&
    HOME=/root make export EDITION=premium SDK_BIN=/connectiq/bin DEV_KEY=/key \
      APP_COMMIT=<previous release commit, 7 hex digits> EXPORT_DIR=/out'
mkdir old new
bsdtar -xf <the previous release's MatrixTimePremium-<version>.iq> -C old
bsdtar -xf <a scratch directory>/MatrixTimePremium-<version>.iq -C new
for f in $(cd old && find . -name '*.prg'); do cmp old/$f new/$f; done
```

`EDITION=lite` and `MatrixTime-<version>.iq` for Lite, which stamps no commit. `EXPORT_DIR` keeps the
rebuilt bundle out of `export/`, whose bundles are the ones uploaded. Only the `.prg` files are
compared: each bundle's `debug.xml` holds the temporary path of its export (#251). `v1.1.1` passed the
check against `v1.1.0`, 65 `.prg` of 65.

Byte identity is not guaranteed across a change of toolchain, which is why the check holds the image
fixed rather than comparing two tags' bundles as released; between releases built in one image the two
are the same. `v1.2.0` is the first release built in another image: CI and `release.yml` moved from
`ghcr.io/matco/connectiq-tester` (SDK 9.2.0) to our own image (SDK 9.3.1, #257), and in this migration
Lite's release `.prg` files differ between the two images for the same code and key. So `v1.2.0`'s
carried-over bundles are rebuilt code under the old versions' names, not the binaries the store holds,
and the 1.2.0 release notes record that they were rebuilt under SDK 9.3.1. The check itself runs in
the image `v1.1.2` pins,
`ghcr.io/matco/connectiq-tester@sha256:64958e8fd2925d0c4986d72a9aa9d8e2101297a881354aab0118be2f1dc22105`:
on 2026-12-17, `dev-1.2.0` at `650bb8e`, the last code change before the release PR, rebuilt there
gave 65 `.prg` files of 65 byte-identical to those in `v1.1.2`'s bundles for each edition: Lite's
against `MatrixTime-1.0.1.iq`, and Premium's, stamped with `882de6c`, against
`MatrixTimePremium-1.1.0.iq`.

The release notes end with a *Bundles* list that says which bundles carry a new version at this tag and
which carry their version over. Uploading a bundle to the store is the owner's, and outside the
repository.

The texts the store shows are kept in [`store/`](store/), one directory per edition, as plain text,
since the store renders no Markdown: `description.txt`, the listing's description, and
`whats-new-<version>.txt`, each version's *What's New* from 1.0.0 on. They are not the GitHub
release's notes, which come from `CHANGELOG.md` and are written for this repository's readers. The PR
that gives an edition a new version adds its `whats-new-<version>.txt`, so the text is written and
reviewed before the upload, which publishes at once; the version check refuses the tag without it
(#240). *What's New* covers only what changed since the last upload, while the description carries
the whole feature list, so a PR that adds a feature updates `description.txt` too, and the new
description is pasted at that edition's next upload (#239). The listing's images sit beside the
texts, in `store/<edition>/graphics/` (#256); see [Store and README images](#store-and-readme-images).

Pushing a `v*` tag runs [`.github/workflows/release.yml`](.github/workflows/release.yml), which builds
both editions' store bundles, signs them with the real developer key, and attaches them to a **draft**
GitHub release carrying that version's `CHANGELOG.md` section as its notes. The bundles keep the names
`make export` gives them, by edition and version, such as `MatrixTime-1.0.1.iq` and
`MatrixTimePremium-1.1.0.iq` in `v1.1.0`; the export step checks each name against the version in
that edition's manifest. The 1.0.0 and 1.0.1 releases carry the tag in the asset name instead,
`MatrixTime-v1.0.1.iq`. Publishing the draft stays manual. A beta of the same code goes to the
edition's store beta instead: `make export EDITION=premium VERSION=beta`, run locally from the tagged
commit, which the workflow does not build (see [From the command line](#from-the-command-line)).

```bash
# the new version of each edition that gets one, its store/<edition>/whats-new-<version>.txt, and a
# dated CHANGELOG.md section come first
git tag vX.Y.Z
git push origin vX.Y.Z
```

| Job | What it proves |
| :-- | :------------- |
| `version check` | no edition's manifest is ahead of the tag's version, `CHANGELOG.md` has a dated section for it, and `store/` has a *What's New* for each edition with a new version and a description for every edition. Pure Python, no SDK, seconds. |
| `signed bundle (<edition> <version>)` | `make export EDITION=<edition>` produces the `.iq`, signed with the real key, under the version its manifest gives it. One job per edition, on every tag. |
| `draft release` | the bundles and the notes are attached to a draft release for that tag. |

The version check runs first, and before the container is even pulled, because a tag is a name someone
typed and nothing about `git tag` consults the manifests or `CHANGELOG.md`, and a version number, once
used in the store, cannot be used again. [`tools/release-notes.py`](tools/release-notes.py) refuses
the release unless the tag is `v` plus a version no edition's manifest is ahead of -- a manifest ahead
is a bump made for a later release, or a typo -- and unless `CHANGELOG.md` already carries a section
for it headed with a real `YYYY-MM-DD` date -- which puts the release notes ahead of the irreversible
step rather than behind it, the other half of what went wrong with 0.2.0. The date is matched as a
date rather than as "some token" on purpose: `## 0.3.0 -- TBD` is precisely the heading this gate
exists to refuse. The store's *What's New* is held to the same rule, since it is the text the upload
publishes: each edition the tag gives a new version needs a non-empty
`store/<edition>/whats-new-<version>.txt`, and every edition a non-empty
`store/<edition>/description.txt` (#240). An edition that carries its version over needs no
*What's New*, since its bundle is not uploaded, so a tooling-only release needs none.

The tagged commit is not re-tested here. `build.yml` runs on every push to `main`, every push to a
`dev-*` release branch and every pull request, so a tag placed on a commit that reached `main` the
normal way, a fast-forward to the head of `dev-<version>`, has already been built, exported and
tested, on its push to `dev-<version>` and again on `main`; tagging something else is a deliberate
act and is on you.

#### Setting up the key

Done once, before the first tagged release, and recorded here because a key that has to be set up
again -- on a fork, or after a repository move -- is set up wrongly by default. The key is an
**environment** secret, not a repository one:

```bash
# 1. the environment, with custom deployment policies turned on
gh api -X PUT repos/wkusnierczyk/garmin-matrix-time/environments/release --input - <<'JSON'
{"deployment_branch_policy": {"protected_branches": false, "custom_branch_policies": true}}
JSON

# 2. the only policy it gets: the v* tag rule
gh api -X POST repos/wkusnierczyk/garmin-matrix-time/environments/release/deployment-branch-policies \
  --input - <<'JSON'
{"name": "v*", "type": "tag"}
JSON

# 3. the key itself, base64 because a GitHub secret is text and the DER key is binary
base64 < ../garmin-keys/developer_key | gh secret set DEVELOPER_KEY --env release
```

Three calls, not one. The `PUT` only turns custom policies *on*; the policies themselves are separate
resources, and an environment left at step 1 admits nothing at all. In the web UI the same thing is
one form -- `Settings > Environments > New environment`, then `Deployment branches and tags` >
`Selected branches and tags` > add the tag rule `v*`, then the secret.

Two things to get right. `gh api -f` sends every value as a string, and these endpoints type-check,
so `-f 'deployment_branch_policy[protected_branches]=false'` is rejected with *`"false"` is not of
type `boolean`*; raw JSON on `--input -` sidesteps the question. And step 3 wants the DER file,
`developer_key`, not the PEM -- see [A developer key](#a-developer-key). The workflow checks which one
it got and says so, because `monkeyc` given the wrong one fails with a stack trace that mentions
neither.

Verify with `gh secret list --env release`, which should name `DEVELOPER_KEY`, and `gh secret list`,
which should stay **empty**: a repository-level secret of the same name would defeat the whole
arrangement.

The environment is the point of the exercise. `on: push: tags` already keeps pull requests away from
the secret, but that is a property of one file: a workflow added later could reference `DEVELOPER_KEY`
on any ref. A deployment rule of `v*` makes GitHub itself refuse the secret to any job that is not
running on a release tag, whatever that job's author intended. Note that the tag rule is the *only*
policy -- there is deliberately no branch policy beside it, so no branch ref qualifies at all. Adding
one later, for whatever convenience, widens the gate.

Which leaves **who can push a `v*` tag**, since that is now exactly who can sign a release as us.
`wkusnierczyk` is the only account with write access to this repository, so today that is one person,
and a fork cannot push a tag here at all. Before adding a collaborator, add a tag ruleset restricting
`v*` -- `.gitignore` guarding `developer_key*` is a second line of defence, not the mechanism, here or
anywhere else.

Publishing to the store is deliberately out of scope. Garmin's submission is a human review flow, and
the upload's first step alone moves the listing's version irreversibly, with the version typed into a
free text field rather than taken from anything in the bundle
([reported](#connect-iq-store-the-app-version-is-free-text-unchecked-against-the-bundle)). Automating
as far as a downloadable, correctly versioned, signed bundle is the useful part; the draft keeps the
last outward step a decision.

## Upstream bug reports
<sub>[↑↑ TOC](#table-of-contents) · [← Build, test, deploy](#build-test-deploy) · [↓ Connect IQ: `Properties.getValue` takes the app down when no property is declared](#connect-iq-propertiesgetvalue-takes-the-app-down-when-no-property-is-declared)</sub>


Four problems met while building, running and publishing this face turned out to lie, at least in
part, in the tools and the platform under it, and were reported where they belong. All four are worth
knowing about if you are working on a Connect IQ project of your own, because in each case the symptom
points somewhere other than the cause.

<a id="connect-iq-propertiesgetvalue-takes-the-app-down-when-no-property-is-declared"></a>
### Connect IQ: `Properties.getValue` takes the app down when no property is declared
<sub>[↑↑ TOC](#table-of-contents) · [↑ Upstream bug reports](#upstream-bug-reports) · [Connect IQ: `onUpdate` runs in always-on before `onEnterSleep` →](#connect-iq-onupdate-runs-in-always-on-before-onentersleep)</sub>


[forums.garmin.com bug report](https://forums.garmin.com/developer/connect-iq/i/bug-reports/properties-getvalue-crashes-the-app-uncatchably-instead-of-throwing-invalidkeyexception-when-no-property-is-declared)
· [#91](https://github.com/wkusnierczyk/garmin-matrix-time/issues/91),
[#93](https://github.com/wkusnierczyk/garmin-matrix-time/issues/93)

`Properties.getValue` is documented to raise `InvalidKeyException` for a key that is not declared. With
no property table compiled into the app at all, it does something else: it fails a level below the
language, with a system error that no `catch` clause sees, and the app goes down with it. A
`try`/`catch` written against the documented behaviour is therefore not the guard it looks like, and
neither is a `has` check.

An empty `<properties>` element is not a fix. It is valid by Garmin's own `resources.xsd` and it
crashes identically. What works is declaring at least one property, which is why
`resources/properties/properties.xml` exists here and why `PropertyUtilsTest` guards it.

Measured on SDK 9.2.0, `epix2pro47mm`.

<a id="connect-iq-onupdate-runs-in-always-on-before-onentersleep"></a>
### Connect IQ: `onUpdate` runs in always-on before `onEnterSleep`
<sub>[↑↑ TOC](#table-of-contents) · [↑ Upstream bug reports](#upstream-bug-reports) · [← Connect IQ: `Properties.getValue` takes the app down when no property is declared](#connect-iq-propertiesgetvalue-takes-the-app-down-when-no-property-is-declared) · [libmtp: one Garmin USB id listed twice, under a misspelled name →](#libmtp-one-garmin-usb-id-listed-twice-under-a-misspelled-name)</sub>


[forums.garmin.com bug report](https://forums.garmin.com/developer/connect-iq/i/bug-reports/watch-face-onupdate-runs-in-always-on-before-onentersleep-and-far-more-often-than-once-a-minute)
· [#191](https://github.com/wkusnierczyk/garmin-matrix-time/issues/191)

A watch face is documented to get `onEnterSleep` as the watch prepares to enter always-on, and
`onUpdate` once a minute from then on. On an epix Pro (Gen 2), neither held in what was measured:

* `onEnterSleep` ran after the display had already switched to always-on, in all four logged cases.
* In always-on, `onUpdate` was called far more often than once a minute: about 135 times in each of
  two logged stretches of about three minutes, mostly in unbroken runs one second apart. An 18-hour
  average of about 16 calls a minute, given earlier here and in the report, is withdrawn (#214): its
  counter also counted the frames drawn with the display off in sleep mode, all night.
* Over about 18 hours, `onUpdate` was called in always-on 375 times before `onEnterSleep` had
  told the face. The counter cannot say whether the callback was late, or the face had been started
  while the watch was already asleep, a case the documentation does not cover. The report asks
  Garmin which.

Until #191 this face picked its always-on scene from a flag that `onEnterSleep` sets and that starts
out as awake, so in frames like those it drew its woken scene, rain and all, while the watch was in
always-on. (The 375 were counted by a diagnostic build that drew the always-on scene in them
instead.) On AMOLED the burn-in protector then shut the always-on screen off, and it stayed off until
the face restarted. To the user the always-on face simply disappeared, and nothing was logged.
Garmin's own Analog sample keeps the same kind of flag, though only to decide whether to draw its
second hand.

Garmin's AMOLED FAQ recommends `System.getDisplayMode()` for telling the modes apart. Since #191 the
face reads it in `onUpdate` as well, and draws the always-on scene whenever either it or the flag says
the watch is asleep, except with the display off, when it draws nothing (#212). In every logged
transition the display mode changed first, so it is what catches those frames. The flag stays as a
second signal in case the display mode is ever the one that lags. It costs the frames drawn on waking
before `onExitSleep` arrives, one to three in each logged wake, which get the always-on scene, as
every wake did before.

Measured on SDK 9.2.0, `epix2pro47mm`, software 27.18.

<a id="libmtp-one-garmin-usb-id-listed-twice-under-a-misspelled-name"></a>
### libmtp: one Garmin USB id listed twice, under a misspelled name
<sub>[↑↑ TOC](#table-of-contents) · [↑ Upstream bug reports](#upstream-bug-reports) · [← Connect IQ: `onUpdate` runs in always-on before `onEnterSleep`](#connect-iq-onupdate-runs-in-always-on-before-onentersleep) · [Connect IQ store: the app version is free text, unchecked against the bundle →](#connect-iq-store-the-app-version-is-free-text-unchecked-against-the-bundle)</sub>


[libmtp#434](https://github.com/libmtp/libmtp/issues/434) ·
[libmtp#435](https://github.com/libmtp/libmtp/pull/435)

Found while building `make sideload`. `libmtp`'s device table carried two entries for Garmin product
id `0x4f43` -- the only duplicated Garmin id in it -- so only the first was ever reached, and its name
is a typo: `Euduro 2` for `Enduro 2`. The second entry named it `Fenix 7`, which is a different watch
again.

`0x4f43` is in fact the fenix 7X family: the fenix 7X, tactix 7, quatix 7X Solar and Enduro 2 share
one hardware id, which Garmin's own SDK confirms by mapping them all to the device definition
`fenix7x`. The patch collapses the two entries into one that names the family.

This is why `tools/sideload.sh` identifies a watch by the part number in `GarminDevice.xml` rather than
by the name `libmtp` reports. The part number comes from the device; the name comes from a table that
can be wrong.

<a id="connect-iq-store-the-app-version-is-free-text-unchecked-against-the-bundle"></a>
### Connect IQ store: the app version is free text, unchecked against the bundle
<sub>[↑↑ TOC](#table-of-contents) · [↑ Upstream bug reports](#upstream-bug-reports) · [← libmtp: one Garmin USB id listed twice, under a misspelled name](#libmtp-one-garmin-usb-id-listed-twice-under-a-misspelled-name)</sub>


[forums.garmin.com report](https://forums.garmin.com/developer/connect-iq/f/connect-iq-web-store/445730/store-upload-the-app-version-is-free-text-unchecked-against-the-iq-that-already-carries-it)
· [#121](https://github.com/wkusnierczyk/garmin-matrix-time/issues/121)

The store's upload form asks for the app version in a free text field. Tested on this face's store
beta, the form accepts any string (`foo bar`), a version that does not match the bundle, a version
earlier than the latest, and the same bundle again under a new version. It refuses only a version
string that has already been used, whatever the file. So the version the store shows is whatever was
typed, and a mistyped one can never be used again.

The report assumed that the `.iq` already carries the app's version, in the `version` attribute of
the manifest's `<iq:application>` element. For an app, Garmin does not define that attribute: the
SDK's *Manifest and Permissions* page (`doc/docs/Core_Topics/Manifest_and_Permissions.html` in SDK
9.2.0) documents `version` only on `<iq:depends>`, a barrel dependency, and *Shareable Libraries*
gives a barrel its own; of SDK 9.2.0's 43 sample apps, 38 have no `version` on `<iq:application>` and
the other 5 have `0.0.0`. The first reply to the report, from a community member, says the same: "The
version in project's manifest.xml is only used for barrels". `monkeyc` still copies the attribute
into an app's bundle -- `tar -xOf export/MatrixTime-1.0.1.iq manifest.xml` shows `version="1.0.1"`
-- but nothing reads it there. Not the store, as above, and not the watch: Lite's release `.prg` for
`epix2pro47mm` is byte for byte the same built at `version="1.0.1"` and at `version="7.8.9"`, while
changing the application id changes it, so the attribute never reaches the watch. SDK 9.2.0's API
has no call that returns an app's own version either, so Premium's [About](#about) entry, which shows
the installed version, has `make` write the manifest's version into every Premium build as a string
resource (#181). So the version in this repository's manifests is a convention of its
own, described under [Releases](#releases), and the store's version is only ever the one typed at
upload.

The upload step also publishes: "Upload and publish" makes the file and the typed version live
before the description and release notes are updated, which is how 0.2.0 went live under 0.1.0's
notes (#121). The report suggests uploading, then reviewing the details with the version prefilled
from the bundle -- which for an app would mean the store starting to read the manifest's `version`
-- and publishing only as the last step.

Publishing stays the owner's, so what this repository does is make the right version easy to read and
the notes ready in time. `make export` names each bundle after the version its manifest records,
`MatrixTime-1.0.1.iq` or `MatrixTimePremium-1.1.0.iq` (#216), and `tools/release-notes.py` refuses a
tag until `CHANGELOG.md` has a dated section for it and `store/` has the *What's New* of each edition
it gives a new version and every edition's description (#240), so the release notes and the texts
the upload publishes exist before anything is uploaded; see [Releases](#releases).

Tested on this face's store beta, 2026-10-08.
