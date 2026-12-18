# Development

To modify and build the sources, you need to have installed:
* [Visual Studio Code](https://code.visualstudio.com/) with [Monkey C extension](https://developer.garmin.com/connect-iq/reference-guides/visual-studio-code-extension/).
* [Garmin Connect IQ SDK](https://developer.garmin.com/connect-iq/sdk/).
* [Git LFS](https://git-lfs.com) -- the typefaces, the launcher icon fallback and the graphics are
  LFS objects, and a clone made without it builds from pointer files without complaining.

## Table of Contents

- [Git LFS](#git-lfs)
- [A developer key](#a-developer-key)
- [From Visual Studio Code](#from-visual-studio-code)
- [From the command line](#from-the-command-line)
- [Previewing the settings](#previewing-the-settings)
- [Editions in the build](#editions-in-the-build)
- [Unit tests](#unit-tests)
- [Sideloading to the watch](#sideloading-to-the-watch)
- [Continuous integration](#continuous-integration)
- [The product page](#the-product-page)
- [Releases](#releases)
  - [Setting up the key](#setting-up-the-key)

<sub>**Navigation:** ↑↑ table of contents · ↑ parent section · ← previous at this level · ↓ subsection · next at this level →</sub>

## Git LFS
<sub>[↑↑ TOC](#table-of-contents) · [A developer key →](#a-developer-key)</sub>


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
* The README's and these pages' images render as broken links locally. On GitHub they are fine, which is why this
  is easy to miss.

This is how the first CI run failed (#102): `actions/checkout` does not fetch LFS objects unless
asked, so the runner reproduced a `git-lfs`-less clone exactly.

## A developer key
<sub>[↑↑ TOC](#table-of-contents) · [← Git LFS](#git-lfs) · [From Visual Studio Code →](#from-visual-studio-code)</sub>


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

## From Visual Studio Code
<sub>[↑↑ TOC](#table-of-contents) · [← A developer key](#a-developer-key) · [From the command line →](#from-the-command-line)</sub>


The [Monkey C Visual Studio Code Extension](https://developer.garmin.com/connect-iq/reference-guides/visual-studio-code-extension/)
reference guide covers the extension in full; what follows is the part of it this project actually uses.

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

## From the command line
<sub>[↑↑ TOC](#table-of-contents) · [← From Visual Studio Code](#from-visual-studio-code) · [Previewing the settings →](#previewing-the-settings)</sub>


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
[`tools/export-beta.sh`](../tools/export-beta.sh) copies the tree as `make check-lite` does, puts the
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

`make graphics` regenerates the store images from what the face draws, and `make hero` composes
the published hero; see [Store and README images](graphics.md#store-and-readme-images).

`make check-fonts` and `make check-icons` are consistency checks rather than builds, and need no
SDK. `check-fonts` verifies that `fonts.xml`, `resolutions.json` and `charsets.json` agree with one
another and with the bitmaps on disk, that the rain charset is the same string in
`source/Matrix.mc`, `resources/fonts/charsets.json` and `tools/launcher_icon.py`, that the
base fonts are byte-identical to the generated reference-resolution ones, and that the size tables
in [`docs/fonts.md`](fonts.md) are, line for line, the ones the scaler writes for the configuration;
`tools/font-tables.py --check` compares them with the scaler's own output where the scaler is
installed. `check-fonts` checks Premium's fonts the same way, against `premium/resources/fonts/` and
Premium's table in `docs/fonts.md`, and also that Premium's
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
[Launcher icon](graphics.md#launcher-icon).

`make run` and `make test` start the simulator themselves when it is not already up, wait for it to
accept connections, and then load the binary into it. Neither hangs waiting for the simulator: both
give up with a message after 60 seconds. The simulator port is assumed to be 1234; override it with
`make run SIM_PORT=<port>` if yours differs.

`make run` does not return once the binary is loaded. `monkeydo` stays attached for the life of the
app session to relay the app's console output to your terminal, so the command sits in the
foreground while the watch face runs; press Ctrl-C when you are done. `make test` also uses
`monkeydo`, but captures its output and does return.

## Previewing the settings
<sub>[↑↑ TOC](#table-of-contents) · [← From the command line](#from-the-command-line) · [Editions in the build →](#editions-in-the-build)</sub>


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
captures `MatrixTime5.png` from (see [Store and README images](graphics.md#store-and-readme-images)). The time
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

## Editions in the build
<sub>[↑↑ TOC](#table-of-contents) · [← Previewing the settings](#previewing-the-settings) · [Unit tests →](#unit-tests)</sub>


Matrix Time comes in two editions, built from this one source tree:

* **Lite** is the free edition. It is **frozen** as of 2026-09-24: it gets defect fixes only, and new
  features go to Premium.
* **Premium** is the paid edition. It is Lite plus whatever lives under `premium/`, and it is a
  separate app, with an application id of its own, so it installs alongside Lite rather than over it.

Everything Lite and Premium share is in `source/`, `resources/` and `monkey.jungle`. What only Premium
has goes in `premium/`: code in `premium/source/`, resources for every product in
`premium/resources-base/`, per-resolution resources, such as fonts, in `premium/resources-<family>/`, and
per-device launcher icons in `premium/resources-icon-<size>/`.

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

Lite has no customisation settings. It does ship a `resources/properties/properties.xml`, but the single property it declares is a schema marker with no entry in any settings screen, so nothing shows up in Connect IQ or on the watch. It is there because a build with no declared property has no property table at all, and reading a property from a table that does not exist takes the app down with an error no `catch` clause sees (#91, #93). It costs 96 bytes in the `.prg`.

Premium's settings are resources in `premium/resources-base/`: `settings/settings.xml`, and a
`properties/properties.xml` that joins Lite's property table rather than replacing it, so the schema
marker Lite depends on is still there. Code that reads a setting is Premium-only and lives in
`premium/source/`. So does the watch's menu for the same settings, in `SettingsMenu.mc`:
`App.getSettingsView` returns its `SettingsMenuView` and `SettingsMenuDelegate`. What a shared file
needs to react to a setting is annotated `(:premium)`, with a `(:lite)` twin where Lite must keep its
own version, as `App.getInitialView` does.

The [About](settings.md#about) entry's version and commit are written by `make` into every Premium build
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

## Unit tests
<sub>[↑↑ TOC](#table-of-contents) · [← Editions in the build](#editions-in-the-build) · [Sideloading to the watch →](#sideloading-to-the-watch)</sub>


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

## Sideloading to the watch
<sub>[↑↑ TOC](#table-of-contents) · [← Unit tests](#unit-tests) · [Continuous integration →](#continuous-integration)</sub>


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

## Continuous integration
<sub>[↑↑ TOC](#table-of-contents) · [← Sideloading to the watch](#sideloading-to-the-watch) · [The product page →](#the-product-page)</sub>


Every push to `main`, every push to a `dev-<version>` release branch (`dev-*`) and every pull request
runs [`.github/workflows/build.yml`](../.github/workflows/build.yml), which does three things (a pull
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

## The product page
<sub>[↑↑ TOC](#table-of-contents) · [← Continuous integration](#continuous-integration) · [Releases →](#releases)</sub>


The [product page](https://wkusnierczyk.github.io/garmin-matrix-time/) is the repository's GitHub
Pages site, served from `main`'s `docs/` from the first release that carries it. It is one page,
`docs/index.html`, with its fonts in `docs/fonts/` and its images in `docs/img/`; it loads nothing
from another site. Pages builds `docs/` with Jekyll, and `docs/_config.yml` leaves every Markdown
file out, so the detail pages beside it are read on GitHub only, and sets no theme, so Jekyll adds
no stylesheet. It is the family's product-page template filled with Matrix Time's values
(`templates/product-page/` in the playbook, wkusnierczyk/garmin-playbook#146): a change to its
layout, head or motion controller goes into the template and is regenerated here with its
`fill.py` and `examples/matrix-time/values.json`, so the two stay byte-identical; the hero's rain
is that example's own. To look at it locally:

```sh
python3 -m http.server --bind 127.0.0.1 --directory docs 8000   # then http://127.0.0.1:8000/
```

* **Images.** `docs/img/` holds the store images the page shows, committed as plain files, not Git
  LFS objects: Pages serves no LFS content, so a pointer would publish as a broken image.
  `.gitattributes` names its LFS files one by one, so a file added there stays plain unless a pattern
  is added that matches it. The nine `MatrixTime*.png` are byte-identical copies of the store's;
  the two heroes, `MatrixTimeHero-small.webp` and `MatrixTimePremiumHero-small.webp`, are WebP at
  quality 85, made from the store's `-small.png` heroes with `cwebp` (libwebp 1.6.0; `brew install
  webp`), about a tenth of the PNGs' size. After a store image changes, copy or convert it again
  and check that every file is an image, not a pointer:

  ```sh
  git lfs pull
  for f in docs/img/MatrixTime*.png; do cp store/*/graphics/"$(basename "$f")" "$f"; done
  cwebp -q 85 store/lite/graphics/MatrixTimeHero-small.png -o docs/img/MatrixTimeHero-small.webp
  cwebp -q 85 store/premium/graphics/MatrixTimePremiumHero-small.png -o docs/img/MatrixTimePremiumHero-small.webp
  file docs/img/*   # each one "PNG image data", "Web/P image" or "JPEG image data", none "ASCII text"
  ```

* **Link preview.** The head carries the tags a chat app or a social site reads when the page's link
  is shared: `og:type`, `og:site_name`, `og:title`, `og:description` (the page's description),
  `og:url`, `og:image` with its type, size and alt text, `twitter:card` (`summary_large_image`, which
  takes the rest from the `og:` tags) and a canonical link. `og:image` is an absolute URL, as the
  crawlers want. The picture, `docs/img/og-preview.jpg`, is the page's own hero at 1200x630: a
  capture of the live page with the rain paused and the clock at 10:10, the tagline, the buttons and
  the rain controls hidden, the text group centred on its ink, saved as a JPEG at quality 88 (about
  115 KB). Nothing regenerates it; after the hero changes, capture it again the same way.

* **Favicon.** The face's launcher icon, Lite's, drawn natively at 32 and 180 px by the renderer
  `make icons` uses, as `docs/img/favicon-32.png` (`rel="icon"`) and `docs/img/favicon-180.png`
  (`rel="apple-touch-icon"`). Draw them with the Pillow `make icons` uses (12.1.0, as CI pins), from
  the repository root, after `git lfs pull` (the renderer reads `resources/fonts/MatrixCodeNFI.ttf`):

  ```sh
  python3 -c 'import sys; sys.path.insert(0, "tools"); from launcher_icon import render
  for n in (32, 180): render(n).save(f"docs/img/favicon-{n}.png", optimize=True)'
  ```

* **Fonts.** `docs/fonts/` holds SUSE (400 and 600), SUSE Mono (400 and 800) and Noto Sans JP (500,
  only the 26 halfwidth katakana U+FF66 to U+FF7F that the rain draws), as WOFF2, with their OFL
  licences beside them. Each is a static instance of the variable font in
  [google/fonts](https://github.com/google/fonts), made with fontTools (`fonttools varLib.instancer
  --static --update-name-table`, so each names its own weight, such as *SUSE Mono ExtraBold*, then
  `pyftsubset --flavor=woff2`); SUSE and SUSE Mono are subset to Latin.

## Releases
<sub>[↑↑ TOC](#table-of-contents) · [← The product page](#the-product-page) · [↓ Setting up the key](#setting-up-the-key)</sub>


A tag is a **code release** of the repository: one tag, one GitHub release, one `CHANGELOG.md`
section, shared by Lite and Premium. Each edition's **version** is the `version` in its own manifest,
`manifest.xml` for Lite and `manifest-premium.xml` for Premium. That is this repository's convention,
not Garmin's: for an app, neither the store nor the watch reads the attribute, and the version the
store shows is the one typed at upload (see
[the store report](upstream.md#connect-iq-store-the-app-version-is-free-text-unchecked-against-the-bundle)). The
manifest is kept as the record because tooling can use it there: `tools/release-notes.py` checks it
against the tag, `make export` names the bundle after it, which is the name the version is copied
from, character for character, at upload, and every Premium build carries it for Premium's
[About](settings.md#about) entry to show on the watch (#181). The owner decides which editions get a new version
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
Premium's `.prg` files carry the commit they were built from, for its [About](settings.md#about) entry (#181), and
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

The texts the store shows are kept in [`store/`](../store/), one directory per edition, as plain text,
since the store renders no Markdown: `description.txt`, the listing's description, and
`whats-new-<version>.txt`, each version's *What's New* from 1.0.0 on. They are not the GitHub
release's notes, which come from `CHANGELOG.md` and are written for this repository's readers. The PR
that gives an edition a new version adds its `whats-new-<version>.txt`, so the text is written and
reviewed before the upload, which publishes at once; the version check refuses the tag without it
(#240). *What's New* covers only what changed since the last upload, while the description carries
the whole feature list, so a PR that adds a feature updates `description.txt` too, and the new
description is pasted at that edition's next upload (#239). The listing's images sit beside the
texts, in `store/<edition>/graphics/` (#256); see [Store and README images](graphics.md#store-and-readme-images).

Pushing a `v*` tag runs [`.github/workflows/release.yml`](../.github/workflows/release.yml), which builds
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
used in the store, cannot be used again. [`tools/release-notes.py`](../tools/release-notes.py) refuses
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

### Setting up the key
<sub>[↑↑ TOC](#table-of-contents) · [↑ Releases](#releases)</sub>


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
([reported](upstream.md#connect-iq-store-the-app-version-is-free-text-unchecked-against-the-bundle)). Automating
as far as a downloadable, correctly versioned, signed bundle is the useful part; the draft keeps the
last outward step a decision.
