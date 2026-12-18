# The face and its settings

How the face draws, every Premium setting, the presets and About. The two editions side by side are on the [front page](../README.md#editions).

## Table of Contents

- [How the face draws](#how-the-face-draws)
- [Features](#features)
- [Premium settings](#premium-settings)
  - [Presets](#presets)
  - [About](#about)

<sub>**Navigation:** ↑↑ table of contents · ↑ parent section · ← previous at this level · ↓ subsection · next at this level →</sub>

## How the face draws
<sub>[↑↑ TOC](#table-of-contents) · [Features →](#features)</sub>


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

## Features
<sub>[↑↑ TOC](#table-of-contents) · [← How the face draws](#how-the-face-draws) · [Premium settings →](#premium-settings)</sub>


Lite has the first two of these features, and Premium has them all. Each Premium setting is shown on
the face at its defaults with that one setting changed, unless the row says otherwise;
[Premium settings](#premium-settings) describes every setting in full.

|Lite|Premium|Feature|
|:-:|:-:|:-|
|![Lite's digital rain](../store/lite/graphics/MatrixTime4.png)|![Premium at its defaults](../store/premium/graphics/MatrixTimePremium-default.png)|**Digital rain**<br/> An implementation of the digital rain design is used as a background for the current time. Lite draws a small time on a black box that keeps the rain out of the time field. Premium draws a larger, bolder time with no box, so the rain falls right up to the digits; shown at its defaults.
|![Lite's always-on screen](../store/lite/graphics/MatrixTime5.png)|![Premium's always-on screen](../store/premium/graphics/MatrixTimePremium5.png)|**Always-on display**<br/> In low-power mode the rain is left out and the time alone is drawn and moved to a different corner of a small square every minute. Lite draws it filled, at twice its woken size; Premium draws it filled at Extra large, whatever the woken time's size and style, at the brightness its settings choose. See **Always-on display** above for why the rain cannot stay.
||![Premium at time size Extra extra large](../store/premium/graphics/MatrixTimePremium-timeSize.png)|**Time size**<br/> Seven sizes, from Extra extra small, Lite's size, to Extra extra large; Medium is the default. Shown at Extra extra large.
||![Premium at trail length 25%](../store/premium/graphics/MatrixTimePremium-trailLength.png)|**Trail length**<br/> How far each column of rain fades behind its head: 25%, 50% or 75% of the screen; 50%, Lite's, is the default. Shown at 25%, which also draws about half the glyphs each frame.
||![Premium with a hollow time](../store/premium/graphics/MatrixTimePremium4.png)|**Time style**<br/> Filled or Hollow; Filled is the default. A hollow time is an outline, with the rain falling through the digits. Shown hollow in white at Extra large over the White to green rain, since a hollow time in the rain's own colour is hard to read.
||![Premium with the time at the right](../store/premium/graphics/MatrixTimePremium-timeAlign.png)|**Time alignment**<br/> Left, Centre or Right; Centre, Lite's, is the default. Shown at the right.
||![Premium with an amber time](../store/premium/graphics/MatrixTimePremium-timeColor.png)|**Time colour**<br/> Green, White, Cyan, Amber, Orange or Red; Green is the default. Shown in Amber.
||![Premium with orange rain](../store/premium/graphics/MatrixTimePremium-rainColor.png)|**Rain colour**<br/> Green, Cyan, Blue, Amber, Orange, Red or White, or a gradient, White to green or Green to teal; Green is the default. Any time colour goes with any rain colour. Shown in Orange.
||![Premium's always-on screen at Dim](../store/premium/graphics/MatrixTimePremium-alwaysOnBrightness.png)|**Always-on brightness**<br/> How bright the always-on time is: Bright, Dimmed or Dim; Bright is the default, and Dim is how Lite draws it. Shown at Dim.
||![Premium with the date](../store/premium/graphics/MatrixTimePremium-date.png)|**Date**<br/> Off or On: today's date under the time on the woken screen. Off is the default. Shown On.
||![Premium's Red preset](../store/premium/graphics/MatrixTimePremium2.png)|**Presets**<br/> Five slots, each a saved look that comes back in one step; three come filled, Green, Red and Blue. Shown: Red. See [Presets](#presets).

Lite has no customisation settings.

## Premium settings
<sub>[↑↑ TOC](#table-of-contents) · [← Features](#features) · [↓ Presets](#presets)</sub>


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
  [Fonts](fonts.md) for every resolution. Large is about 60% of the screen width on every resolution,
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
  at the 416x416 reference and scales with the screen, like the font sizes; see [Fonts](fonts.md). The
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

### Presets
<sub>[↑↑ TOC](#table-of-contents) · [↑ Premium settings](#premium-settings) · [About →](#about)</sub>


A preset is a saved look that can be brought back in one step. There are five slots. A preset holds
the look: time size, trail length, time style, time alignment, time colour and rain colour. Always-on
brightness and the date are not part of it, and loading a preset leaves them as they are.

Three slots come filled, and the other two are empty:

| Slot | Name | Time size | Trail length | Time style | Time alignment | Time colour | Rain colour |
| :-- | :-- | :-- | :-- | :-- | :-- | :-- | :-- |
| 1 | Green<br/><img src="../store/premium/graphics/MatrixTimePremium1.png" width="100" alt="Green preset"> | Medium | 25% | Filled | Right | White | Green |
| 2 | Red<br/><img src="../store/premium/graphics/MatrixTimePremium2.png" width="100" alt="Red preset"> | Large | 25% | Filled | Left | Orange | Red |
| 3 | Blue<br/><img src="../store/premium/graphics/MatrixTimePremium3.png" width="100" alt="Blue preset"> | Extra extra large | 75% | Hollow | Centre | Cyan | Blue |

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

### About
<sub>[↑↑ TOC](#table-of-contents) · [↑ Premium settings](#premium-settings) · [← Presets](#presets)</sub>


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
[the store report](upstream.md#connect-iq-store-the-app-version-is-free-text-unchecked-against-the-bundle)), so
`make` writes the version in `manifest-premium.xml` and the commit into every Premium build; see
[Editions in the build](development.md#editions-in-the-build). About has no entry in the Connect IQ app's settings,
which show the store's version and date already. Lite has no settings menu, and so no About.
