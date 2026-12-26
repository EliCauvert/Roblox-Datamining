-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local AppHeaderBar = script:FindFirstAncestor("AppHeaderBar")
local Parent = AppHeaderBar.Parent
local RoactCompatModule = require(Parent.Dev.RoactCompat)
local ReactModule = require(Parent.React)
local RobloxAppUIBloxConfigModule = require(Parent.Dev.RobloxAppUIBloxConfig)
local UIBloxModule = require(Parent.UIBlox)
UIBloxModule.init(RobloxAppUIBloxConfigModule)
local ColorMode = require(Parent.Foundation).Enums.ColorMode
local AppStyleProvider = UIBloxModule.App.Style.AppStyleProvider
local Constants = UIBloxModule.App.Style.Constants
local Light = ColorMode.Light
local Dark = ColorMode.Dark
local Gotham = Constants.FontName.Gotham
RoactCompatModule.setGlobalConfig({ elementTracing = true })
local Data = {
	Default = { themeName = Light, fontName = Gotham },
	Light = { themeName = Light, fontName = Gotham },
	Dark = { themeName = Dark, fontName = Gotham }
}
local Data1 = {
	Console = Constants.DeviceType.Console,
	Desktop = Constants.DeviceType.Desktop
}

return {
	name = "AppHeaderBar",
	storyRoots = { AppHeaderBar },
	roact = RoactCompatModule,
	mapStory = function(p1)
		-- upvalues: Data (copy), ReactModule (copy), AppStyleProvider (copy), Data1 (copy)
		return function(p2)
			-- upvalues: Data (upval), ReactModule (upval), AppStyleProvider (upval), Data1 (upval), p1 (copy)
			local Entry = Data[p2.theme]
			
			return ReactModule.createElement(AppStyleProvider, {
				style = {
					themeName = Entry.themeName,
					fontName = Entry.fontName,
					deviceType = Data1[p2.platform],
					settings = p2.settings
				}
			}, { Child = ReactModule.createElement(p1, p2) })
		end
	end
}