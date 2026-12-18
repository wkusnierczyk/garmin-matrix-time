# ================= CONFIGURATION =================
# Path to the Connect IQ SDK 'bin' folder.
# Resolved from the SDK manager's own pointer, so it follows whatever SDK is
# currently selected and needs no edit when the SDK is updated.
#   ~/Library/Application Support/Garmin/ConnectIQ/current-sdk.cfg
# macOS only. On another platform, pass CIQ_HOME or SDK_BIN explicitly.
# Override for CI or a pinned build:  make build SDK_BIN=/path/to/sdk/bin
## The SDK manager's directory: SDK_BIN's default, and the devices sideload knows
CIQ_HOME ?= $(HOME)/Library/Application Support/Garmin/ConnectIQ
# Trailing slashes are stripped in the shell: the file's format is not guaranteed,
# and make's own text functions split on whitespace, which the macOS path contains.
## The Connect IQ SDK's bin directory, for every target that runs the SDK locally
SDK_BIN  ?= $(shell sed -e 's:/*$$::' "$(CIQ_HOME)/current-sdk.cfg" 2>/dev/null)/bin

# Path to your developer key (generated via SDK manager or openssl)
## The developer key every local build signs with
DEV_KEY ?= ../garmin-keys/developer_key

# The device to simulate (must match one in manifest.xml)
## The product to build for, one of manifest.xml's
DEVICE ?= epix2pro47mm

# Which edition to build: lite, the free one, or premium, the paid one (#135). One
# source tree builds both. The edition picks the jungle list, the manifest -- and so
# the application id -- and the output names, so the two never overwrite each other.
#
# The edition jungle comes LAST in the list, always. It appends its exclusion to
# base.excludeAnnotations; a jungle layered after it that replaced the list, as
# graphics.jungle does, would silently drop it. See monkey.jungle.
## lite, the free edition, or premium, the paid one
EDITION ?= lite
ifeq ($(EDITION),lite)
  MANIFEST := manifest.xml
  APP := MatrixTime
  BETA_ID :=
else ifeq ($(EDITION),premium)
  MANIFEST := manifest-premium.xml
  APP := MatrixTimePremium
  BETA_ID := bc099595-de3c-4c6a-8ce1-3d162673fade
else
  $(error EDITION must be lite or premium, not "$(EDITION)")
endif
JUNGLES := monkey.jungle;$(EDITION).jungle

# Output filename
OUTPUT := $(APP).prg

# RELEASE=1 builds the .prg the way "make export" builds the bundle: -r, no debug
# information. Only a release build can be compared byte for byte -- a debug build
# embeds the absolute build path and line numbers -- which is what "make check-lite"
# does with it (#35, finding 4). Empty, the default, keeps the debug symbols the
# simulator and the profiler use.
## Non-empty builds the .prg without debug information, as export does
RELEASE ?=

# The store bundle "make export" produces: one signed package covering every
# product in the edition's manifest, not one device's binary. Written under export/,
# which "make clean" already removes -- it is an upload artefact, not a build tree.
EXPORT_DIR := export

# Which store app "make export" packages for (#201). public is the edition's own listing,
# under the application id in its manifest, and is what release.yml exports. beta is the
# edition's store beta: a separate Connect IQ app with an id of its own, BETA_ID above,
# which tools/export-beta.sh puts into a copy of the tree, so the tracked manifest keeps
# the public id. The beta bundle has its own name, so that the two cannot be mistaken for
# each other in export/ -- uploading a public bundle publishes it at once (#121). Lite has
# no beta app, so a Lite beta is refused until its id is added. Only export reads this.
#
# It is taken from the command line only. VERSION is a common name for an environment
# variable, and one exported in the shell, 1.0.0 say, would otherwise fail every target
# here, or, set to beta, quietly turn a plain "make export" into a beta export. Its origin is
# "environment", or "environment override" under make -e, where only override beats it.
## public, the store listing, or beta, the edition's store beta; export only
VERSION ?= public
ifneq ($(findstring environment,$(origin VERSION)),)
  override VERSION := public
endif

# The bundle's name carries the edition's version, read from its manifest (#216):
# export/MatrixTimePremium-1.0.1.iq, or export/MatrixTimePremium-1.0.1-beta.iq. Without
# it, bundles of two versions share a name, and only the timestamp tells them apart. No
# "v": that is the tag's spelling, and an export reads the manifest, often on a commit
# no tag names. release.yml attaches this file under this name, after checking it
# against the version tools/release-notes.py read from the same manifest (#223).
# Recursive, so the manifest is read only when export asks for the name.
#
# Only MAJOR.MINOR.PATCH is taken, the format tools/release-notes.py requires. The name goes
# unquoted into rm and mv, so a version such as "1.0.1 beta" would otherwise split
# into two arguments, and rm -f would delete a beta.iq from the repo root. The manifest is
# flattened to one line first, so an <iq:application> start tag rewrapped across lines
# reads as it does to tools/release-notes.py, whose pattern spans lines: the release gate
# and the export cannot disagree on it. Then every such start tag is taken, and a version
# is given only when there is exactly one and it carries MAJOR.MINOR.PATCH. Two would
# otherwise give "1.0.1 1.0.2", a name that splits too. Anything else reads as no version,
# which export refuses before any command sees the name.
#
# override, so that nothing on the command line or in the environment (make -e) can replace it:
# the manifest is the one record of the version, and recipes splice this value into the shell,
# which is safe only because the sed above lets nothing but digits and dots through (#181).
override APP_VERSION = $(shell tr '\n\r\t' '   ' < "$(MANIFEST)" \
  | grep -oE '<iq:application[[:space:]][^>]*>' \
  | awk '{ tag = $$0 } END { if (NR == 1) print tag }' \
  | sed -nE 's/.*[[:space:]]version="((0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*))".*/\1/p')
# VERSION is checked in export itself, the one target that reads it, so that no other
# target fails on it.
ifeq ($(VERSION),beta)
  EXPORT = $(EXPORT_DIR)/$(APP)-$(APP_VERSION)-beta.iq
else
  EXPORT = $(EXPORT_DIR)/$(APP)-$(APP_VERSION).iq
endif

