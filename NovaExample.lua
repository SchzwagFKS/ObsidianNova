--// Obsidian Nova - example script
local Library, ThemeManager, SaveManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/SchzwagFKS/ObsidianNova/main/ObsidianNova.lua"))()
-- offline alternative: put ObsidianNova.lua in your executor's workspace folder and use
-- local Library, ThemeManager, SaveManager = loadstring(readfile("ObsidianNova.lua"))()

local Nova = Library.Nova
local Options = Library.Options
local Toggles = Library.Toggles

local Window = Library:CreateWindow({
    Title = "Nova Hub",
    Footer = "obsidian nova v" .. Nova.Version,
    Center = true,
    AutoShow = true,
    NotifySide = "TopRight",

    --// Nova-only options (all optional) \\--
    Preset = "Sakura Bloom",        -- any name from Nova:GetPresetNames()
    -- Character = "Mochi",         -- override the preset's mascot ("None" to hide)
    -- Effects = { "Snow", "Stars" },
    -- Overlays = { AnimatedBorder = true, Vignette = true },
    CharacterPosition = "TopRight",
    Watermark = "Nova | {fps} fps | {ping} ms | {time}",
    ClickRipple = true,
    Blur = false,                   -- true or a number (blur size)
    SidebarKey = Enum.KeyCode.LeftAlt,
    MinimizeKey = Enum.KeyCode.End,
    CommandPalette = true,          -- Ctrl+K
    FooterButtons = true,           -- sidebar / minimize / bell / palette buttons in the footer
})

local Tabs = {
    Main = Window:AddTab("Main", "house"),
    Widgets = Window:AddTab("Widgets", "layout-grid"),
    Data = Window:AddTab("Data", "chart-line"),
    Nova = Window:AddTab("Nova", "sparkles"),
    Settings = Window:AddTab("UI Settings", "settings"),
}

--// ---------------- Main: classic Obsidian elements still work ---------------- \\--
local Classic = Tabs.Main:AddLeftGroupbox("Classic elements", "box")
Classic:AddToggle("AutoFarm", { Text = "Auto farm", Default = false })
Classic:AddSlider("WalkSpeed", { Text = "Walk speed", Default = 16, Min = 16, Max = 120, Rounding = 0 })
Classic:AddDropdown("Mode", { Text = "Mode", Values = { "Safe", "Normal", "Turbo" }, Default = "Normal" })
Classic:AddButton({
    Text = "Notify (typed)",
    Func = function()
        Library:Notify({ Title = "Farm started", Description = "Collecting resources...", Time = 4, Type = "Success" })
    end,
})

Toggles.AutoFarm:OnChanged(function(Value)
    if Value then
        Library:NotifySuccess("Auto farm", "Enabled")
    else
        Library:Toast("Auto farm disabled", { Type = "Warning" })
    end
end)

