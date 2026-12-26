-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local FriendsMenu = script:FindFirstAncestor("FriendsMenu")
local Parent = FriendsMenu.Parent
local UIBloxModule = require(Parent.UIBlox)
UIBloxModule.init(require(Parent.Dev.RobloxAppUIBloxConfig))
local MockLocaleFunction = require(Parent.Dev.SocialTestHelpers).StoryHelpers.mockLocale
local CryoModule = require(Parent.Cryo)
local RoactModule = require(Parent.Dev.Roact)
local AppStyleProvider = UIBloxModule.App.Style.AppStyleProvider
local Config = {
	Default = { themeName = "Light", fontName = "Gotham" },
	Light = { themeName = "Light", fontName = "Gotham" },
	Dark = { themeName = "Dark", fontName = "Gotham" }
}
local Config1 = { language = "en-us" }

return {
	name = "FriendsMenu",
	storyRoot = FriendsMenu,
	roact = RoactModule,
	mapDefinition = function(p1)
		-- upvalues: CryoModule (copy), Config1 (copy)
		return CryoModule.Dictionary.join(p1, {
			controls = CryoModule.Dictionary.join(Config1, p1.controls or {})
		})
	end,
	mapStory = function(p1)
		-- upvalues: RoactModule (copy), AppStyleProvider (copy), Config (copy), MockLocaleFunction (copy)
		return function(p2)
			-- upvalues: RoactModule (upval), AppStyleProvider (upval), Config (upval), MockLocaleFunction (upval), p1 (copy)
			return RoactModule.createElement(AppStyleProvider, { style = p2 and Config[p2.theme] or Config.Default }, { Child = MockLocaleFunction(p1, p2) })
		end
	end
}