# Premium's About entry shows the version installed on the watch and the commit it was built
# from (#181), and an app cannot read either for itself: SDK 9.2.0 has no call that returns an
# app's own version, and the manifest's version attribute never reaches the .prg. So every
# Premium build first writes both into a string resource, STAMP, which premium.jungle puts
# after premium/resources-base, so that its AppVersion and AppCommit replace the fallbacks
# committed there. The version is APP_VERSION, the manifest's, read as export reads it, so the
# manifest stays the one record of it; a manifest with none fails the build. STAMP is
# gitignored, and Lite's build never reads it, so make check-lite holds.
#
# The commit rather than the day of the build, so that a build is a function of its commit, given
# the same SDK, device definitions and key: two Premium release builds of one tree give identical
# .prg files, and a release's .prg files can be made again from its tag byte for byte. Not its
# whole bundle: each debug.xml in an .iq holds the temporary path monkeyc exported through, new on
# every export, and the archive records each file's time of export (#251; see "Releases" in
# docs/development.md). It is the first seven hex digits of HEAD, cut rather than taken from
# git's --short, whose length grows with the repository, so that one commit always reads the
# same; with -dirty after it when the tree differs from that commit -- a tracked file changed,
# or a new one git does not ignore -- so that a build of uncommitted work cannot pass for the
# commit. safe.directory because CI's container jobs run as another user than the one owning
# the checkout. Without git, or outside a repository, it is empty, and a Premium build fails.
#
# APP_COMMIT can be given on the command line, which tools/export-beta.sh needs: it builds in
# a copy of the tree with no .git, and passes the outer run's. So recipes read it from their
# environment, as "$$APP_COMMIT", rather than spliced into the shell source, and check its
# shape with case, which matches the whole value, so a quote or a second line is refused
# rather than run. APP_VERSION can be spliced in: it is override, and only ever digits and
# dots, or empty.
#
# The stamp is written to a temporary file and renamed into place, so that two recipes run in
# parallel, make -j build export say, never let monkeyc read a half-written one.
STAMP_DIR := premium/resources-stamp
STAMP := $(STAMP_DIR)/strings/stamp.xml
ifeq ($(EDITION),premium)
GIT := git -c safe.directory="$(CURDIR)"
APP_COMMIT := $(shell commit=$$($(GIT) rev-parse HEAD 2>/dev/null | cut -c1-7); \
  test -z "$$commit" || { test -z "$$($(GIT) status --porcelain 2>/dev/null)" && echo "$$commit" || \
  echo "$$commit-dirty"; })
export APP_COMMIT
# Seven lower-case hex digits, spelt out: a range such as [a-f] matches capitals too in some
# locales, macOS's among them.
HEXDIGIT := [0123456789abcdef]
HEX := $(HEXDIGIT)$(HEXDIGIT)$(HEXDIGIT)$(HEXDIGIT)$(HEXDIGIT)$(HEXDIGIT)$(HEXDIGIT)
define stamp
@test -n "$(APP_VERSION)" || { echo "No MAJOR.MINOR.PATCH application version found in $(MANIFEST)."; exit 1; }
@test -n "$$APP_COMMIT" || { echo "No git commit to stamp into Premium's About entry: build from a git checkout."; exit 1; }
@case "$$APP_COMMIT" in $(HEX) | $(HEX)-dirty) ;; *) \
  printf 'APP_COMMIT must be seven hex digits, with -dirty or not, not "%s".\n' "$$APP_COMMIT"; \
  exit 1 ;; esac
@mkdir -p $(dir $(STAMP)) && printf '%s\n' \
  '<!-- Written by make on every Premium build (#181); see STAMP in the Makefile. -->' \
  '<resources>' \
  '    <string id="AppVersion">$(APP_VERSION)</string>' \
  "    <string id=\"AppCommit\">$$APP_COMMIT</string>" \
  '</resources>' > $(STAMP).$$$$ && mv -f $(STAMP).$$$$ $(STAMP)
endef
endif

# monkeyc names the .prg files inside a bundle after the bundle itself, and the bundle's
# manifest lists each product by that name: -o export/MatrixTime-1.0.1.iq packs
# 006-B4258-00/MatrixTime-1.0.1.prg (#221). So the bundle is built as <app>.iq here and
# moved to its versioned name after, which keeps the inner names <app>.prg, as in every
# public bundle the store has taken. One directory per edition, so two exports cannot clear
# each other's staged bundle.
EXPORT_STAGE = $(EXPORT_DIR)/.stage/$(APP)

# The products "make check-lite" compares Lite on. One is enough to catch a Premium
# file on Lite's path; CI passes one product per device family.
## The products check-lite compares Lite on
DEVICES ?= $(DEVICE)

# "make sideload" does not give up on a watch that is slow to show up (#254). A watch
# just plugged in or restarted can take tens of seconds to offer MTP: it is first
# absent from the USB bus, then present as Garmin 091e:0003 rather than its MTP id,
# and the first MTP access once it answers can still fail.
#
# WAIT is how long it looks for a watch before giving up, 300 s by default and at
# most 3600, and it can run up to 5 s over (tools/sideload.sh, cmd_wait); WAIT=0
# (or empty, or no) skips the wait and goes straight to the detection, which still
# retries (TRIES=1 as well looks once). WAIT=1 is "yes" rather than one second, the
# script's own 300 s; tools/sideload.sh carries the spelling. EVERY is the gap between
# one look and the next, at most 600 s: a look is a single mtp-detect, which answers
# in well under a second, and 5 s finds the watch soon after it appears. TRIES is how many times
# detection, and then installation, are attempted while they fail in a way another
# attempt may not (no watch answered, or a read or transfer that failed), at most 20;
# BACKOFF is the gap before the second attempt, at most 600 s, doubled after each
# failure: 5, 10, 20, 40 and 80 s by default. A build that fails is not retried.
## How long sideload waits for a watch: 1 for 300 s, 0 for no wait, or a number of seconds
WAIT ?= 300
## Seconds between sideload's looks for a watch
EVERY ?= 5
## Attempts at detecting the watch, and then at installing
TRIES ?= 6
## Seconds sideload waits before its second attempt, doubled after each failure
BACKOFF ?= 5

