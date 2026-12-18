# Graphics

The launcher icons, the store covers, the store and README images, and the hero.

## Table of Contents

- [Launcher icon](#launcher-icon)
  - [Premium launcher icon](#premium-launcher-icon)
- [Store and README images](#store-and-readme-images)
- [Tools](#tools)

<sub>**Navigation:** ↑↑ table of contents · ↑ parent section · ← previous at this level · ↓ subsection · next at this level →</sub>

## Launcher icon
<sub>[↑↑ TOC](#table-of-contents) · [↓ Premium launcher icon](#premium-launcher-icon) · [Store and README images →](#store-and-readme-images)</sub>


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

Install it as [Tools](#tools) says.

## Store and README images
<sub>[↑↑ TOC](#table-of-contents) · [← Launcher icon](#launcher-icon) · [Tools →](#tools)</sub>


Each edition has a store listing of its own, and so a set of images of its own: Lite's in
`store/lite/graphics/`, which also illustrate the README, and Premium's in `store/premium/graphics/`,
each beside its edition's [store texts](development.md#releases) (#256). No build reads them. Most of them are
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
| `MatrixTime4.png` | the same | the README's [Editions](../README.md#editions) table, and the [Features](settings.md#features) table | `make graphics` |
| `MatrixTime5.png` | the same, of the always-on screen | store gallery, and the [Features](settings.md#features) table | `make graphics` |
| `MatrixTimeHero.png` | the five captures recomposed at 1440 x 720, watches overlapping and seen from several viewpoints | store listing, social | composed by hand |
| `MatrixTimeHero-small.png` | the same composition at 900 x 450 | the banner at the top of the README, until Premium's replaced it | composed by hand |
| `MatrixTimeHero-draft.png` | the five captures scattered across 1440 x 720, face-on | fallback, and what a composed hero is judged against | `make graphics` |
| `MatrixTimeHero-draft-small.png` | the same composition at 900 x 450 | the same | `make graphics` |
| `MatrixTimeCover.png` | the launcher icon's artwork, 500 x 500 | store listing | `make icons` |

Premium's, in `store/premium/graphics/`:

| file | what it is | where it is used | made by |
|:--|:--|:--|:--|
| `MatrixTimePremium1.png` to `MatrixTimePremium3.png` | the three built-in presets, Green, Red and Blue, set into the watch render, 200 px wide | store gallery, and the [Features](settings.md#features) and [Presets](settings.md#presets) tables | `make graphics EDITION=premium` |
| `MatrixTimePremium4.png` | the same, of white-to-green rain under a hollow white time at Extra large | store gallery, and the [Features](settings.md#features) table | `make graphics EDITION=premium` |
| `MatrixTimePremium5.png` | the same, of the always-on screen | store gallery, and the [Features](settings.md#features) table | `make graphics EDITION=premium` |
| `MatrixTimePremiumHero.png` | the five captures recomposed at 1440 x 720, watches overlapping and seen from several viewpoints | store listing | `make hero EDITION=premium`, picked by hand |
| `MatrixTimePremiumHero-small.png` | the same composition at 900 x 450 | the banner at the top of the README | `make hero EDITION=premium`, with the hero |
| `MatrixTimePremiumHero-draft.png` | the five captures scattered across 1440 x 720, face-on | fallback, and what a composed hero is judged against | `make graphics EDITION=premium` |
| `MatrixTimePremium-default.png` | the face at its defaults, set into the watch render, 200 px wide | the README's [Editions](../README.md#editions) table, and the [Features](settings.md#features) table | `make graphics EDITION=premium` |
| `MatrixTimePremium-<setting>.png`, for `timeSize`, `trailLength`, `timeAlign`, `timeColor`, `rainColor`, `alwaysOnBrightness` and `date` | the same, with that one setting changed from its default | the [Features](settings.md#features) table | `make graphics EDITION=premium` |
| `MatrixTimePremiumCover.png` | Lite's cover with the star, 500 x 500 | store listing | `make icons` |

Premium has no raw capture, since nothing in its listing uses one, and no draft banner. The banner at
the top of the README is Premium's published hero at 900 x 450, written by `make hero` beside the hero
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

The prompts are [`tools/hero-prompt.txt`](../tools/hero-prompt.txt) for Lite and
[`premium/tools/hero-prompt.txt`](../premium/tools/hero-prompt.txt) for Premium. Each states what must not
change -- five watches, the screens believable, and no Arabic numerals in the rain, which the model
will otherwise put back -- alongside the limits on overlap, relative size and rotation, and asks for
2:1 at the largest size the model can produce. Premium's adds that the screens differ on purpose, in
rain colour and in the time's colour, size, position and style, and that each keeps its own look,
hollow digits included.

The second step crops each image about its centre to 2:1 and resizes it to **exactly 1440 x 720**,
which the store validates and rejects anything else for, and to the 900 x 450 banner too, as the
same image rather than a second composition. It then screens it: the size, the store's 2048 KB
limit, and that the crop was not enlarged, locally; and the watch count, any case cut off by the edge,
and the edition's own checks, [`tools/hero-checks.json`](../tools/hero-checks.json) or
[`premium/tools/hero-checks.json`](../premium/tools/hero-checks.json), by a vision model. Those ask, among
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
build; see [Editions in the build](development.md#editions-in-the-build) for why the order matters.

`make graphics` captures the face on `epix2pro47mm`, the reference device, and needs Docker running
and [`garmin-graphics-generator`](https://github.com/wkusnierczyk/garmin-graphics-generator): 0.5.1 or
newer for Lite, 0.6.0 or newer for Premium, and 0.7.0 or newer for `make hero`. `make icons` needs
0.8.1, and a pinned Pillow for the `python3` on `PATH`, so install it as [Tools](#tools) says,
which serves every target here.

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
The [product page](development.md#the-product-page) shows eleven of them from `docs/img/`, nine
as plain copies and the two heroes as WebP, which a rerun does not touch: copy or convert the changed
ones there too.

## Tools
<sub>[↑↑ TOC](#table-of-contents) · [← Store and README images](#store-and-readme-images)</sub>


Install [`garmin-graphics-generator`](https://github.com/wkusnierczyk/garmin-graphics-generator)
for the `python3` on `PATH`, not with pipx or into a separate venv: the Makefile runs the
tool through that `python3`, so that one Pillow draws Lite's icons, Premium's and the covers. A
different Pillow can antialias the glyphs differently, and the icons were generated with 12.1.0.
`make check-icons` would catch Premium drifting from Lite, but not both drifting together, so
regenerate with 12.1.0 unless the artwork is meant to change.

```bash
python3 -m pip install 'garmin-graphics-generator @ git+https://github.com/wkusnierczyk/garmin-graphics-generator@v0.8.1' 'Pillow==12.1.0'
```