local Info = Tabs.Main:AddRightGroupbox("About", "info")
Info:AddParagraph({
    Title = "Welcome!",
    Content = "This window runs Obsidian Nova: try the footer buttons, double-click the title bar, press Ctrl+K, or click the mascot.",
})
Info:AddPlayerCard("Me", {})
Info:AddStat("PlayersStat", { Text = "Players in server", Value = #game:GetService("Players"):GetPlayers() })

--// ---------------- Widgets: new Nova inputs ---------------- \\--
local Inputs = Tabs.Widgets:AddLeftGroupbox("New inputs", "mouse-pointer-click")
Inputs:AddRadio("Target", { Text = "Target", Values = { "Nearest", "Lowest HP", "Random" }, Default = "Nearest" })
Inputs:AddSegmented("Speed", { Text = "Speed", Values = { "Slow", "Mid", "Fast" }, Default = "Mid" })
Inputs:AddStepper("Amount", { Text = "Amount", Min = 1, Max = 99, Step = 1, Default = 5 })
Inputs:AddRangeSlider("FOVRange", { Text = "Range", Min = 0, Max = 500, Default = { 50, 300 }, Suffix = " st" })
Inputs:AddChips("Pets", { Text = "Pets to keep", Values = { "Common", "Rare", "Epic", "Legendary", "Mythic" }, Default = { "Epic", "Legendary" } })
Inputs:AddRating("Fun", { Text = "Rate this UI", Max = 5, Default = 4 })
Inputs:AddColorPalette("Highlight", { Text = "Highlight color" })
Inputs:AddTextArea("Notes", { Text = "Notes", Lines = 4, Placeholder = "write anything..." })

Options.FOVRange:OnChanged(function(Value)
    print("range", Value.Min, Value.Max)
end)
Options.Pets:OnChanged(function()
    print("keeping", table.concat(Options.Pets:GetSelected(), ", "))
end)

local Display = Tabs.Widgets:AddRightGroupbox("Display", "monitor")
local Progress = Display:AddProgressBar("Loading", { Text = "Progress", Max = 100, Value = 0, Striped = true })
Display:AddButton({
    Text = "Run progress",
    Func = function()
        task.spawn(function()
            for I = 0, 100, 5 do
                Progress:SetValue(I)
                task.wait(0.05)
            end
            Library:Toast("Done!", { Type = "Success" })
            Nova:Confetti()
        end)
    end,
})
Display:AddCodeBlock({ Title = "Snippet", Code = 'print("hello from nova")\nLibrary:Toast("hi!")' })
Display:AddSpacer(6)
Display:AddDivider("Mascot")
Display:AddButton({ Text = "Say hi", Func = function() Nova:Say("hi there! ♡", 3) end })

--// ---------------- Data: console, graph, table ---------------- \\--
local Logs = Tabs.Data:AddLeftGroupbox("Console", "terminal")
local Console = Logs:AddConsole("Console", { Height = 160, MaxLines = 150 })
Console:Info("Console ready")
Console:Success("Connected")
Console:Warn("Ping is a bit high")
Console:Error("This is what errors look like")

local Charts = Tabs.Data:AddRightGroupbox("Live", "activity")
local FPSGraph = Charts:AddGraph("FPS", { Text = "FPS", Samples = 50, Style = "Line", Rounding = 0 })
local PingGraph = Charts:AddGraph("Ping", { Text = "Ping", Samples = 30, Style = "Bars", Suffix = " ms", Rounding = 0 })
local PlayerTable = Charts:AddTable("PlayerList", { Columns = { "Player", "Team", "Age" }, Height = 120 })

task.spawn(function()
    local Players = game:GetService("Players")
    while not Library.Unloaded do
        FPSGraph:Push(Nova.Watermark.FPS)
        PingGraph:Push(Players.LocalPlayer:GetNetworkPing() * 1000)
        local Rows = {}
        for _, Player in Players:GetPlayers() do
            table.insert(Rows, { Player.DisplayName, Player.Team and Player.Team.Name or "-", Player.AccountAge .. "d" })
        end
        PlayerTable:SetRows(Rows)
        Options.PlayersStat:SetValue(#Rows)
        task.wait(1)
    end
end)

--// ---------------- Nova settings (themes, effects, mascot, window, notifications) ---------------- \\--
Nova:ApplyToTab(Tabs.Nova)

--// Custom additions are one call each \\--
Nova:RegisterPreset("My Theme", {
    Scheme = { FontColor = "ffffff", MainColor = "1b1f2a", AccentColor = "ff9f1c", BackgroundColor = "11141b", OutlineColor = "2c3242" },
    Accent2 = "ffbf69",
    Effects = { "Embers" },
    Overlays = { AnimatedBorder = true },
    Character = "Kit",
    Description = "Registered from the example script",
})
Nova:RegisterCharacter("Nugget", {
    Frames = { "(•ᴗ•)", "(-ᴗ-)" },
    Happy = "(^ᴗ^)",
    Lines = { "I'm a custom mascot!", "nugget time" },
})
Nova:AddCommand("Say hello", function() Nova:Say("hello from the palette!") end, "Custom")

--// ---------------- UI settings: Theme + Save managers (built in) ---------------- \\--
local Menu = Tabs.Settings:AddLeftGroupbox("Menu", "wrench")
Menu:AddLabel("Menu bind"):AddKeyPicker("MenuKeybind", { Default = "RightShift", NoUI = true, Text = "Menu keybind" })
Menu:AddButton({ Text = "Unload", Func = function() Library:Unload() end })
Library.ToggleKeybind = Options.MenuKeybind

ThemeManager:SetFolder("NovaHub")
SaveManager:SetFolder("NovaHub/configs")
SaveManager:IgnoreThemeSettings()
SaveManager:SetIgnoreIndexes({ "MenuKeybind" })
SaveManager:BuildConfigSection(Tabs.Settings)
ThemeManager:ApplyToTab(Tabs.Settings)  -- the theme list now includes all 16 Nova presets
SaveManager:LoadAutoloadConfig()

Library:OnUnload(function()
    print("Unloaded!")
end)
