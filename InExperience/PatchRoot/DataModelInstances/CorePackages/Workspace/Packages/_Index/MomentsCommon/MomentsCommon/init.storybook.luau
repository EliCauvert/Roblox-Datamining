-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.Dev.ReactRoblox)
local Data = {
	Default = FoundationModule.Enums.ColorMode.Dark,
	Light = FoundationModule.Enums.ColorMode.Light,
	Dark = FoundationModule.Enums.ColorMode.Dark
}

return {
	name = MomentsCommon.Name,
	roact = ReactModule,
	reactRoblox = ReactRobloxModule,
	storyRoot = MomentsCommon,
	mapStory = function(p1)
		-- upvalues: Data (copy), ReactModule (copy), FoundationModule (copy)
		return function(p2)
			-- upvalues: Data (upval), ReactModule (upval), FoundationModule (upval), p1 (copy)
			return ReactModule.createElement(FoundationModule.FoundationProvider, { colorMode = p2 and Data[p2.theme] or Data.Default }, { Child = ReactModule.createElement(p1, p2) })
		end
	end
}