# TCP port the Connect IQ simulator listens on. Probing the port reports that the
# simulator is accepting connections, which is what monkeydo needs -- the app being
# launched is not enough, since "open -a" returns long before the port is up.
## The port the simulator listens on
SIM_PORT ?= 1234

# Container platform for "make graphics". The Connect IQ tester image the capture
# runs in is built for amd64 only, so an arm64 machine has to ask for it explicitly
# and accept emulation: PLATFORM=linux/amd64. Empty on an amd64 machine, where
# Docker picks the right one by itself.
## The container platform; linux/amd64 on an arm64 machine
PLATFORM ?=

# The zone "make graphics" captures in, and so the time the captured face shows.
# Named TZ_NAME rather than TZ because TZ is a real environment variable: make
# exports what it inherits, so a target testing $(TZ) would follow the developer's
# own clock setting rather than an explicit choice, and behave differently on two
# machines for no visible reason.
## The time zone of the time the captured face shows
TZ_NAME ?=
# =================================================

# Commands
MONKEYC := "$(SDK_BIN)/monkeyc"
MONKEYDO := "$(SDK_BIN)/monkeydo"
CONNECTIQ := "$(SDK_BIN)/connectiq"

# The sub-make sideload runs, held at one remove on purpose. make executes a
# recipe line that literally contains "$$(MAKE)" even under -n, so spelling it
# directly there would make "make -n sideload" detect the watch and transfer to
# it -- a dry run with a side effect on hardware. Behind a variable the line is
# only printed, and the flags a sub-make needs still reach it through MAKEFLAGS,
# which is exported either way.
SUBMAKE := $(MAKE)

# Fail with a readable message rather than "No such file or directory".
# Checked inside the recipes rather than at parse time, so targets that need no
# SDK -- clean, help, and every check but check-lite -- still work on a machine without one.
# The test goes through the shell with the path quoted: make's own text functions
# split on whitespace, and the macOS path contains "Application Support".
define require_sdk
@test -x "$(SDK_BIN)/monkeyc" || { \
  echo "Connect IQ SDK not found at \"$(SDK_BIN)\"."; \
  echo "Open the SDK manager and select an SDK, or override:"; \
  echo "  make $@ SDK_BIN=/path/to/sdk/bin"; \
  exit 1; }
endef

# Flags
# -w: warn, -y: private key, -d: device, -f: jungle file, -o: output
BUILD_FLAGS := $(if $(RELEASE),-r,) -w -y "$(DEV_KEY)" -d $(DEVICE) -f "$(JUNGLES)"
TEST_FLAGS := -w -y "$(DEV_KEY)" -d $(DEVICE) -f "$(JUNGLES)" --unit-test
# -e: package the app, -r: strip debug information. No -d: the package covers every
# product the edition's manifest names, which is the whole point of it. -r is the difference
# between this and build: the .prg keeps its debug symbols so the simulator and the
# profiler can say something useful, and the shipped bundle has no use for them.
EXPORT_FLAGS := -e -r -w -y "$(DEV_KEY)" -f "$(JUNGLES)"

.PHONY: all build sim run test sideload export check-fonts check-manifests check-lite \
        icons check-icons graphics hero preview clean help check-help

## The default: build [DEVICE EDITION RELEASE]
all: build

## Build the .prg for DEVICE and EDITION [DEVICE EDITION RELEASE]
build:
	$(require_sdk)
	$(stamp)
	@echo "Building $(EDITION) for $(DEVICE)..."
	@$(MONKEYC) $(BUILD_FLAGS) -o $(OUTPUT)
	@echo "Build complete: $(OUTPUT)"

# monkeydo only pushes a .prg into a simulator that is already running, so both
# run and test depend on this target. It starts the simulator when the port is
# closed and waits, bounded, for it to accept connections. The launcher is checked
# separately from require_sdk, which only covers monkeyc: a partial SDK without
# connectiq would otherwise fail silently in the background and be reported, sixty
# seconds later, as a port that never opened.
## Start the simulator unless it is running [SIM_PORT]
sim:
	$(require_sdk)
	@if nc -z 127.0.0.1 $(SIM_PORT) 2>/dev/null; then \
	  echo "Simulator already running."; \
	else \
	  test -x $(CONNECTIQ) || { \
	    echo "Simulator launcher not found at $(CONNECTIQ)."; \
	    echo "Open the SDK manager and select an SDK, or override:"; \
	    echo "  make $@ SDK_BIN=/path/to/sdk/bin"; \
	    exit 1; }; \
	  echo "Starting simulator..."; \
	  $(CONNECTIQ) & \
	  n=0; \
	  until nc -z 127.0.0.1 $(SIM_PORT) 2>/dev/null; do \
	    n=$$((n+1)); \
	    test $$n -lt 60 || { \
	      echo "Simulator did not open port $(SIM_PORT) within $$n seconds."; \
	      echo "Start it by hand and retry:  $(CONNECTIQ)"; \
	      echo "If it came up on another port, re-run with SIM_PORT=<port>."; \
	      exit 1; }; \
	    sleep 1; \
	  done; \
	  echo "Simulator ready."; \
	fi

# monkeydo does not return once the .prg is pushed. MonkeyDoDeux spawns the SDK's
# own "shell", which stays attached for the life of the app session and relays the
# app's console output to this terminal, so the command sits in the foreground
# while the watch face runs. Every other target here ends on a terminal state --
# "Build complete", "Simulator ready." -- so a run that stops on "Loading" reads as
# a hang even though the app started (#73). Announce the whole sequence up front
# rather than after the fact: there is no point at which the push can be observed
# to have finished. #66 was the same mistake one step earlier in this target.
## Build, start the simulator, load the face [DEVICE EDITION RELEASE SIM_PORT]
run: build sim
	@echo "Loading $(OUTPUT) into simulator..."
	@echo "monkeydo then stays attached to relay the app's console output, so this"
	@echo "command does not return -- press Ctrl-C when you are done with the run."
	@$(MONKEYDO) $(OUTPUT) $(DEVICE)

