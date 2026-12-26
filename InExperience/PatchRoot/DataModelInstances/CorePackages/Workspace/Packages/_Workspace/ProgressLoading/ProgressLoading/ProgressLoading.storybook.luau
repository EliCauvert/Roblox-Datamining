-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local Parent = ProgressLoading.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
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
	name = "ProgressLoading",
	storyRoot = ProgressLoading,
	roact = ReactModule,
	reactRoblox = ReactRobloxModule,
	mapStory = function(p1)
		-- upvalues: ReactModule (copy), FoundationProvider (copy), Data (copy), Config (copy)
		return function(p2)
			-- upvalues: ReactModule (upval), FoundationProvider (upval), Data (upval), Config (upval), p1 (copy)
			return ReactModule.createElement(FoundationProvider, {
				colorMode = p2 and Data[p2.theme] or Data.Default,
				device = p2 and Config[p2.platform] or "Desktop"
			}, { Story = ReactModule.createElement(p1, p2) })
		end
	end
}