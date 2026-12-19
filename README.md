<p align="center"><img src=".github/images/banner.jpg" alt="Deskly: every site, in its folder" width="100%"></p>

<h1 align="center">Deskly</h1>

<p align="center">
  Organize sites and links into folders, and open a whole folder as a Chrome tab group.<br>
  <b>English</b> · <a href="README.it.md">Italiano</a>
</p>

<p align="center">
  <a href="https://chromewebstore.google.com/detail/hfhhgfdkbpnnkikkadjagmhplgigmdjg"><img src="https://img.shields.io/chrome-web-store/v/hfhhgfdkbpnnkikkadjagmhplgigmdjg?label=Chrome%20Web%20Store&color=8b7cf6" alt="Chrome Web Store version"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/ImDennTV/Deskly?color=8b7cf6" alt="MIT license"></a>
</p>

Chrome limits the new tab page to 10 shortcuts, and tab groups are easy to lose once closed. Deskly replaces both with folders that have a name, an icon and a color, available from the new tab page and the side panel.

## Features

- **Folders as tab groups.** Open every link of a folder in one click, grouped with the folder's name and color. Sites already open are reused instead of duplicated.
- **Save tabs as a folder.** Turn a tab group, or the whole window, into a folder.
- **Search.** Folders, web suggestions and, if you allow it, browsing history in a single bar.
- **Sync (optional).** Folders, settings and themes travel through your Chrome account. Off by default.
- **Automatic backups.** The last five copies of your data are kept on your computer.
- **Import and export.** Import from bookmarks, Toby, OneTab and Raindrop; export as JSON or bookmarks.
- **Customization.** 64 ready-made themes or your own, four layouts, custom backgrounds and fonts.
- **Six languages.** English, Italian, Spanish, German, French and Brazilian Portuguese.

| Dark theme | Light theme |
| --- | --- |
| ![New tab page, dark theme](.github/images/new-tab.jpg) | ![New tab page, light theme](.github/images/new-tab-light.jpg) |

## Installation

**Recommended:** install Deskly from the [Chrome Web Store](https://chromewebstore.google.com/detail/hfhhgfdkbpnnkikkadjagmhplgigmdjg). Updates are automatic.

<details>
<summary>Manual installation</summary>

1. Download the zip from the [latest release](https://github.com/ImDennTV/Deskly/releases/latest) and extract it to a permanent folder.
2. Open `chrome://extensions` and turn on **Developer mode**.
3. Click **Load unpacked** and select the folder that contains `manifest.json`.

On Windows, this command downloads the latest release to `%LOCALAPPDATA%\Deskly\extension`. Run it again to update, then reload the extension.

```powershell
irm https://raw.githubusercontent.com/ImDennTV/Deskly/main/install.ps1 | iex
```

</details>

Requires Chrome 114 or later.

## Keyboard shortcuts

| Action | Keys |
| --- | --- |
| Open the side panel | `Alt+Shift+D` |
| Add the current page | `Alt+Shift+S` |
| Search | `Ctrl+K` / `⌘K` |
| Undo | `Ctrl+Z` / `⌘Z` |
| Search from the address bar | `dk`, then `Space` |

The first two can be changed at `chrome://extensions/shortcuts`.

## Privacy

Deskly has no server, no account and no analytics. Your data stays in `chrome.storage.local`, and in your Chrome account if you turn on sync. These network requests can all be turned off in Settings:

| Request | Data sent |
| --- | --- |
| Web suggestions (`suggestqueries.google.com`) | the text typed in the search bar |
| Site icons (`t3.gstatic.com`) | the site's domain |
| Update check (`api.github.com`), manual installs only | none |

See the full [privacy policy](PRIVACY.md).

<details>
<summary>Permissions</summary>

| Permission | Used for |
| --- | --- |
| `storage` | saving folders and settings |
| `tabs`, `tabGroups` | opening links, reusing open tabs, creating groups |
| `sidePanel` | the side panel |
| `contextMenus` | the "Add to Deskly" menu |
| `favicon` | showing site icons from Chrome's local cache |
| `search` | searching with Chrome's default engine |
| `history`, `topSites` (optional) | history search and suggested sites |
| `bookmarks` (optional) | importing bookmarks |
| access to all sites (optional) | downloading high-resolution icons from the sites themselves |

Optional permissions are requested only when you turn on the feature that needs them.

</details>

## Development

Deskly is plain JavaScript (ES modules) and CSS, with no dependencies and no build step. Clone the repository, load it as an unpacked extension and reload it after each change.

| Path | Contents |
| --- | --- |
| `src/background.js` | service worker: tabs, groups, context menus, shortcuts |
| `src/core/` | data, migrations, sync, search, themes, translations |
| `src/ui/` | interface shared by the new tab page and the side panel |
| `src/styles/` | stylesheets |
| `docs/` | page shown after uninstalling |

Bug reports and suggestions are welcome in the [issues](https://github.com/ImDennTV/Deskly/issues).

## Support

Deskly is free and open source. You can support its development on [Ko-fi](https://ko-fi.com/imdenntv).

## License

[MIT](LICENSE)