# monkeydo's output is printed rather than piped straight into grep: piping hid
# every real failure behind a bare "Error 1" from grep matching nothing.
#
# Its exit status is not consulted, because it carries nothing: monkeydo exits 1 on a
# suite that passes every test and 1 on a suite that fails one, measured both ways on
# SDK 9.2.0. What the status used to gate was therefore an unconditional failure once
# there were tests to run at all. The summary line is the only signal there is, and it
# is unambiguous -- "PASSED (passed=N, failed=0, errors=0)" or "FAILED (...)" in the
# first column -- so the grep is anchored there rather than matching the word anywhere
# in the log, where a test name could supply it (#23). The output is printed with printf
# rather than echo, whose sh variant reads backslash escapes, both in macOS's /bin/sh and
# in dash, the /bin/sh of CI's tester image: echo "a\cb" prints "a" and drops the rest,
# the summary line with it (#255).
## Run the unit tests in the simulator [DEVICE EDITION SIM_PORT]
test: sim
	$(require_sdk)
	$(stamp)
	@echo "Running Unit Tests..."
	@$(MONKEYC) $(TEST_FLAGS) -o test_build.prg
	@echo "Loading tests into simulator..."
	@output=$$($(MONKEYDO) test_build.prg $(DEVICE) -t 2>&1); \
	  printf '%s\n' "$$output"; \
	  printf '%s\n' "$$output" | grep -qE '^PASSED \(' || { \
	    echo "Unit tests did not report PASSED."; exit 1; }

# Sideloading goes over MTP rather than mass storage. macOS does not mount MTP
# devices as volumes -- which is what OpenMTP exists to work around -- and the
# epix Pro (Gen 2) presents nothing macOS will mount: with the watch attached,
# /Volumes stays empty and the watch answers as MTP. The transfer therefore needs
# libmtp ("brew install libmtp"); tools/sideload.sh says so if it is missing, and
# carries the rest of the detail, the awkward parts of libmtp's CLI included.
#
# The device is read off the watch rather than assumed, because a .prg built for
# another product installs without complaint and only fails once the watch tries
# to run it. DEVICE is therefore resolved from the watch by default. An explicit
# DEVICE -- on the command line or in the environment, which "origin" separates
# from this file's own default -- is honoured but checked against the watch, so a
# mismatch is reported rather than silently overridden either way. A watch this
# face does not support is caught here too, against the manifest, rather than
# left to surface as a compiler error about an unknown product.
#
# An explicit DEVICE is also the way out when detection cannot answer -- a watch
# whose device definition is not downloaded, say. That is why the script separates
# "no watch answered" (exit 2) from "something went wrong" (exit 1): the first is
# fatal whatever DEVICE says, since there is nothing to install to, while the
# second is exactly what naming the device is for. Without that split the advice
# those errors print, to re-run with DEVICE set, could not be followed: detection
# runs first and would fail again the same way.
#
# The wait is a separate call ahead of all that, and unconditional: with WAIT=0
# the script returns without looking at anything or printing anything, and the
# detection, with its retries, comes straight after. Keeping the
# whole spelling of WAIT -- what counts as "yes", what the default budget is -- in
# one place there beats splitting it between a make conditional and a shell case.
#
# Detection and installation each go through "tools/sideload.sh retry", which runs
# them again, with the backoff, while they fail in a way another attempt may not:
# no watch answered (exit 2), or the watch answered and then a read or a transfer
# failed (exit 3). Exit 1 is not retried: it would fail the same way again. After
# the retries, 2 is fatal and 3 counts as 1, so an explicit DEVICE stands in for a
# watch that answers but cannot be identified, as before. Any other status -- 4, a
# TRIES or BACKOFF that is not a number or is out of range -- is fatal, and the two
# are checked before the wait, so a mistyped one is refused at once. The build sits between the two
# and is not retried: a compiler error does not go away on a second try.
#
# build is reached through a sub-make (SUBMAKE, see above) rather than named as a
# prerequisite: the
# device has to be known before the binary is compiled, and a prerequisite would
# have built for the default DEVICE before the watch was ever consulted. The
# binary is still always current, which is what that ordering is for.
## Build for the plugged-in watch and install it [DEVICE EDITION RELEASE WAIT EVERY TRIES BACKOFF CIQ_HOME]
sideload:
	$(require_sdk)
	@tools/sideload.sh retry "$(TRIES)" "$(BACKOFF)" && tools/sideload.sh wait "$(WAIT)" "$(EVERY)" || exit 1
	@watch=$$(CIQ_HOME="$(CIQ_HOME)" tools/sideload.sh retry "$(TRIES)" "$(BACKOFF)" detect) && rc=0 || rc=$$?; \
	if [ $$rc -eq 1 ] || [ $$rc -eq 3 ]; then \
	  test "$(origin DEVICE)" != "file" || exit 1; \
	  watch=$(DEVICE); \
	  echo "Building for DEVICE=$$watch as asked; the watch could not confirm it."; \
	elif [ $$rc -ne 0 ]; then \
	  exit 1; \
	else \
	  if [ "$(origin DEVICE)" != "file" ] && [ "$$watch" != "$(DEVICE)" ]; then \
	    echo "DEVICE=$(DEVICE) was asked for, but the watch is a $$watch."; \
	    echo "A .prg built for another product fails on the watch rather than at"; \
	    echo "install time, so this is refused. Drop DEVICE to build for the watch."; \
	    exit 1; \
	  fi; \
	  echo "Watch detected: $$watch"; \
	fi; \
	grep -q '<iq:product id="'"$$watch"'"/>' $(MANIFEST) || { \
	  echo "The watch is a $$watch, which this face does not support:"; \
	  echo "$(MANIFEST) lists no <iq:product> for it, so there is nothing to build."; \
	  echo "Matrix Time is AMOLED-only; see docs/devices.md."; \
	  exit 1; }; \
	$(SUBMAKE) --no-print-directory build DEVICE=$$watch && \
	tools/sideload.sh retry "$(TRIES)" "$(BACKOFF)" install $(OUTPUT)

