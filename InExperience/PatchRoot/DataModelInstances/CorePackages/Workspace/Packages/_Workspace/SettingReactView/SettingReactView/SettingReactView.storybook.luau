-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local SettingReactView = script:FindFirstAncestor("SettingReactView")
local Parent = SettingReactView.Parent
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local FoundationModule = require(Parent.Foundation)
local FoundationProvider = FoundationModule.FoundationProvider
local Data = {
	Default = FoundationModule.Enums.ColorMode.Dark,
	Light = FoundationModule.Enums.ColorMode.Light,
	Dark = FoundationModule.Enums.ColorMode.Dark
}
local Config = {
	Default = "Desktop",
	Desktop = "Desktop",
	Console = "Console"
}

return {
	name = SettingReactView.Name,
	storyRoot = SettingReactView,
	roact = ReactModule,
	reactRoblox = ReactRobloxModule,
	mapStory = function(p1)
		-- upvalues: ReactModule (copy), FoundationProvider (copy), Data (copy), Config (copy)
		return function(p2)
			-- upvalues: ReactModule (upval), FoundationProvider (upval), Data (upval), Config (upval), p1 (copy)
			return ReactModule.createElement(FoundationProvider, {
				colorMode = p2 and Data[p2.theme] or Data.Default,
				device = p2 and Config[p2.platform] or "Desktop"
			}, ReactModule.createElement(p1, p2))
		end
	end
}