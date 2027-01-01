# Mirante Dashboard

A C++20 library of dashboards for Qt Widgets apps, fetched by each app with CMake. Read `docs/plan.md` for what is done and what comes next, and `docs/design.md` before changing the code.

In Claude Code the `personal-rules` plugin supplies the general rules (worktrees, commits, merging by stage, changelog). This file holds only what is specific to this repository.

## Commands

- `task test`: build, and run all tests. Run it before calling a change done. The test `consumer` configures and builds a small app that fetches this folder.
- `task gcc-check`: on a Mac, finds what only Linux and Windows refuse. Run it before a commit with C++ changes.
- CI (`.github/workflows/ci.yml`) tests a pull request with code on Linux, and every push to `master` with code on Linux, Windows and macOS. `master` takes only pull requests that pass `CI result`. When you add a folder, or a file for one system, update its path rules.
- `task package`: makes the package of the example, on Windows and macOS. Then try it with `examples/dashboard/packaging/check.ps1` or `check.sh`, as CI does only in a release.
- `task format`: clang-format, at the version that the task pins.
- Qt is at `$QT_ROOT/6.10.3/<kit>`, or in `.qt/`. Set `QT_ROOT` when this computer has a shared Qt folder, or the setup downloads one.

## Layout

- `src/mirante/look`: the style, the general widgets and the icons. It links only Qt and never includes `mirante/dashboard`.
- `src/mirante/dashboard`: the dashboards. It links only Qt and the look.
- `examples/dashboard`: an app to learn from, with a test in `tests/dashboard`. `packaging` in it has its packages, which each release publishes. Its icons come from `docs/icon.svg` with `scripts/make-icons.py`.
- `tests/consumer`: an app that fetches the library.
- `tests/support`: helpers for the tests. Include `support/Wait.h` in place of `<QTest>` in a test that waits.

## Rules

- The library knows nothing of any app: no name, no data, no folder. What only the app knows, it gives in a constructor or through an interface.
- Nothing in CMake changes a setting of the app that fetches it. Options go on our targets, and tests, example and strict warnings are for `MIRANTE_DASHBOARD_DEVELOP` alone.
- No new dependency: Qt Widgets is all.
- Users keep their dashboards: a change of the file format (`docs/format.md`) reads the old form, with a test.
- Code for one system goes into a file of its own, such as `MacLook_mac.cpp`.
- Texts go through `tr()`, in US English.
- A file copied from another project starts with a comment that names its source.