# The store bundle. "export" is also a GNU make directive, but only when what
# follows on the line is a variable name or an assignment; with a colon it is an
# ordinary rule, and has been since 3.81, the make macOS ships. Do not rename it
# on that suspicion.
#
# This is the one build whose output is uploaded, and the only one that compiles
# every product rather than one, so it is also where a device that breaks the
# packaging step shows up. monkeyc counts part numbers rather than products as it
# goes, so it reports more devices than manifest.xml lists: several products ship
# under more than one part, venu2 under four.
# monkeyc prints one progress line per device, "<n> OUT OF <total> DEVICES BUILT",
# with the counter left-aligned, so the whole line jogs right as n gains a digit.
# Pad n to the width of the total and the column stands still. Three things the
# filter must not break, hence its shape:
#
#   - monkeyc's exit status. A pipeline reports its LAST command's status, so a
#     plain "monkeyc | awk" would report awk's and make every failed export look
#     successful. "set -o pipefail" is not portable to every shell make might run
#     a recipe under, so the status crosses the pipe as a sentinel that awk
#     strips and exits with. It is matched where it ends a line, followed by
#     digits only, not only at the start: when monkeyc's last line of output has
#     no newline, the sentinel joins it, and awk strips it, takes the status after
#     it, and handles what comes before it as any other line, a progress line
#     padded. Only a sentinel on the last line counts, since every line clears
#     the status, so the sentinel's text earlier in monkeyc's own output cannot
#     stand in for the real one, which comes last. No sentinel at all, as when the
#     shell running monkeyc is killed before it prints one, fails the export
#     rather than reading as status 0 (#255);
#   - stderr, which stays out of the pipe entirely. Only stdout carries the
#     progress lines, so a compiler error reaches the terminal unfiltered and
#     unbuffered, exactly as before;
#   - live output. The counter is the only sign the build is moving, so awk
#     flushes per line rather than holding 65 of them until the end.
#
# Any line the pattern does not match passes through untouched: BUILD SUCCESSFUL,
# warnings, errors, and whatever monkeyc adds next.
#
# awk takes EXPORT_STATUS as part of a regular expression, so it must contain no
# regular-expression metacharacters: letters, digits, "_" and ":" only.
EXPORT_STATUS := __monkeyc_status__:

## Build the signed .iq store bundle [EDITION VERSION]
export:
	@test -n "$(APP_VERSION)" || { echo "No MAJOR.MINOR.PATCH application version found in $(MANIFEST)."; exit 1; }
ifeq ($(VERSION),beta)
	@rm -f $(EXPORT)
	$(require_sdk)
	@test -n "$(BETA_ID)" || { echo "$(APP) has no store beta: set its BETA_ID in the Makefile first."; exit 1; }
	@SDK_BIN="$(SDK_BIN)" DEV_KEY="$(DEV_KEY)" EDITION="$(EDITION)" MANIFEST="$(MANIFEST)" APP="$(APP)" \
	  BETA_ID="$(BETA_ID)" tools/export-beta.sh $(EXPORT)
else
	@test "$(VERSION)" = public || { echo 'VERSION must be public or beta, not "$(VERSION)".'; exit 1; }
	@rm -f $(EXPORT)
	$(require_sdk)
	@id=$$(sed -nE 's/.*<iq:application[^>]* id="([^"]*)".*/\1/p' $(MANIFEST) | tr -d '-' | tr '[:upper:]' '[:lower:]'); \
	  beta=$$(printf '%s' "$(BETA_ID)" | tr -d '-' | tr '[:upper:]' '[:lower:]'); \
	  test -z "$$beta" -o "$$id" != "$$beta" || { \
	  echo "$(MANIFEST) carries the beta id $(BETA_ID): a public export of it would be the beta's."; \
	  echo "Put the public id back, and use VERSION=beta for a beta."; exit 1; }
	$(stamp)
	@echo "Exporting $(EXPORT) for every product in $(MANIFEST)..."
	@rm -rf "$(EXPORT_STAGE)" && mkdir -p "$(EXPORT_STAGE)"
	@{ $(MONKEYC) $(EXPORT_FLAGS) -o "$(EXPORT_STAGE)/$(APP).iq"; echo "$(EXPORT_STATUS)$$?"; } | awk -v s='$(EXPORT_STATUS)' '\
	  { status = "" } \
	  match($$0, s "[0-9]+$$") { status = substr($$0, RSTART + length(s)); if (RSTART == 1) next; \
	    $$0 = substr($$0, 1, RSTART - 1) } \
	  $$0 ~ /^[0-9]+ OUT OF [0-9]+ DEVICES BUILT$$/ { \
	    printf "%*d OUT OF %s DEVICES BUILT\n", length($$4), $$1, $$4; fflush(); next } \
	  { print; fflush() } \
	  END { if (status == "") { print "monkeyc reported no exit status." > "/dev/stderr"; exit 1 } \
	    exit status }'
	@mkdir -p $(dir $(EXPORT)) && mv "$(EXPORT_STAGE)/$(APP).iq" $(EXPORT)
	@echo "Export complete: $(EXPORT)"
endif

## Check the fonts and their size tables
check-fonts:
	@echo "Checking font configuration consistency..."
	@python3 tools/check-font-config.py

# manifest-premium.xml duplicates manifest.xml's product list, and everything else
# in it but the application id, name and version. Checked rather than generated:
# the duplicate is small, a generator would be one more step to forget before a
# commit, and a check in CI cannot be forgotten (#135). Pure Python, no SDK.
## Check that the two edition manifests agree
check-manifests:
	@echo "Checking the edition manifests against each other..."
	@python3 tools/check-manifests.py

# The Lite invariant (#135): a change that touches only Premium files -- premium/,
# premium.jungle, manifest-premium.xml -- must leave the Lite release build byte for
# byte what it was. The script builds Lite twice per product, here and in a copy of
# the tree with the Premium files deleted, and compares the release PRGs. Release,
# not debug, because a debug build embeds the build path (#35, finding 4).
## Check that Premium leaves the Lite build alone [DEVICES]
check-lite:
	$(require_sdk)
	@SDK_BIN="$(SDK_BIN)" DEV_KEY="$(DEV_KEY)" tools/check-lite-invariant.sh $(DEVICES)

