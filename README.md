# War at Sea

A mod for Paradox Interactive's *March of the Eagles*.

## Contents

| Folder | What's in it |
| --- | --- |
| `common/brigades` | Brigade definitions per nation |
| `common/countries` | Country definitions |
| `common/leaders` | Generals and admirals |
| `common/units` | Unit types |
| `history/oob` | Starting orders of battle (armies and fleets) |
| `gfx/` | Portraits, brigade images, loading screens |
| `launcher/` | Launcher art and icon |
| `localisation/WaS.csv` | In-game text |
| `War at Sea.mod` | The file the game launcher reads to find the mod |

## Installing / testing

March of the Eagles loads mods from the `mod` folder in its install directory.
From this repo, run:

```powershell
.\deploy.ps1
```

This copies the mod to `...\March of the Eagles\mod\War at Sea` and puts
`War at Sea.mod` next to it. Use `-GameDir` if the game is installed somewhere
other than the default Steam location. Then enable **War at Sea** in the launcher.

**Edit files in this repo, not in the game folder.** `deploy.ps1` mirrors the repo
over the game copy, so changes made only in the game folder get overwritten.

## Conventions

- Every script file starts with a `# War at Sea - ...` header saying what it
  does, whether it replaces a base-game file, and what its fields mean. Keep
  it up to date when you change a file, and add one to any new file.
- In `common/units`, a trailing `(base game: N)` comment marks each value the
  mod changes, so balance changes are easy to spot.
- `localisation/WaS.csv`, `launcher/` and `War at Sea.mod` have no comments,
  because the game reads them as plain data.

## Notes

- `.gitattributes` turns off line-ending conversion so files stay exactly as the
  game expects (ANSI encoding, CRLF line endings).
