# Changelog

Everything in Matrix Time that a user could notice, newest first. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/); the project follows
[semantic versioning](https://semver.org/spec/v2.0.0.html). A section is a code release, tagged `vX.Y.Z`
and shared by both editions. Each edition's version is the one in its own manifest, `manifest.xml`
for Lite and `manifest-premium.xml` for Premium. The owner decides which editions get a new version in
a release -- both, one or neither -- and only those move to the release's version, so the versions can
differ (#186). From 1.0.2 on, every release carries both editions' bundles, each at its own version
(#223).

Issue numbers in parentheses point at
[the tracker](https://github.com/wkusnierczyk/garmin-matrix-time/issues), where the reasoning behind
each change is recorded in full.

## 1.3.2 -- 2026-12-18

Documentation only: neither watch face changes, and Lite stays at 1.0.1 and Premium at 1.1.0. The
product page's rain no longer starts before the page is set up, and the page is now generated from
a product-page template shared by the family's faces. This release carries Lite's 1.0.1 bundle and
Premium's 1.1.0 bundle over, built from the same code as 1.3.1's in the same image (SDK 9.3.1, #257).
Lite's `.prg` files match 1.3.1's byte for byte, and Premium's do when built with 1.3.1's commit
stamped in. Premium's is rebuilt from this release's commit, and a watch with it would show that
commit in About; neither is uploaded, so a face installed from the store still shows 1.1.0's,
`9150087`.

### Internal

No user-visible effect on either watch face:

* The product page's rain starts only once the page is set up: under reduced motion it never ticks,
  not even before the hero is laid out, resizing does nothing until then, and a press on the pause
  button before then is kept. Review found the race. The page is now generated from a product-page
  template shared by the family's faces, filled with Matrix Time's values, and is regenerated
  rather than edited by hand (`docs/development.md`, *The product page*). (#284)

## 1.3.1 -- 2026-12-18

Documentation only: neither watch face changes, and Lite stays at 1.0.1 and Premium at 1.1.0. The
product page gets a preview for shared links and the face's launcher icon as its favicon. This
release carries Lite's 1.0.1 bundle and Premium's 1.1.0 bundle over, built from the same code as
1.3.0's in the same image (SDK 9.3.1, #257). Lite's `.prg` files match 1.3.0's byte for byte, and
Premium's do when built with 1.3.0's commit stamped in. Premium's is rebuilt from this release's
commit, and a watch with it would show that commit in About; neither is uploaded, so a face
installed from the store still shows 1.1.0's, `9150087`.

### Internal

No user-visible effect on either watch face:

* The product page shows a preview when its link is shared: Open Graph tags, a Twitter large-image
  card and a canonical link in its head, with a 1200x630 picture of the page's hero (the clock at
  10:10 over the rain), `docs/img/og-preview.jpg`. Its favicon is the face's launcher icon, Lite's,
  drawn by `tools/launcher_icon.py` at 32 and 180 px into `docs/img/`, instead of an inline SVG.
  `docs/development.md`, *The product page*, says how each is made. (#280)

## 1.3.0 -- 2026-12-18

Documentation and its tooling only: neither watch face changes, and Lite stays at 1.0.1 and Premium at
1.1.0. The README becomes the face's front page, with the detail in pages under `docs/`, and a product
page for GitHub Pages joins them. This release carries Lite's 1.0.1 bundle and Premium's 1.1.0 bundle
over, built from the same face code as 1.2.1's (comments aside) in the same image (SDK 9.3.1, #257).
Lite's `.prg` files match 1.2.1's byte for byte, and Premium's do when built with 1.2.1's commit
stamped in. Premium's is rebuilt from this release's commit, and a watch with it would show that
commit in About; neither is uploaded, so a face installed from the store still shows 1.1.0's,
`9150087`.

### Internal

No user-visible effect on either watch face:

* The README is the face's front page: the badges in three labelled lines (source, Lite, Premium),
  a short table of contents, the two editions side by side, the devices in a line, the build in
  three commands, and links to the detail, which moved to pages under `docs/`: `face.md` (how the
  face draws, and the always-on burn-in figures), `settings.md`, `devices.md` (new: the 51 products
  by screen, and why the face is AMOLED-only), `fonts.md`, `graphics.md`, `development.md` and
  `upstream.md`. The text moved as it was, apart from links that now cross pages, "this file", and
  these: the *Editions* prose became the README's table, with its two definitions kept in
  `development.md`, *Editions in the build*; the `make graphics` paragraph repeated under *From the
  command line* became a link to `graphics.md`; the `garmin-graphics-generator` install, given
  twice, is given once; and the face's topics took headings of their own. The font size tables,
  by element and by resolution for each edition, moved with the rest and live in `docs/fonts.md`
  only: the root `fonts.md` and `premium/fonts.md` are gone, `tools/font-tables.py` writes the
  scaler's tables there, and `make check-fonts` checks them there, line for line.
  `make check-icons` reads the icon table in `docs/graphics.md`. (#274)
* A product page for GitHub Pages, `docs/index.html`: the face over the digital rain, the two
  editions with their store links, store screenshots of both, and the devices in a line. Its fonts
  (SUSE, SUSE Mono, and Noto Sans JP's 26 halfwidth katakana) are bundled in `docs/fonts/` with
  their licences, and its images are in `docs/img/`, not Git LFS objects: copies of the store
  images, the two heroes as WebP, so the page loads nothing from another site. `docs/_config.yml`
  leaves the Markdown pages under `docs/` out of the site. Pages is enabled on `main`'s `docs/` once
  the page is there; `docs/development.md`, *The product page*, says how to update the copies.
  (#275)

## 1.2.1 -- 2026-12-18

Documentation only: neither watch face changes, and Lite stays at 1.0.1 and Premium at 1.1.0. This
release carries Lite's 1.0.1 bundle and Premium's 1.1.0 bundle over, built from the same code as
1.2.0's in the same image (SDK 9.3.1, #257). Lite's `.prg` files match 1.2.0's byte for byte, and
Premium's do when built with 1.2.0's commit stamped in. Premium's is rebuilt from this release's commit,
and a watch with it would show that commit in About; neither is uploaded, so a face installed from the
store still shows 1.1.0's, `9150087`.

### Internal

No user-visible effect on either watch face:

* 1.2.0's notes said a build by SDK 9.3.1 was not yet verified on a watch (#257). Debug builds of
  both editions, made by SDK 9.3.1 from 1.2.0's code with `make sideload`, are now checked on an
  epix Pro (Gen 2) 47mm: installed and worn, and both look right. The release bundles themselves were
  not installed. The same runs checked `make sideload` on the watch: it installed both editions at
  once on a watch that was ready, and, with its defaults, waited 66 s for Lite after a restart on the
  cable, and 76 s for Premium in a run started with the watch unplugged, then restarted and plugged
  in while it started. (#270)

## 1.2.0 -- 2026-12-17

Tooling and documentation only: neither watch face changes, and Lite stays at 1.0.1 and Premium at
1.1.0. This release carries Lite's 1.0.1 bundle and Premium's 1.1.0 bundle over, both now built by SDK
9.3.1 in our own tester image (#257). Their `.prg` files therefore differ from 1.1.2's; built from this
release's code in 1.1.2's image (SDK 9.2.0), they match 1.1.2's byte for byte (Premium's stamped with
1.1.2's commit). Premium's is rebuilt from this release's commit, and a watch with it would show that
commit in About; neither is uploaded, so a face installed from the store still shows 1.1.0's,
`9150087`.

### Internal

No user-visible effect on either watch face:

* CI builds, exports and tests every push to a `dev-*` release branch as well as to `main` and every
  pull request, so each change merged into a release's branch is built before `main` is
  fast-forwarded to it. (#258)
* The README opens with more badges after the build badge: each edition's version in the Connect IQ
  store, Lite's rating, each edition's downloads, the license and the latest GitHub release. Premium
  gets a rating badge once it has a review. The README no longer says Premium is not published, and
  links its store listing beside Lite's. (#260)
* `make export` fails when `monkeyc` fails, also when its last line of output has no newline, which
  used to hide the failure and report `Export complete`, and when no exit status reaches the filter
  at all. `make test` prints the suite's output as it is, backslashes included: a `\c` in it used to
  cut it short, the summary line with it, and fail a suite that passed. The stamp's message for a
  malformed `APP_COMMIT` shows it as given. (#255)
* CI and the release workflow build in our own tester image, `ghcr.io/wkusnierczyk/connectiq-tester`
  (`9.3.1-2026-12-16-4`: SDK 9.3.1 on Ubuntu 24.04, 180 device definitions, every product both
  manifests name), pinned by digest, instead of `ghcr.io/matco/connectiq-tester` v2.10.0 (SDK 9.2.0),
  so that no third party redistributes Garmin's device definitions for us. The image is private: its
  jobs pull it with the run's own token, and are skipped for a pull request from a fork. Both
  editions build, export and pass their tests in it, with no warnings, in the simulator; a build by
  SDK 9.3.1 is not yet verified on a watch. The SDK changes the compiled output, so a bundle carried
  over from 1.1.2 is rebuilt code under 9.3.1, no longer byte-identical to 1.1.2's. (#257)
* `make sideload` no longer gives up on a watch that is slow to offer MTP after it is plugged in or
  restarted. It waits for the watch by default, up to 300 s, looking every 5 s (`WAIT`, `EVERY`);
  retries the detection and the installation up to 6 times each when no watch answered or a read or
  transfer failed, 5 s before the second attempt and doubling (`TRIES`, `BACKOFF`); and puts a time
  limit on every libmtp call, so one hung probe no longer uses up the whole wait. A failed build, and
  a failure that would only happen again, are not retried. When a transfer fails, is stopped or
  crashes partway, or its copy's size cannot be read back, what it left is removed, so the watch
  ends with the complete `.prg` or none; when that removal cannot be confirmed (a delete or listing
  stopped, failed or crashed), the run says a partial copy may be left, which the next
  `make sideload` removes. A crash of any libmtp tool, a delete included, ends the run. The
  detection also works with GNU `mktemp`, on Linux, and says so when `CIQ_HOME` holds no device
  definitions. (#254, #265)
* The store images sit beside the store texts, in `store/<edition>/graphics/`: Lite's moved from
  `resources/graphics/`, the watch app's resource tree, where no build read them, and Premium's from
  `premium/graphics/`. `make graphics`, `make icons`, `make check-icons`, the Git LFS rules and the
  README's images follow them; the images themselves are unchanged. (#256)

## 1.1.2 -- 2026-10-11

Documentation only, the README and a `Makefile` comment: neither watch face changes, and Lite stays
at 1.0.1 and Premium at 1.1.0. This release carries Lite's 1.0.1 bundle and Premium's 1.1.0 bundle
over. Premium's is rebuilt from this release's commit, and a watch with it would show that commit
in About; it is not uploaded, so a face installed from the store still shows 1.1.0's, `9150087`.

### Internal

No user-visible effect on either watch face:

* The README says a carried-over Premium bundle's `.prg` files differ from the previous release's in
  the commit stamped into them and in the two signatures that close each, and how to check them:
  rebuild them from a clean checkout of the new tag, stamped with the previous release's commit,
  with the container image's SDK and device definitions, and compare. For a face installed from
  the store, About's Build is the commit of the release whose bundle was uploaded. (#248)
* The README and a `Makefile` comment say that a release's `.prg` files, not its whole bundle, can be
  made again from its tag byte for byte, given the same SDK, device definitions and key: each
  `debug.xml` in a bundle holds the temporary path of its export, and the archive the time of it.
  (#251)

## 1.1.1 -- 2026-10-10

Store texts and tooling only: neither watch face changes, and Lite stays at 1.0.1 and Premium at
1.1.0. This release carries Lite's 1.0.1 bundle and Premium's 1.1.0 bundle over. Premium's is rebuilt
from this release's commit, so its About entry shows that commit rather than 1.1.0's.

### Internal

No user-visible effect on either watch face:

* The Connect IQ store's texts, each edition's listing description and each version's *What's New*
  from 1.0.0 on, are kept in `store/`, one directory per edition, as plain text. Until now they were
  kept outside the repository. (#239)
* Premium's store description says the hollow style applies from the Small size up, and that the
  preset names are typed in the Connect IQ app, not on the watch. (#244)
* A release tag is refused unless each edition it gives a new version has its store *What's New* in
  `store/`, and every edition its store description. (#240)

## 1.1.0 -- 2026-10-10

Premium gets 1.1.0, for its new About entry. Lite does not change and stays at 1.0.1; this release
carries its 1.0.1 bundle over.

### Added

* **About, on the watch.** The last item of the Customize menu, About, opens a page with the
  version of Matrix Time Premium installed on the watch, the build, which is the commit it was made
  from, and the developer's address. The Connect IQ app shows the store's latest version, which
  is not necessarily the one on the watch. Premium. (#181)

### Internal

* Every Premium build writes the version in `manifest-premium.xml` and the commit it is built from
  into the build, for the About entry, so a Premium build depends on its commit alone and a release
  bundle can be made again from its tag. A tree that is not a git checkout no longer builds Premium.
  (#181)

## 1.0.3 -- 2026-10-09

Tooling only: neither watch face changes, and both editions stay at 1.0.1. This release carries both
editions' 1.0.1 bundles.

### Internal

No user-visible effect on either watch face:

* Lite's launcher icons, their fallback, the per-product mapping in `monkey.jungle` and the icon size
  table in the README come from the shared `garmin-graphics-generator icons` command, as Premium's
  already did, and regenerate byte for byte as before. Lite's own script, renamed from
  `tools/make-launcher-icons.py` to `tools/launcher_icon.py`, keeps only the renderer and the store
  cover. (#78, #230)
* `make icons` and `make check-icons` need `garmin-graphics-generator` 0.8.1 or newer, up from 0.7.0:
  0.8.0 writes and checks the README's icon size table and checks the fallback icon, and 0.8.1 names
  the renderer in the regenerate command it records in each jungle, so every machine writes that line
  the same way. CI pins 0.8.1. (#78, #230, #231, #232)
* The README says the version in each manifest is this repository's convention: for an app, neither
  the store nor the watch reads it, and the store's version is the one typed at upload. (#228, #229)

## 1.0.2 -- 2026-10-08

Tooling and store images only: neither watch face changes, and both editions stay at 1.0.1. This
release carries both editions' 1.0.1 bundles, under their new names.

### Internal

No user-visible effect on either watch face:

* `make export` names the store bundle by edition and version, `MatrixTime-1.0.1.iq` and
  `MatrixTimePremium-1.0.1.iq`, without the tag's `v`, and the release assets keep those names. A
  failed export no longer leaves an old bundle at the path that gets uploaded. (#216, #217)
* The `.prg` files inside a bundle keep their plain names, `MatrixTime.prg` or
  `MatrixTimePremium.prg`, as in every public bundle the store has taken, whatever the bundle's own
  name. (#221, #222)
* Every release carries a bundle for both editions, each at the version in its own manifest. The
  notes end with a list saying which bundles carry a new version and which carry theirs over. A
  release may give new versions to both editions, one, or neither; this one gives neither.
  (#223, #224)
* Lite gets a store cover, the same artwork as Premium's without the star, and both covers are
  500 x 500. (#219, #220)
* The README links a report to Garmin: the Connect IQ store takes the app version from a free text
  field, not from the bundle, and publishes it before the release notes are in. (#226, #227)

## 1.0.1 -- 2026-10-08

A fix for both editions: the screen now stays dark in sleep mode, as it does with Garmin's own
watch faces.

### Fixed

* **The screen stays dark in sleep mode.** During the watch's sleep schedule, once the sleep-mode
  timeout had passed, the face showed its always-on time all night, where Garmin's own watch faces
  leave the screen dark. The watch switches the display off at that point but still asks the face to
  draw, and the face drew its always-on screen. It now draws nothing while the display is off, so the
  face follows the sleep-mode display settings as the built-in faces do. Waking the watch brings it
  back, and outside the sleep schedule the always-on screen is unchanged. Both editions. (#212)

## 1.0.0 -- 2026-10-07

The first release of Matrix Time Premium, the paid edition: everything below marked Premium. It is a
separate app, for the same watches, and installs alongside Lite rather than over it. Lite, the free
edition, gets the fix under Fixed and is otherwise unchanged; it goes from 0.2.1 to 1.0.0 because
the two editions share their release numbers.

### Added

* **Premium: a choice of time size.** Premium's settings, in Connect IQ and on the watch, offer
  seven sizes for the time on the woken screen, from Extra extra small to Extra extra large. Extra
  extra small is Lite's size; Medium, two and a half times it, is the default, and Extra extra large,
  four times it, spans about 80% of the screen and still fits a round screen with the time at the
  left or right. The rain is unaffected. (#32, #155, #153, #166)
* **Premium: a choice of trail length.** The rain can fade to black over 25%, 50% or 75% of the
  screen. 50% is Lite's length and the default. A shorter trail also draws less each frame, so it
  saves battery; a longer one fades more smoothly. (#53)
* **Premium: a hollow time, and no box.** A time style setting draws the time as an outline instead
  of solid digits, so the rain falls through the digits. It applies to the Small time size and every
  size above it; Extra extra small and Extra small stay solid. Filled is the default. In either style
  the time is drawn without the black box Lite draws it on, so the rain falls right up to the digits
  rather than leaving out the whole time field. (#72, #174)
* **Premium: a bolder time.** Premium draws the time in SUSE Mono ExtraBold, the same typeface as
  Lite at a heavier weight, at every size, filled and hollow, woken and always-on. The digits read
  more strongly against the rain, and the outline of the hollow time has room to show it through. The
  always-on screen stays well inside the burn-in limits on every supported watch. (#144)
* **Premium: the settings on the watch.** The face's Customize menu lists all the settings with
  their current values, and selecting one steps to the next value, so a face sideloaded without the
  Connect IQ app can be set up too. (#148)
* **Premium: a choice of time and rain colours.** The time can be green, white, cyan, amber, orange
  or red, and the always-on time follows it. The rain can be green, cyan, blue, amber, orange,
  red or white, or change hue as it fades: white to green (a white-hot head cooling to green) or
  green to teal. Green, Lite's look, is the default for both. (#143, #171)
* **Premium: a choice of time alignment.** The time can sit at the left, centre or right of the woken
  screen. Centre, Lite's look, is the default. The margin follows the screen's curve and the time
  size, so no digit is cut off by a round screen's edge. Premium does not pad the hour with a blank
  as Lite does, so at a single-digit hour the time is `7:25`, not ` 7:25`. A left-aligned time
  therefore starts at its margin at every hour, and the time changes width by one character
  whenever the hour gains or loses a digit. At the left or right the time shares its margin with
  the date, whether or not the date is shown, so turning the date on never moves it. The always-on
  time stays centred, and is unpadded too. (#154, #196, #202)
* **Premium: a larger always-on time.** The always-on screen draws the time filled at the Extra
  large size, whatever the settings for the woken screen. It is bigger and bolder than Lite's, and
  moves further each minute than Lite's does, which keeps it well inside the burn-in limits on every
  supported watch. (#145, #153, #164)
* **Premium: a choice of always-on brightness.** The time on the always-on screen can be Bright,
  the full time colour, Dimmed, five sixths of it, or Dim, the two thirds Lite draws. Bright is the
  default, since the dimmer always-on time was hard to read. The burn-in figures hold at every level.
  (#161)
* **Premium: the date.** A date setting shows today's date under the time on the woken screen, as
  2026-09-29, at the Extra extra small time size and in the time colour. It follows the time
  alignment and lines up with the time at every hour and every time size, and the two stay clear of
  a round screen's edge. Off, Lite's look, is the default. It is drawn on a black box, since text
  that small does not read over the rain. The always-on screen shows the time alone. (#163, #174,
  #196, #202)
* **Premium: presets.** Five slots, each a saved look that can be loaded back in one step: time size,
  trail length, time style, time alignment, time colour and rain colour. Load and save are at the top
  of the watch's Customize menu and in the Connect IQ app, where the slots can also be renamed.
  Loading a preset leaves always-on brightness and the date as they are. Slots 1 to 3 come filled
  with three looks, Green, Red and Blue, which can be loaded straight away, renamed, or saved over.
  (#172, #183)
* **Premium: its own launcher icon.** Premium's icon is Lite's with a gold star in the corner, so the
  two editions can be told apart in a launcher list, at every size a supported watch asks for. The store
  listing gets a square cover image built from the same artwork. (#189)
* **Premium: its own store images.** The Premium store listing has a gallery of its own: the three
  built-in presets, a white-to-green rain under a hollow time, and the always-on screen, with a hero
  composed from the five. (#188)

### Fixed

* **The always-on time no longer disappears.** On some watches it went dark after a while and stayed
  dark, across later sleeps, until the face was restarted, for example by opening the activity list
  and backing out. The watch can start an always-on frame before telling the face it is asleep, and
  the face then drew its full rain in always-on, which the burn-in protector shuts the screen off for.
  The face now also asks the watch which mode the screen is in, and draws the always-on time whenever
  either says asleep. Both editions. (#191)

## 0.2.1 -- 2026-09-21

Everything since the first release. The always-on screen was rewritten, the digits left the rain,
the rain loop was rebuilt around the profiler, and the supported device list grew by half.

There is no properly published 0.2.0. Uploading to the store takes two steps -- the file and its
version, then the description and the release notes -- and the first step alone was enough to move
the listing to 0.2.0, with the release notes left reading "Initial release." from 0.1.0. The number
cannot be uploaded a second time, so this release goes out as 0.2.1, carrying the notes 0.2.0 never
received. The two are the same face.

### Added

* **An always-on screen that is actually readable.** Matrix Time now draws a different scene in
  low-power mode: the time alone, at twice the size it has on the woken screen, a little dimmer, and
  moved to a different corner of a small square every minute. Raising the wrist brings the rain back. Before
  this, the same full-screen rain was drawn awake or asleep, which Garmin's burn-in protector
  responds to by blanking the display -- it blanks when more than 10% of the pixels are lit, or when
  any pixel stays lit for longer than three minutes, and a full-screen rain fails both tests. The
  minute-by-minute shift is what keeps any one pixel from staying lit. (#12, #67, #69, #71)

* **Seventeen more watches**, taking the supported list from 34 products to 51. fēnix 9 (43mm,
  47mm / 51mm), fēnix 9 Pro (43mm, 47mm, 51mm), Venu X1, Descent G2, D2 Air X10, D2 Mach 1, D2 Mach 2,
  D2 Mach 2 Pro, Approach S50, Approach S70 (42mm, 47mm), Forerunner 70, Forerunner 170 and
  Forerunner 170 Music. Two of those brought screen sizes the face had never been drawn for --
  466x466 on the fēnix 9 Pro 51mm and 448x486 on the Venu X1 -- so both have fonts scaled for them
  rather than borrowed from a neighbour. (#100)

### Changed

* **The rain is letters only.** Matrix Code NFI draws letters as katakana-style glyphs but digits as
  recognisable digits, so with `0`-`9` in the set roughly 28% of the rain was numerals competing with
  the clock for attention. The time is now the only number on the screen. (#54, #79)

* **12-hour watches show 12-hour time.** The face read the hour as 0-23 and never consulted the
  device's own setting, so a watch set to 12-hour time displayed `13:45` where it should have shown
  `1:45`. No AM/PM marker is added: the time font has no letters in it. (#51)

* **The rain reaches the rim on round watches.** Cells were kept or dropped by asking whether the
  centre of the cell fell inside the glass, which discarded cells that would still have painted
  visible pixels and left a bare ring round the edge -- between 1.9% and 3.4% of the visible disc,
  depending on the watch. The test is now whether the cell overlaps the glass at all, and the ring is
  gone at every round resolution. (#83)

* **The grid is centred on the screen.** It used to be anchored at the top-left corner, which put
  half of the first column and half of the first row off the screen and left whatever did not divide
  evenly as a ragged margin on the opposite edge. One glyph now lands exactly at the centre and the
  overhang is equal on both sides. (#62)

* **Glyphs no longer touch.** The spacing of the grid was measured from the width of `0`, a character
  the rain font stopped containing when the digits were dropped; Connect IQ answers a request for a
  missing glyph with a fixed 13 pixels, so the spacing had quietly become a constant with nothing to
  do with the typeface, and the widest letters overhung their cell and inked into their neighbours.
  It is now measured from the widest glyph actually in the set. The rain is slightly sparser as a
  result, and the number of columns changed on most screens. (#85)

* **A launcher icon drawn at the size each watch asks for.** One 100x100 image was being scaled to
  whatever the watch wanted -- eight different sizes across the supported list, as small as 38x38 --
  with a compiler warning on every build. Each size is now rendered at its own resolution. (#42, #77)

* **The store listing's compatibility claim is honest.** The manifest declared a minimum Connect IQ
  version of 1.2.0 while the lowest version any supported watch actually runs is 5.0.0. (#13, #70)

### Performance

None of this changes what is on the screen. It changes what the watch spends its battery on, and it
came out of profiling rather than guesswork; the figures are per frame on an epix Pro (Gen 2) 47mm.

* Clearing the screen through `Dc.clear()` rather than painting a full-screen rectangle: 12.6 ms down
  to 9.5 ms, and the whole frame from 57.9 ms to 53.1 ms. (#61)
* Not drawing the tail of each trail after the colour ramp has faded it to black -- it was painting
  black on black: 53% fewer glyph draws per frame. (#52)
* Not drawing the corners of the grid that fall off a round screen, which is 31 of the watches
  supported at the time: about 28% of each frame. (#55)
* Setting the drawing colour once per shade rather than once per glyph: 8 calls a frame where there
  were 160. (#82)
* Taking the arithmetic out of the inner loop -- one modulo per column instead of one per cell,
  precomputed coordinates, and every field read once: about 340 modulo operations and 320
  multiplications a frame. (#60, #75)
* Holding the rain glyphs as strings from the start, so the rain stopped creating some 160
  short-lived strings a frame for the garbage collector to clean up afterwards. Drawing the clock
  still builds a string of its own each frame, so a frame is not allocation-free; the rain is simply
  no longer the bulk of it. (#57, #81)

### Fixed

* The trail's colour ramp clamped the finished colour rather than the factor that produced it, which
  happened to give the right answer for every colour but rested on 32-bit sign propagation to do it.
  The ramp itself is unchanged. (#76)
* The face now ships a property table with one declared property in it. Nothing in this edition reads
  a property, but a build with no table at all takes the app down on the first read with an error no
  error handler can catch, and the settings work in the Pro edition would have walked straight into
  it. The property is a placeholder with no settings screen, so nothing appears in Connect IQ or on
  the watch. (#91, #93, #95)

### Internal

No user-visible effect: a unit-test suite (#92), a font and launcher-icon consistency check run on
every change (#47, #54), a `make sideload` target that installs to a connected watch (#96, #101), a
`make export` target that builds the store bundle (#112), GitHub Actions building one product per
device family on every push (#41, #102), the SDK path resolved from the SDK manager instead of pinned
(#49), and a round of code cleanups (#86, #89, #90, #98).

## 0.1.0 -- 2026-01-13

First release: the digital rain, the time drawn over it, 34 AMOLED watches, no settings.
