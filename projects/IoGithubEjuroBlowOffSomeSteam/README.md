# Blow off some steam (DMS-Port)

DankMaterialShell-Port des Omarchy-Leisten-Widgets
[`io.github.ejuro.blow-off-some-steam`](https://github.com/erikrjohansson/blow-off-some-steam)
von erikrjohansson (Version 1.3.0, MIT). Spiel, Waffen, Modi und Steuerung sind unverändert,
siehe [`README.original.md`](README.original.md).

## Was für DMS geändert wurde

| Omarchy | DMS-Port |
| --- | --- |
| `BarWidget` + `BarIconButton` (`qs.Ui`) | `BlowOffSomeSteamWidget.qml` (`PluginComponent`, Pill mit dem gleichen Icon) |
| `Panel`/`KeyboardPanel` für den Waffenkoffer | Inhalt eines DMS-Popouts (`WeaponCase.qml`) |
| `Color.*`, `Style.*` (`qs.Commons`) | `Theme.*` aus `qs.Common` (folgt dem DMS-/Matugen-Theme) |
| Wallpaper aus `~/.local/state/omarchy/current/background` | `SessionData.getMonitorWallpaperImage()` |
| Screenshot mit `grim` | `dms screenshot output -o <Monitor> --stdout` (PNG, keine Datei, keine Zwischenablage) |
| IPC-Ziel `io.github.ejuro.blow-off-some-steam` | `blowOffSomeSteam` (`open`, `close`, `toggle`, `holster`, `audioStatus`) |

Nicht übernommen: Tests und Hilfsskripte (`tests/`, `tools/`) des Originals, Tab-Wechsel zwischen
Omarchy-Panels.

## Bekannte Grenzen

- Destruction auf Monitoren mit Skalierung ≠ 1: `grim -s 1` lieferte logische Pixel,
  `dms screenshot` liefert physische. Gedacht für Monitore mit Skalierung 1.
- Fensterumrisse für Destruction kommen weiter aus `hyprctl`, das Spiel läuft also nur unter Hyprland.

## Bedienung

`dms ipc call blowOffSomeSteam toggle` öffnet den Koffer, `… holster` steckt die Waffe weg.
In der Leiste: Linksklick öffnet den Koffer, Rechtsklick steckt die Waffe weg, Esc ebenso.

## Lizenz

Code: MIT, © 2026 Erik Johansson (erikrjohansson), siehe [`LICENSE`](LICENSE).
Die Waffen-Sprites (Arcade Island, GUNS V1.01) und die meisten Waffen-/Glas-/Splat-Sounds
(Pixabay Content License) fallen **nicht** unter MIT, siehe
[`assets/README.md`](assets/README.md) und [`sounds/README.md`](sounds/README.md).
