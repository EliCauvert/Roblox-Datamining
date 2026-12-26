-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceControlBar").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local FoundationProvider = FoundationModule.FoundationProvider
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local Localization = require(Parent.Dev.AppLocales).Localization
local ColorMode = FoundationModule.Enums.ColorMode
local Device = FoundationModule.Enums.Device
local ReactRobloxModule = require(Parent.Dev.ReactRoblox)
local Data = { Light = ColorMode.Light, Dark = ColorMode.Dark }
local Data1 = { Console = Device.Console, Desktop = Device.Desktop }
local StyleTable = {
	Default = { themeName = "Dark", fontName = "Gotham" },
	Light = { themeName = "Light", fontName = "Gotham" },
	Dark = { themeName = "Dark", fontName = "Gotham" }
}

return {
	name = "AvatarExperienceControlBar",
	roact = ReactModule,
	reactRoblox = ReactRobloxModule,
	mapStory = function(p1)
		-- upvalues: Data (copy), ReactModule (copy), LocalizationProvider (copy), Localization (copy), FoundationProvider (copy), StyleTable (copy), Data1 (copy)
		return function(p2)
			-- upvalues: Data (upval), ReactModule (upval), LocalizationProvider (upval), Localization (upval), FoundationProvider (upval), StyleTable (upval), Data1 (upval), p1 (copy)
			return ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				AutomaticSize = Enum.AutomaticSize.Y,
				Size = UDim2.fromScale(1, 0)
			}, {
				UIPadding = ReactModule.createElement("UIPadding", {
					PaddingTop = UDim.new(0, 10),
					PaddingBottom = UDim.new(0, 10),
					PaddingLeft = UDim.new(0, 10),
					PaddingRight = UDim.new(0, 10)
				}),
				LocalizationProvider = ReactModule.createElement(LocalizationProvider, { localization = Localization.new("en-us") }, {
					FoundationProvider = ReactModule.createElement(FoundationProvider, {
						DONOTUSE_colorUpdate = true,
						styleTable = StyleTable,
						colorMode = Data[p2.theme],
						device = Data1[p2.platform],
						preferences = p2.settings
					}, { Child = ReactModule.createElement(p1, p2) })
				})
			})
		end
	end
}