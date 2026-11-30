# Obsidian Nova

Upgraded single-file build of [Obsidian](https://github.com/deividcomsono/Obsidian) by deividcomsono (MIT). See `NovaExample.lua` for a full demo.

## Quick reference

One file: `ObsidianNova.lua` = Obsidian Library + ThemeManager + SaveManager + the Nova layer.

```lua
local Library, ThemeManager, SaveManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/SchzwagFKS/ObsidianNova/main/ObsidianNova.lua"))()
local Nova = Library.Nova   -- also Library.ThemeManager / Library.SaveManager
```
The managers already have their library set, so you don't need to call `SetLibrary`. Everything from the original Obsidian API still works as before.

## CreateWindow extras (all optional)
`Preset`, `Character`, `CharacterPosition` (`TopRight|TopLeft|BottomRight|BottomLeft`), `Effects` (list), `Overlays` (map), `Watermark` (string with tokens or `true`), `ClickRipple`, `Blur` (bool or size), `SidebarKey`, `MinimizeKey`, `SidebarHidden`, `CommandPalette` (default on, Ctrl+K), `FooterButtons` (default on)

## Window
`Window:SetSidebarHidden(bool)`, `:ToggleSidebar()`, `:IsSidebarHidden()`
`Window:SetMinimized(bool)`, `:ToggleMinimize()`, `:IsMinimized()`. Double-clicking the title bar also minimizes.

## New elements (on any groupbox / tabbox tab)
| Element | Value / key methods |
|---|---|
| `AddParagraph({Title, Content})` | `:SetTitle`, `:SetContent` |
| `AddStat(Idx, {Text, Value})` | `:SetValue` |
| `AddProgressBar(Idx, {Text, Max, Value, Suffix, Striped, Color})` | `:SetValue`, `:Increment`, `:SetMax` |
| `AddRadio(Idx, {Text, Values, Default})` | string, saved |
| `AddSegmented(Idx, {Text, Values, Default})` | string, saved |
| `AddStepper(Idx, {Text, Min, Max, Step, Default, Suffix})` | number, saved, hold to repeat |
| `AddRangeSlider(Idx, {Text, Min, Max, Default={a,b}, Rounding, MinGap})` | `{Min, Max}`, saved |
| `AddChips(Idx, {Text, Values, Default, Multi})` | set, `:GetSelected()`, saved |
| `AddTextArea(Idx, {Text, Lines, Default, Placeholder, Live})` | string, saved |
| `AddCodeBlock({Title, Code, MaxLines})` | `:SetCode`, copy button |
| `AddConsole(Idx, {Text, Height, MaxLines, Timestamps})` | `:Log/:Info/:Success/:Warn/:Error/:Debug/:Clear/:GetText` |
| `AddGraph(Idx, {Text, Samples, Style="Bars"/"Line", Min, Max, Suffix})` | `:Push(n)`, `:SetData`, `:Clear`, `:SetStyle` |
| `AddTable(Idx, {Columns, Rows, Widths, Height, OnRowClick})` | `:SetRows`, `:AddRow`, `:RemoveRow`, `:Clear` |
| `AddPlayerCard(Idx, {Player})` | `:SetPlayer`, `:SetInfo` |
| `AddRating(Idx, {Text, Max, Default})` | number, saved |
| `AddColorPalette(Idx, {Text, Colors, Default})` | Color3 (saved as hex) |
| `AddSpacer(px)` | |

Each one also has `:OnChanged`, `:SetVisible`, `:SetDisabled`, `:Destroy`, and works with the search bar and the command palette.

## Notifications
- `Library:Notify({... , Type = "Success"|"Info"|"Warning"|"Error", Important = bool, NoHistory = bool})`
- `Library:NotifySuccess/NotifyInfo/NotifyWarning/NotifyError(title, desc, time)`
- `Library:Toast(text, {Type, Duration, Glyph, Color})`
- `Nova:ToggleNotificationCenter()`, `Nova:SetDoNotDisturb(bool)`, `Nova:ClearHistory()`, `Nova.NotifySoundId`

## Themes, effects, mascots
- Presets (16): Nova Midnight, Sakura Bloom, Frostbite, Inferno, Matrix, Ocean Depths, Neon Drive, Enchanted Forest, Lovecore, Aurora Borealis, Vaporwave, Golden Hour, Void, Autumn Leaves, Cloud Nine (light), Blood Moon. They also appear in ThemeManager's theme list.
- `Nova:ApplyPreset(name)`, `:RandomPreset()`, `:RegisterPreset(name, {Scheme, Accent2, Effects, Overlays, Character, Font, Light, Description})`
- Effects (13): Snow, Sakura, Stars, Matrix, Embers, Bubbles, Fireflies, Rain, Hearts, Leaves, Void, Glitch, Sparkles (follows the mouse).
  Use `Nova:SetEffect(name, bool)`, `:SetEffects(list)`, `:ClearEffects()`, `:SetIntensity(n)`, `:SetEffectOpacity(0-1)`, `:RegisterEffect(name, {Rate, Init, Update})`.
- Overlays (5): Aurora, Scanlines, Vignette, AnimatedBorder, Glow. Use `Nova:SetOverlay(name, bool)`.
- Extras: `Nova:SetRainbowAccent(bool, speed)`, `:SetBlur(bool, size)`, `Nova.ClickRipple = true`, `Nova:Confetti(n)`, `Nova:Burst(n, glyphs, color, x, y)`
- Mascots (14): Mochi, Bunbun, Bit, Ember, Pengu, Blip, Hoot, Boo, Zero, Kuma, Petal, Kit, Astra, Nimbus.
  Use `Nova:SetCharacter(name|"None")`, `:Say(text, secs)`, `:SetCharacterPosition(pos)`, `:RegisterCharacter(name, {Frames, Happy, Sad, Lines})`. Clicking the mascot pets it, and it reacts to typed notifications.

## Other
- Command palette: `Nova:OpenCommandPalette()`, `Nova:AddCommand(name, fn, category)`. It searches every tab, element, preset and effect.
- Watermark: `Nova:SetWatermark(template)`, `Nova:SetWatermarkVisible(bool)`. Tokens: `{fps} {ping} {time} {date} {player} {display} {userid} {players} {maxplayers} {game} {placeid} {preset} {version}`
- Settings tab in one call: `Nova:ApplyToTab(tab)` (themes, effects, mascot, window keys, watermark, notifications)
- Events: `Nova:On("Notify" | "Toast" | "Preset", fn)`