# The launcher icon size is a per-device property, not a per-resolution one, so the
# icons and the per-product jungle mapping that serves them are generated from the
# SDK's device definitions rather than maintained by hand (#42). The generator
# rewrites the block between the markers in monkey.jungle in place.
#
# Both editions, every time: Premium's icons are Lite's with a gold star (#189), so a
# change to Lite's artwork is a change to Premium's too. Both come from the shared
# garmin-graphics-generator icons command, each with its own renderer (#78). Lite's,
# tools/launcher_icon.py, draws the rain; the command writes the icons, the fallback,
# the mapping in monkey.jungle and the size table in docs/graphics.md, found by the sentence
# that introduces it. Premium's, premium/tools/launcher_icon.py, draws Lite's rain with
# the star, into premium/resources-icon-<size>/ and mapped from premium.jungle, which
# only a Premium build reads -- so Lite never sees them, and make check-lite holds.
# The docs/graphics.md table serves both editions: Lite's call writes it, and both check it.
# The covers follow the icons (#219), and the shared command knows nothing about them:
# each renderer, run as a script, writes and checks its edition's, and Premium's is
# Lite's with the star.
#
# 0.7.0 is the first release that can target an edition: its own manifest, jungle and
# icon directory. 0.8.0 is the first that writes and checks the icon size table and checks
# the fallback icon (garmin-graphics-generator#9), what Lite's local script did before
# #78. 0.8.1 is the first that records the renderer in the jungle's "Regenerate with:"
# line (garmin-graphics-generator#29), and the minimum is 0.8.1 so that every machine
# writes that line the same way (#231). --check needs no SDK.
#
# The tool runs through the python3 on PATH, not through its garmin-graphics-generator
# script, which may belong to another interpreter (pipx, a venv). That python3 draws
# Lite's icons and both covers, and the tool's -R loads the Premium renderer into its
# own interpreter, so this way one Pillow draws all of them. Two Pillows antialias the glyphs
# differently -- 12.1.0 against 12.3.0 at 60 px -- and Premium would quietly stop being
# Lite's icon but for the star.
ICONS_TOOL_VERSION := 0.8.1
ICONS_TOOL := python3 -c 'import sys; from garmin_graphics_generator.cli import main; \
  sys.argv[0] = "garmin-graphics-generator"; sys.exit(main())'
LITE_ICONS := --readme docs/graphics.md --readme-anchor 'Each supported product is mapped to the icon its device asks for'
PREMIUM_ICONS := --manifest manifest-premium.xml --jungle premium.jungle --icon-root premium
PREMIUM_FALLBACK := premium/resources-base/drawables/launcher_icon.png
PREMIUM_COVER := store/premium/graphics/MatrixTimePremiumCover.png

define require_icons_tool
@python3 -c 'import sys; from importlib.metadata import version; \
  number = lambda v: tuple(int(part) for part in v.split(".")[:3]); \
  raise SystemExit(number(version("garmin_graphics_generator")) < number(sys.argv[1]))' \
  '$(ICONS_TOOL_VERSION)' 2>/dev/null || { \
  echo "make $@ needs garmin-graphics-generator $(ICONS_TOOL_VERSION) or newer, installed for the"; \
  echo "python3 on PATH (python3 -m pip install ...); see docs/graphics.md."; exit 1; }
endef

## Regenerate the launcher icons and the covers
icons:
	$(require_icons_tool)
	@echo "Generating launcher icons and store cover..."
	@$(ICONS_TOOL) icons -R tools/launcher_icon.py $(LITE_ICONS)
	@python3 tools/launcher_icon.py cover
	@echo "Generating Premium's launcher icons and store cover..."
	@$(ICONS_TOOL) icons -R premium/tools/launcher_icon.py $(PREMIUM_ICONS) \
	  --fallback-icon $(PREMIUM_FALLBACK)
	@python3 premium/tools/launcher_icon.py cover $(PREMIUM_COVER)

## Check the launcher icons and the covers
check-icons:
	$(require_icons_tool)
	@echo "Checking launcher icons and store cover..."
	@$(ICONS_TOOL) icons $(LITE_ICONS) --check
	@python3 tools/launcher_icon.py check
	@echo "Checking Premium's launcher icons..."
	@$(ICONS_TOOL) icons $(PREMIUM_ICONS) --fallback-icon $(PREMIUM_FALLBACK) $(LITE_ICONS) --check
	@python3 premium/tools/launcher_icon.py check $(PREMIUM_FALLBACK) $(PREMIUM_COVER)

# Every generated store image of the edition, regenerated from the current build:
# Lite's in store/lite/graphics/ (#125), Premium's in store/premium/graphics/ (#188),
# beside each edition's store texts (#256). No build reads them. Lite's used to be
# made by hand -- run the simulator, capture, resize, composite -- which is why #54
# could change what the face draws and leave all seven showing the old charset for
# months (#80). A capture is derived from the app but is not generated output, so
# nothing reported them stale.
#
# The exceptions are MatrixTimeHero.png, which the store serves, and its banner
# MatrixTimeHero-small.png, both composed with an image model (#130); see make hero.
# This target writes MatrixTimeHero-draft.png and its banner instead, and never those
# two, so a capture run cannot overwrite an adopted hero. Recomposing it is owed
# whenever what the face draws changes. The store covers in both directories are
# make icons' output (#219), and this target never writes them either.
#
# The capture and the hero composition come from garmin-graphics-generator, shared
# with the sibling faces; what is here is the names, the sizes and the reference
# product. It captures through the containerised simulator rather than the desktop
# one, so this needs Docker running and nothing else: no GUI, and no macOS
# screen-recording permission.
#
# PLATFORM is passed through because the Connect IQ tester image is built for amd64
# and an arm64 machine therefore needs to ask for it explicitly.
#
# Two capture runs, not one: MatrixTime5.png is the always-on scene, which the
# simulator will not enter headlessly, so it is captured from a second build whose
# low-power branch is forced -- graphics.jungle layered between monkey.jungle and
# lite.jungle (#128, #135). Expect roughly twice the wait of a woken-only capture,
# since each run compiles the face and starts a container of its own.
#
# EDITION=premium writes Premium's set instead, into store/premium/graphics/ beside
# its store cover, and leaves Lite's alone (#188): MatrixTimePremium1.png to 5.png and
# MatrixTimePremiumHero-draft.png. Each of its five images is a look rather than a
# moment -- the three built-in presets, a gradient rain, and always-on -- so each is a
# build of its own with its settings as the property defaults, all five in one
# container. MatrixTimePremiumHero.png is never written, as Lite's hero is not.
#
# Both editions also keep the full-size watch renders in HERO_DIR/captures, which is
# what make hero sends to the image model.
## Regenerate the edition's store images [EDITION PLATFORM TZ_NAME]
graphics:
	@echo "Regenerating the $(EDITION) store images..."
	@python3 tools/make-graphics.py --edition $(EDITION) \
	                                $(if $(PLATFORM),--platform $(PLATFORM),) \
	                                $(if $(TZ_NAME),--timezone $(TZ_NAME),)

