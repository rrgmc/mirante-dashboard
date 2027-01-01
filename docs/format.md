# File format

Each dashboard is one JSON file, `<id>.json`, in the folder that the app gives to `DashboardStore`.

```jsonc
{
  "version": 1, "id": "…", "name": "Work", "colour": "#4a7bd0", "order": 0,
  "filter": {}, // for all its panels, in the app's own format; left out when empty
  "layout": {
    "type": "split", "dir": "h", "sizes": [2, 1],
    "children": [
      { "type": "cell", "panel": {
          "id": "…", "type": "note", // the ID of the PanelType
          "title": "", "colour": "#ec4899",
          "hidesHeader": true, // only when on
          "background": "window", // or a color; left out for the usual one
          "settings": { "text": "…" } } }, // the panel's own
      { "type": "tabs", "current": 0, "tabs": [ // with "count": true, a tab shows how much its panel has
          { "title": "Lists", "node": { "type": "cell", "panel": null } } // an empty cell
      ] }
    ]
  }
}
```

- **Unknown keys are written back,** so a file can go to an older version of the app and return.
- **A file that cannot be read,** or that a newer version made in a way that this one could damage, is left alone. `DashboardStore::unreadable()` names it.
- **The key `colour`** has the British spelling for good, as saved files have it.
- **A change of this format** raises `version` when older versions could damage the file, and always reads the old form.
- **What is in `settings` and `filter`** belongs to the app. It converts old ones in `DashboardRules::convert()`, through which every dashboard goes that is read or imported.
