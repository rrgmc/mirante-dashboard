# Plan

`mirante-dashboard` is a Qt Widgets library for apps that show dashboards: pages in tabs, with panels that the user adds, drags, splits and groups. Each app brings its own panels, data and window.

The code comes from [High Raven](https://github.com/rrgmc/highraven), which separated it inside its own repository first (its milestone M28). High Raven got the layout and the tab row from [`mirante-core`](https://github.com/rrgmc/mirante-core).

High Raven keeps its own copy and does not change until P3. Until then a fix in one copy has to be made in the other too, so P1 and P2 should follow each other soon.

## Decisions

| Question | Decision | Why |
|---|---|---|
| How an app gets it | CMake's `FetchContent`, from the archive of a release with its checksum | The app compiles it with its own Qt, compiler and options. A built library would need one file for each combination of them. A git submodule would have to be set up in every worktree. |
| Targets | `Mirante::Look` and `Mirante::Dashboard`, which links the first | An app can take the style and the widgets without the dashboards. |
| Namespace | `mirante`, with `icons`, `colors`, `framecolor`, `layout` and `presets` inside it | |
| Includes | `"mirante/dashboard/DashboardPage.h"`, with the headers beside the sources in `src/mirante` | The prefix keeps them apart from an app's own folders. |
| Qt | 6.10 or newer, only Widgets. The app finds it. The library never downloads it | Two Qt versions in one program do not work. |
| Tests, example, strict warnings | Only when this repository is built by itself | They would slow the app's build, and a new compiler's warning must not break it. |
| Binary compatibility | None promised | It is always compiled with the app. |
| Versions | `0.x`: a change that breaks an app raises the minor version | |
| Saved dashboards | A release that changes the format of the files reads the old one. What is in a panel's settings belongs to the app, which converts it in `DashboardRules::convert()` | Users keep their dashboards. |

## P1 The library by itself

1. [x] Copy `src/look`, `src/dashboard`, their tests and the example, without a change, in one commit. It names the commit of High Raven that they come from.
2. [x] Rename: the namespace, the targets, the folders and the internal names that had "highraven" in them.
3. [x] Accept a dragged panel only from the same program. Two apps with this library share the format of a drag, and a panel type of one means nothing in the other.
4. [x] Build without High Raven: CMake files, presets and the setup of Qt. The tests bring their own helpers for waiting and for moving time, cut down to what they use.
5. [x] Test that another project can import it: `tests/consumer` is a small project that fetches this one as an app would, builds and runs.
6. [x] Write the README, `CLAUDE.md` and the notes on the design and the file format.

Done when all tests pass in a build of this repository alone, and the consumer builds with nothing but Qt and this repository.

## P2 Ready for other repositories

1. [x] Add CI on Windows, macOS and Linux.
2. [x] Make the repository public. `FetchContent` cannot read the archive of a private one without a token, and High Raven is public.
3. [x] Release `v0.1.0`.

Done when an app can fetch `v0.1.0` by its address and checksum on all three systems.

## P3 High Raven uses it

This is work in High Raven's repository, in one pull request, while no other work changes its UI.

1. [ ] Compare High Raven's copy with the commit that P1 names, and bring over what changed there since. In the other direction there is nothing to bring: Windows and Linux needed no fix in `src/`, only one in `tests/dashboard/tst_dropoverlay.cpp`, for a name that hid a member.
2. [ ] Add `cmake/HighRavenDashboard.cmake`, which fetches the release as `cmake/HighRavenShared.cmake` does for another one.
3. [ ] Give the two libraries High Raven's own options: hardening in every build, and the sanitizers in theirs. The thread sanitizer needs them in all code.
4. [ ] Delete `src/look`, `src/dashboard`, their tests, the example and their checks in `tests/links`.
5. [ ] Change the includes and the names in about 75 source and 25 test files. Give the key of "Maximize Panel" to `DashboardDisplay::setMaximizeKey()`, or its tooltip no longer names it.
6. [ ] Add this library's license to High Raven's packages, and change its documents.
7. [ ] Check that High Raven opens its saved dashboards without a difference, and looks the same.

Done when High Raven has no copy of this code, and its tests pass.

**How to work on both at once:** configure the app with `-DFETCHCONTENT_SOURCE_DIR_MIRANTE_DASHBOARD=<a checkout of this repository>`. It then builds that folder in place of the release.

## Later, if an app needs it

- **A ready-made window part** that joins the tabs, the pages and the edit bar. Today each app does this itself, as the example shows in about 200 lines. A second app should show first which buttons and menus are common.
- **More of High Raven's parts:** windows for detached dashboards, the list of dashboards, import and export.
- **Translations.** The texts are in English and go through `tr()`. No app translates them yet.