# The published hero, composed by an image model from the captures make graphics
# keeps (#188). Two steps, with the model between them:
#
#   make hero EDITION=premium                           prints the prompt, and saves it
#   make hero EDITION=premium CANDIDATES="a.png b.png"  sizes and screens what came back
#
# The first fills in the edition's prompt and writes it to HERO_DIR/prompt.txt, to
# paste into the Gemini app with HERO_DIR/captures/watch-*.png attached. The second
# hands each image the app returned to garmin-graphics-generator compose, which
# crops and resizes it to exactly the store's 1440x720 and the banner's 900x450, and
# screens it: the size and the 2048 KB limit locally, and the watch count and the
# edition's checks file by a vision model. Candidates land in HERO_DIR/candidates,
# numbered on from any already there, and nothing is ever overwritten. Picking one is
# yours to do, and so is copying it into place: candidate-NN.png over the published
# hero, and candidate-NN-900x450.png over its banner, the -small file beside it.
#
# Screening needs a Gemini API key, GEMINI_API_KEY or GEMINI_KEY_FILE=path. A key whose
# project has no credit is refused with HTTP 402, and every candidate is then rejected
# for want of a screen; NO_SCREEN=1 runs the local checks alone and needs no key, and
# the count, the numerals and the rest are then checked by eye. Generating through the
# API is paid too, which is why the candidates come from the app: compose -g is there
# for whoever wants to pay.
#
# 0.7.0 is the first release with compose. The PATH tool is fine here: nothing it
# draws has to match a Pillow elsewhere, as the icons do.
HERO_TOOL_VERSION := 0.7.0
HERO_DIR := .dev/scratchpad/hero/$(EDITION)
HERO_SIZES := -s 1440x720 -s 900x450
ifeq ($(EDITION),premium)
  HERO_PROMPT := premium/tools/hero-prompt.txt
  HERO_CHECKS := premium/tools/hero-checks.json
else
  HERO_PROMPT := tools/hero-prompt.txt
  HERO_CHECKS := tools/hero-checks.json
endif
# CANDIDATES is not split by make: make's word functions split on every space, and
# downloaded images are often named with spaces. The recipe takes it from the
# environment and splits it with Python's shlex, which honours quotes as a shell does
# but never runs anything, so a name holding ; or $(...) is only ever a name. A
# leading ~ is expanded: CANDIDATES="'$HOME/Downloads/Gemini image.png' ~/Downloads/b.png".
## The images the model returned, for hero to size and screen
CANDIDATES ?=
export CANDIDATES
## A file holding the Gemini API key hero screens with
GEMINI_KEY_FILE ?=
## Non-empty runs hero's local checks alone, with no API key
NO_SCREEN ?=

## Print the hero prompt, or screen CANDIDATES [EDITION CANDIDATES GEMINI_KEY_FILE NO_SCREEN]
hero:
	@garmin-graphics-generator --about 2>/dev/null | awk '/version:/ { split($$NF, v, "."); \
	  found = 1; old = v[1] + 0 == 0 && v[2] + 0 < 7 } END { exit !found || old }' || { \
	  echo "make hero needs garmin-graphics-generator $(HERO_TOOL_VERSION) or newer on PATH; see docs/graphics.md."; exit 1; }
	@ls $(HERO_DIR)/captures/watch-*.png >/dev/null 2>&1 || { \
	  echo "No captures in $(HERO_DIR)/captures; run make graphics EDITION=$(EDITION) first."; exit 1; }
ifeq ($(strip $(CANDIDATES)),)
	@garmin-graphics-generator compose -p $(HERO_PROMPT) --print-prompt \
	  $(HERO_DIR)/captures/watch-*.png > $(HERO_DIR)/prompt.txt
	@cat $(HERO_DIR)/prompt.txt
	@echo
	@echo "Prompt: $(HERO_DIR)/prompt.txt"
	@echo "Attach: $(HERO_DIR)/captures/watch-*.png"
	@echo "Then:   make hero EDITION=$(EDITION) CANDIDATES=\"<the images the model returned>\""
else
	@test -n "$(NO_SCREEN)$${GEMINI_API_KEY}$(GEMINI_KEY_FILE)" || { \
	  echo "Screening needs a Gemini API key: set GEMINI_API_KEY, or pass GEMINI_KEY_FILE=path,"; \
	  echo "or pass NO_SCREEN=1 to run the local checks alone."; exit 1; }
	@python3 -c 'import os, shlex, sys; \
	  files = [os.path.expanduser(f) for f in shlex.split(os.environ.get("CANDIDATES", ""))]; \
	  command = sys.argv[1:] + [a for f in files for a in ("-c", f)]; \
	  os.execvp(command[0], command)' \
	  garmin-graphics-generator compose -p $(HERO_PROMPT) -o $(HERO_DIR)/candidates \
	  $(if $(NO_SCREEN),--no-screen,--checks $(HERO_CHECKS)) $(HERO_SIZES) \
	  $(if $(NO_SCREEN),,$(if $(GEMINI_KEY_FILE),--key-file "$(GEMINI_KEY_FILE)",)) \
	  $(HERO_DIR)/captures/watch-*.png
endif

