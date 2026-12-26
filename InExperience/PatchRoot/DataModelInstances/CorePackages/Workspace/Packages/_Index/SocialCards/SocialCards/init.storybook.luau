-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local SocialCards = script:FindFirstAncestor("SocialCards")
local Parent = SocialCards.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.Dev.ReactRoblox)
local AppStyleProvider = require(Parent.Dev.UIBlox).App.Style.AppStyleProvider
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
	name = SocialCards.Name,
	roact = ReactModule,
	reactRoblox = ReactRobloxModule,
	storyRoot = SocialCards,
	mapStory = function(p1)
		-- upvalues: Data (copy), ReactModule (copy), FoundationModule (copy), Config (copy), AppStyleProvider (copy)
		return function(p2)
			-- upvalues: Data (upval), ReactModule (upval), FoundationModule (upval), Config (upval), AppStyleProvider (upval), p1 (copy)
			local Entry = p2 and Data[p2.theme] or Data.Default
			
			return ReactModule.createElement(FoundationModule.FoundationProvider, {
				colorMode = Entry,
				device = p2 and Config[p2.platform] or "Desktop"
			}, {
				AppStyleProvider = ReactModule.createElement(AppStyleProvider, {
					style = { fontName = "Gotham", themeName = Entry.themeName }
				}, { Child = ReactModule.createElement(p1, p2) })
			})
		end
	end
}