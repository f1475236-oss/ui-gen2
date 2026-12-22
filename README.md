# Valen UI

Dark, smooth Roblox UI library for script hubs. Made by **valen_vct**.

```lua
local Lib = loadstring(game:HttpGet("https://raw.githubusercontent.com/f1475236-oss/Ui-by-valen_vct2/refs/heads/main/valen%20ui"))()
```

A full working script is in [`example.lua`](example.lua).

---

## Window

```lua
local Win = Lib:Window({
	Title = "My Hub",        -- rich text allowed
	Folder = "MyHub",        -- where configs are saved
	Key = "RightControl",    -- menu key (default RightControl)
	KeybindList = true,      -- show the keybind list
	Tier = "Premium",        -- name tag next to your avatar, false to hide
	Logo = "rbxassetid://…", -- optional, your own logo
	Size = Vector2.new(600, 600),
})
```

## Tabs and groups

```lua
local Tab = Win:Tab("Main", "crosshair")              -- name, icon
local G = Tab:Group("Aimbot", "left", "target")        -- name, "left"/"right", icon
```

## Elements

```lua
G:Toggle({ Name = "Enabled", Flag = "aim", Default = false, Tip = "help text",
	Keybind = { Default = "E", Mode = "Toggle" },          -- Toggle / Hold / Always
	Color = { Flag = "aim_col", Default = Color3.new(1, 1, 1) },
	Callback = function(v) end })

G:Slider({ Name = "FOV", Flag = "fov", Min = 0, Max = 500, Default = 100, Decimals = 0, Suffix = "", Callback = function(v) end })
G:Dropdown({ Name = "Part", Flag = "part", Options = { "Head", "Torso" }, Default = "Head", Multi = false, Callback = function(v) end })
G:Textbox({ Name = "Name", Flag = "name", Placeholder = "…", Callback = function(text, enter) end })
G:Button({ Name = "Rejoin", Confirm = true, Callback = function() end })      -- Confirm = click twice
G:Buttons({ { Name = "A", Icon = "plus", Callback = fn }, { Name = "B", Callback = fn } })
G:Keybind({ Name = "Panic", Flag = "panic", Default = "P", Callback = function(active) end })
G:Colorpicker({ Name = "Color", Flag = "col", Default = Color3.new(1, 0, 0), Callback = function(c) end })
G:Label("some text")
```

Right-click any keybind to choose **Toggle / Hold / Always / Clear**.

## Same API on every element

```lua
local t = G:Toggle({ Name = "Speed", Flag = "speed" })
t:Set(true)
t:Get()
t:OnChanged(function(v) end)
t:SetVisible(false)
t:SetLocked(true, "Premium only")   -- greyed out with a lock, can't be changed
```

Every flag is also readable from `Lib.Flags.flagname`, and every element from `Lib.Items.flagname`.

## Extras

```lua
Win:SettingsTab()                 -- menu key, watermark, blur, UI scale, theme colour, configs, auto save, unload
Win:EspPreview({ BoxFlag = "esp_box", AimFlag = "aim", AimPartFlag = "part", FovFlag = "fov_on", FovSizeFlag = "fov" })
Win:CharacterStatus()             -- key, executor and the features you have on
Win:Explorer()                    -- game explorer

Lib:Toast("saved", "check")       -- small notification
Lib:SetAccent(Color3.fromRGB(242, 180, 205))
Lib.OnUnload = function() end     -- clean up your script
Lib:Unload()                      -- turns every toggle off and removes the UI
```

Configs save to `Folder/configs`. Auto Save is on by default and loads your last session when the script runs again.

## Credits

UI by **valen_vct**. Please keep the credit.
