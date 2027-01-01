# Mirante Dashboard

A library for Qt Widgets apps that show dashboards. The user adds panels, drags them, splits the space between them and groups them in tabs, over any number of dashboards. Your app brings its own panels, data and window.

It is C++20 and needs Qt 6.10 or newer with Qt Widgets, and CMake 3.25. It is for apps on Windows, macOS and Linux. CI builds and tests it on all three.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/dashboard-dark.png">
  <img src="docs/images/dashboard-light.png" width="900" alt="The example app: a row of dashboard tabs over two notes and a tab group with two lists">
</picture>

While the layout is being edited, a highlight shows where a dragged panel will land:

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/edit-dark.png">
  <img src="docs/images/edit-light.png" width="900" alt="The example app while its layout is edited: the lower half of a note is highlighted as the place for a new panel">
</picture>

The pictures show the [example app](examples/dashboard) on macOS.

## Try the example

The [latest release](https://github.com/rrgmc/mirante-dashboard/releases/latest) has the example app, ready to run:

- **Windows 10 or newer, 64 bits:** `mirante-dashboard-example-<version>-windows-x64.exe` installs it for your user and needs no administrator. It is not signed, so SmartScreen warns about it: choose **More info**, then **Run anyway**.
- **macOS 13 or newer, Apple silicon or Intel:** open `mirante-dashboard-example-<version>-macos.dmg` and drag the app to **Applications**. It is signed, and notarized by Apple. Only version 1.1.0 is not: macOS refuses its first start, and you choose **Open Anyway** under **System Settings > Privacy & Security**.

## Use it in an app

Your app finds its own Qt, fetches a release and links the library, which is then compiled with the app:

```cmake
find_package(Qt6 6.10 REQUIRED COMPONENTS Widgets)

include(FetchContent)
FetchContent_Declare(mirante_dashboard
    URL https://github.com/rrgmc/mirante-dashboard/archive/refs/tags/v1.1.0.tar.gz
    URL_HASH SHA256=3212fd29b389881cd98d6bfe0e22a521de09bb7d7af716dc5b2a75c7fb2b97c7
    SYSTEM) # its headers never trip your warnings
FetchContent_MakeAvailable(mirante_dashboard)

target_link_libraries(my_app PRIVATE Mirante::Dashboard)
```

To build with a checkout of this repository in place of a release, configure your app with `-DFETCHCONTENT_SOURCE_DIR_MIRANTE_DASHBOARD=<the folder of the checkout>`.

| Target | Has |
|---|---|
| `Mirante::Dashboard` | the dashboards, and `Mirante::Look` with them |
| `Mirante::Look` | the style of the app, and general widgets such as `Card`, `SwitchBox`, `ColorChooser` and `TabList` |

## What an app writes

1. **Its panels:** for each kind a `PanelType` and a `PanelWidget`.
2. **Its rules:** a `DashboardRules`, which converts what an earlier version of the app saved.
3. **The shared objects,** one set for the whole program: `PanelRegistry`, `DashboardStore`, `LayoutEditor`, `LockState` and `DashboardDisplay`.
4. **Its window:** a `DashboardPage` for each dashboard and, when there is more than one, a `DashboardTabBar` with them. The buttons are the app's.

[`tests/consumer/main.cpp`](tests/consumer/main.cpp) is the least that an app needs, in one file. [`examples/dashboard`](examples/dashboard) is a small app with tabs, a note panel and a list panel. Start it with `task example`.

[The design](docs/design.md) says what each part does, and [the file format](docs/format.md) what is saved.

## Work on the library

```sh
task setup   # downloads Qt into $QT_ROOT or .qt/ (needs uv)
task test    # builds, and runs the tests
task package # makes the package of the example, on Windows (needs Inno Setup 6) and macOS
```

Without [go-task](https://taskfile.dev): run `scripts/setup.sh` or `scripts/setup.ps1`, then `cmake --preset macos`, `cmake --build --preset macos` and `ctest --preset macos`, or the same with `windows` or `linux`.

## Where it comes from

The code was written for [High Raven](https://github.com/rrgmc/highraven). The layout, its editor and the row of tabs came there from [Mirante](https://github.com/rrgmc/mirante-core), an app that is no longer maintained. Files that were copied say so at their start, and `licenses/` has the licenses.

## License

[MIT](LICENSE)

## Author

Rangel Reale <realerangel@gmail.com>
