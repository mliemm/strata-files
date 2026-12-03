<p align="center">
  <img src="docs/icon.png" width="128" height="128" alt="Strata icon">
</p>

<h1 align="center">Strata Files, Explorer for Mac</h1>

<p align="center">
  <b>Windows File Explorer, on a Mac.</b><br>
  A navigation pane with your favourites and a folder tree in one list, a command bar with Cut, Copy, Paste,<br>
  Rename and Delete, an Up button, and F2 and F5 where you expect them.
</p>

<p align="center">
  <a href="#get-strata"><img src="https://img.shields.io/badge/macOS-26%2B-555555?style=flat&amp;logo=apple&amp;logoColor=white" alt="Requires macOS 26 or later" height="20"></a>
  <a href="#get-strata"><img src="https://img.shields.io/badge/Apple%20silicon-555555?style=flat" alt="For Macs with Apple silicon" height="20"></a>
</p>

<!-- readme-languages:start -->
<p align="center">
  <strong>English</strong>
</p>
<!-- readme-languages:end -->

<p align="center">
  <img src="docs/screenshots/explorer.png" alt="Strata with the address bar above the command bar, the favourites and folder tree in one navigation pane, and the file list sorted by Date Modified" width="900">
</p>

---

## What this is

A fork of [Strata Files](https://github.com/cristipufu/strata-files) that makes it work like Windows File Explorer.
Strata is a fast, native macOS file manager; this fork keeps its engine and changes how it behaves and how it looks.

## What the fork changes

- **One navigation pane.** The favourites and the folder tree share a single scroll, the way Explorer's navigation
  pane does, instead of each scrolling on its own.
- **A command bar.** New, Cut, Copy, Paste, Rename, Delete, Sort, Group and Refresh sit in a row under the toolbar,
  in Explorer's Home-tab order.
- **Up, beside Back and Forward.** ⌘↑ already went to the enclosing folder; there is a button for it now.
- **F2 renames, F5 refreshes.** No modifier, as on Windows.
- **Details columns.** Name, Size and Kind by default, which is Explorer's Name, Type and Size.
- **A ComfortFiles palette.** Warm near-black surfaces and a soft blue accent, in light and dark.

## What it keeps

Everything Strata does: instant search, live folder sizes, the disk usage map, dual panes, five views, the command
palette, previews for code, data and archives, and undo that survives a quit.

## Get Strata

Build it with the Swift toolchain (Xcode or the Command Line Tools):

```sh
git clone https://github.com/mliemm/strata-files.git
cd strata-files
scripts/build.sh release --open
```

It needs an Apple silicon Mac running **macOS 26**. A local build is signed with whatever identity your keychain
holds, so macOS keeps the privacy grants it makes across rebuilds.

For the best experience, give Strata **Full Disk Access** in System Settings ▸ Privacy & Security, so it can search
and measure everything without asking folder by folder.

## License

Strata is open source under the [MIT License](LICENSE). This fork keeps that licence and the upstream copyright.

---

<p align="center">
  Upstream: <a href="https://github.com/cristipufu/strata-files">cristipufu/strata-files</a>.
</p>
