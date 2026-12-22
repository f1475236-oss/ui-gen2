-- Valen UI example — paste into your executor
local Lib = loadstring(game:HttpGet("https://raw.githubusercontent.com/f1475236-oss/Ui-by-valen_vct2/refs/heads/main/valen%20ui"))()

local Win = Lib:Window({
	Title = 'My Hub <font color="#6E6E78">/ example</font>',
	Folder = "MyHub",        -- configs are saved in this folder
	KeybindList = true,
	Tier = "Premium",        -- shown next to your name (false to hide)
})

------------------------------------------------ Main tab
local Main = Win:Tab("Main", "crosshair")

local aim = Main:Group("Aimbot", "left", "target")
local enabled = aim:Toggle({ Name = "Enabled", Flag = "aim_on", Keybind = { Default = "MouseButton2", Mode = "Hold" } })
aim:Toggle({ Name = "Team Check", Flag = "aim_team", Tip = "skip players on your team" })
aim:Dropdown({ Name = "Hit Part", Flag = "aim_part", Options = { "Head", "UpperTorso", "HumanoidRootPart" }, Default = "Head" })
aim:Slider({ Name = "Distance", Flag = "aim_dist", Min = 0, Max = 2000, Default = 500 })

local fov = Main:Group("FOV", "right", "radar")
fov:Toggle({ Name = "Show FOV", Flag = "fov_on", Color = { Flag = "fov_col", Default = Color3.fromRGB(255, 255, 255) } })
fov:Slider({ Name = "Size", Flag = "fov_size", Min = 10, Max = 500, Default = 100 })

-- react to changes from anywhere
enabled:OnChanged(function(v) print("aimbot", v) end)

------------------------------------------------ Misc tab
local Misc = Win:Tab("Misc", "sliders-horizontal")

local move = Misc:Group("Movement", "left", "footprints")
move:Toggle({ Name = "Speed", Flag = "speed_on", Keybind = { Default = "V" } })
move:Slider({ Name = "Speed Amount", Flag = "speed_val", Min = 16, Max = 200, Default = 16 })

local other = Misc:Group("Other", "right", "wrench")
other:Textbox({ Name = "Player", Placeholder = "name", Flag = "target_name" })
other:Button({ Name = "Rejoin", Confirm = true, Callback = function()
	game:GetService("TeleportService"):Teleport(game.PlaceId)
end })
other:Buttons({
	{ Name = "Copy ID", Icon = "copy", Callback = function() setclipboard(tostring(game.PlaceId)) Lib:Toast("copied place id", "copy") end },
	{ Name = "Reset", Icon = "refresh-cw", Callback = function() Lib.Items.speed_val:Set(16) end },
})

-- lock a feature (greyed out with a lock icon)
local premium = other:Toggle({ Name = "Premium Feature", Flag = "prem" })
premium:SetLocked(true, "Premium only")

------------------------------------------------ extras
Win:EspPreview({ BoxFlag = "esp_box", AimFlag = "aim_on", AimPartFlag = "aim_part", FovFlag = "fov_on", FovSizeFlag = "fov_size", FovColorFlag = "fov_col" })
Win:CharacterStatus()
Win:SettingsTab()        -- menu key, theme colour, configs, auto save, unload

------------------------------------------------ your logic
-- every flag is in Lib.Flags
game:GetService("RunService").Heartbeat:Connect(function()
	if Lib.Unloaded then return end
	local hum = game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
	if hum and Lib.Flags.speed_on then hum.WalkSpeed = Lib.Flags.speed_val end
end)

Lib.OnUnload = function()
	local hum = game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
	if hum then hum.WalkSpeed = 16 end
end