# A labelled contact sheet of the face across its settings, for review before a
# setting merges (#140). Not store artwork: it goes to .dev/scratchpad/preview/<edition>/,
# which is gitignored, as contact-sheet.png with one directory of frames per build
# and an index.json saying which settings each holds.
#
# The survey is garmin-graphics-generator's (0.6.0 or newer), shared with the sibling
# faces; what is here is Matrix Time's choice of builds. Each combination of settings
# is a build whose property defaults are rewritten in a copy of the tree inside the
# container, so the tree itself is never written to.
#
# Two scenes, always, so every tile says which screen it shows: woken, and always-on
# from the build graphics.jungle forces into the low-power branch, as make graphics
# captures it. The time colour and the always-on brightness reach the always-on
# screen, and a preview of the woken screen alone would not show them; the time
# size, style and alignment do not, since the always-on time is the filled XL,
# centred, whatever they hold (#164, #154). SCENES=woken, or SCENES=always-on, keeps
# one. The edition jungle comes last in both lists, as in every build.
#
# Premium sweeps every setting, one at a time with the others at their defaults.
# PREVIEW_SETTINGS names them, so that the preset lists (#172), which are actions
# and draw nothing of their own, are not swept too. Keep it in step with
# SettingsMenu.properties(): a setting missing here is left out of the sweep.
# The resource directories are named, not discovered: the settings are in
# premium/resources-base, and a directory off the build's path would be varied and
# then ignored. VARY narrows the sweep, GRID="ACROSS DOWN" crosses two settings,
# CASES=file.json lists the combinations; PREVIEW_FLAGS passes anything else through,
# such as --set timeSize=0,6. Lite has no settings, so it captures its defaults,
# one build per scene.
#
# Expect it to be slow. Every build is compiled in the one container, then captured
# on a fresh simulator: about a minute a build on an arm64 Mac, where the image
# runs emulated. The full Premium sweep is 28 builds a scene, about an hour; one
# setting of three values in both scenes took six minutes.
PREVIEW_DIR := .dev/scratchpad/preview/$(EDITION)
## The screens preview captures: woken, always-on or both
SCENES ?= woken always-on
SCENE_JUNGLE_woken := monkey.jungle;$(EDITION).jungle
SCENE_JUNGLE_always-on := monkey.jungle;graphics.jungle;$(EDITION).jungle
## The settings preview varies; empty is every one, unless GRID or CASES is set
VARY ?=
## Two settings preview crosses, across and down
GRID ?=
## A JSON file listing the combinations preview captures
CASES ?=
## Anything else for garmin-graphics-generator shots
PREVIEW_FLAGS ?=
ifeq ($(EDITION),premium)
  PREVIEW_RESOURCES := --resources resources --resources premium/resources-base
  PREVIEW_SETTINGS := timeSize trailLength timeStyle timeAlign timeColor rainColor alwaysOnBrightness date
  PREVIEW_PLAN := $(if $(GRID),--grid $(GRID),$(if $(CASES),--cases $(CASES),--sweep)) \
                  $(foreach key,$(if $(GRID)$(CASES),$(VARY),$(or $(VARY),$(PREVIEW_SETTINGS))),--vary $(key))
else
  PREVIEW_RESOURCES := --resources resources
  PREVIEW_PLAN := --cases $(PREVIEW_DIR)/defaults.json
endif

## Capture the face across its settings [EDITION DEVICE SCENES VARY GRID CASES PREVIEW_FLAGS PLATFORM TZ_NAME]
preview:
	@garmin-graphics-generator --about 2>/dev/null | awk '/version:/ { split($$NF, v, "."); \
	  found = 1; old = v[1] + 0 == 0 && v[2] + 0 < 6 } END { exit !found || old }' || { \
	  echo "make preview needs garmin-graphics-generator 0.6.0 or newer on PATH; see docs/development.md."; exit 1; }
	@test -n "$(strip $(SCENES))" || { echo "SCENES is empty; name woken, always-on or both."; exit 1; }
	@$(foreach scene,$(SCENES),test -n "$(SCENE_JUNGLE_$(scene))" || { \
	  echo "SCENES takes woken and always-on, not \"$(scene)\"."; exit 1; };)
	@test -z "$(strip $(GRID))" -o -z "$(strip $(CASES))" || { \
	  echo "GRID and CASES are two different plans; name one."; exit 1; }
	@test "$(EDITION)" = premium -o -z "$(VARY)$(GRID)$(CASES)" || { \
	  echo "Lite has no settings to vary; drop VARY, GRID and CASES."; exit 1; }
	@mkdir -p $(PREVIEW_DIR)
	@$(if $(filter lite,$(EDITION)),echo '[{}]' > $(PREVIEW_DIR)/defaults.json,:)
	@echo "Capturing the $(EDITION) preview into $(PREVIEW_DIR)..."
	@garmin-graphics-generator shots -p . -d $(DEVICE) -o $(PREVIEW_DIR) \
	  $(PREVIEW_RESOURCES) $(PREVIEW_PLAN) \
	  $(foreach scene,$(SCENES),--scene "$(scene)=$(SCENE_JUNGLE_$(scene))") \
	  $(if $(PLATFORM),--platform $(PLATFORM),) $(if $(TZ_NAME),--timezone $(TZ_NAME),) \
	  $(PREVIEW_FLAGS)
	@echo "Contact sheet: $(PREVIEW_DIR)/contact-sheet.png"

## Remove every build output
clean:
	@rm -Rf MatrixTime.prg MatrixTimePremium.prg MatrixTime*-settings.json test_build* *.debug.xml bin/ deploy/ gen/ internal-mir/ external-mir/ export/ $(STAMP_DIR)/
	@echo "Clean complete."

# The help is the "## " line above each target and each ?= variable, so a description
# cannot drift from what it describes; tools/make-help.py reads them out. make passes
# the variables' values in, since only make can resolve them -- SDK_BIN, for one, is
# read from the SDK manager. Needs no SDK: SDK_BIN without one is only a path that
# leads nowhere, which is said rather than tripping require_sdk (#168).
## List the targets and the variables
help:
	@python3 tools/make-help.py Makefile \
	  $(foreach v,$(shell python3 tools/make-help.py Makefile --variables),'$(v)=$(subst ','\'',$($(v)))')
	@test -x "$(SDK_BIN)/monkeyc" || echo "No Connect IQ SDK at SDK_BIN: the targets that run the SDK locally need one."

# Fails on a target in .PHONY, or a ?= variable, with no "## " line above it. Run in CI.
## Check that every target and variable has help
check-help:
	@echo "Checking the help..."
	@python3 tools/make-help.py Makefile --check
