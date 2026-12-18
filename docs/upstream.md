# Upstream bug reports

Four problems met while building, running and publishing this face turned out to lie, at least in
part, in the tools and the platform under it, and were reported where they belong. All four are worth
knowing about if you are working on a Connect IQ project of your own, because in each case the symptom
points somewhere other than the cause.

## Table of Contents

- [Connect IQ: `Properties.getValue` takes the app down when no property is declared](#connect-iq-propertiesgetvalue-takes-the-app-down-when-no-property-is-declared)
- [Connect IQ: `onUpdate` runs in always-on before `onEnterSleep`](#connect-iq-onupdate-runs-in-always-on-before-onentersleep)
- [libmtp: one Garmin USB id listed twice, under a misspelled name](#libmtp-one-garmin-usb-id-listed-twice-under-a-misspelled-name)
- [Connect IQ store: the app version is free text, unchecked against the bundle](#connect-iq-store-the-app-version-is-free-text-unchecked-against-the-bundle)

<sub>**Navigation:** ↑↑ table of contents · ↑ parent section · ← previous at this level · ↓ subsection · next at this level →</sub>

<a id="connect-iq-propertiesgetvalue-takes-the-app-down-when-no-property-is-declared"></a>
## Connect IQ: `Properties.getValue` takes the app down when no property is declared
<sub>[↑↑ TOC](#table-of-contents) · [Connect IQ: `onUpdate` runs in always-on before `onEnterSleep` →](#connect-iq-onupdate-runs-in-always-on-before-onentersleep)</sub>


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
## Connect IQ: `onUpdate` runs in always-on before `onEnterSleep`
<sub>[↑↑ TOC](#table-of-contents) · [← Connect IQ: `Properties.getValue` takes the app down when no property is declared](#connect-iq-propertiesgetvalue-takes-the-app-down-when-no-property-is-declared) · [libmtp: one Garmin USB id listed twice, under a misspelled name →](#libmtp-one-garmin-usb-id-listed-twice-under-a-misspelled-name)</sub>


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
## libmtp: one Garmin USB id listed twice, under a misspelled name
<sub>[↑↑ TOC](#table-of-contents) · [← Connect IQ: `onUpdate` runs in always-on before `onEnterSleep`](#connect-iq-onupdate-runs-in-always-on-before-onentersleep) · [Connect IQ store: the app version is free text, unchecked against the bundle →](#connect-iq-store-the-app-version-is-free-text-unchecked-against-the-bundle)</sub>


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
## Connect IQ store: the app version is free text, unchecked against the bundle
<sub>[↑↑ TOC](#table-of-contents) · [← libmtp: one Garmin USB id listed twice, under a misspelled name](#libmtp-one-garmin-usb-id-listed-twice-under-a-misspelled-name)</sub>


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
has no call that returns an app's own version either, so Premium's [About](settings.md#about) entry, which shows
the installed version, has `make` write the manifest's version into every Premium build as a string
resource (#181). So the version in this repository's manifests is a convention of its
own, described under [Releases](development.md#releases), and the store's version is only ever the one typed at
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
the upload publishes exist before anything is uploaded; see [Releases](development.md#releases).

Tested on this face's store beta, 2026-10-08.
