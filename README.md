# PLASMA — RIVALS Edition

Plasma is a rebranded and restyled build of the open-source KiciaHook RIVALS
runtime (Yenk Productions), shipped as a single Luau file.

- Script: `Plasma.lua`
- Game: RIVALS only (GameId 6035872082)
- Menu keybind: `RightControl` (rebind under **UI Settings**)

## Load

In an executor injected into **RIVALS** (not Roblox Studio):

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/heyAnonymousGuy/Plasma/main/Plasma.lua"))()
```

Recommended — the diagnostic loader names the missing capability instead of a
bare `attempt to call a nil value`:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/heyAnonymousGuy/Plasma/main/loader.lua"))()
```

Or paste the whole `Plasma.lua` file into the executor and run it.

## Troubleshooting

- `attempt to call a nil value` at line 1 → the loader's `HttpGet` or
  `loadstring` is missing. Studio has no `HttpGet` at all; this only runs
  injected into the game. Use `loader.lua` for a named reason.
- `This script only supports RIVALS` → you are in the wrong experience.
- Nothing appears → menu is hidden (`Silent Execute`); press `RightControl`.

## UI

- Plasma-violet palette: near-black violet shell, electric fuchsia accent,
  re-applied after the theme manager and config loads so it never gets repainted.
- Gotham UI font instead of the stock monospace.
- Animated PLASMA watermark chip, top-right of the screen:
  - gradient sweep across the wordmark,
  - breathing accent stroke,
  - draggable with mouse or touch,
  - destroyed with the menu on unload.
- Window title `Plasma` + red `RIVALS` suffix.
- Configs and theme files live in the `Plasma` executor folder.

## Tabs

ESP · Combat · Client Effects · Crosshair · World · Automation · Movement ·
Misc · Debug · UI Settings

Includes ESP options, aimbot / triggerbot / silent aim, ragebot kernel, movement
mods, world visuals, cosmetics, auto-queue and automation, crosshair editor,
config profiles (Legit / Rage), keybind states and the UI settings panel.

## Verified

- `luau-compile --null` and `-O2 --null` — clean (46 KLOC → 1361 KB bytecode, exit 0).
- Register limit fix: the RIVALS runtime function held 176 locals in one scope
  (`exceeded limit 200` on some executors). 137 long-lived locals were moved
  into one `__PlasmaRegs` table, peak per-function locals now 130.

- Live RIVALS behaviour not run-tested here; the feature runtime is the original
  open-source base, only branding, theme and the watermark layer are new.
