-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local PlayerContextualMenu = script:FindFirstAncestor("PlayerContextualMenu")
local Parent = PlayerContextualMenu.Parent
local DashModule = require(Parent.Dash)
local RoactModule = require(Parent.Dev.Roact)
local SocialTestHelpersModule = require(Parent.Dev.SocialTestHelpers)
local UIBloxModule = require(Parent.UIBlox)
local RobloxAppUIBloxConfigModule = require(Parent.Dev.RobloxAppUIBloxConfig)
local MockLocaleFunction = SocialTestHelpersModule.StoryHelpers.mockLocale
UIBloxModule.init(RobloxAppUIBloxConfigModule)
local AppStyleProvider = UIBloxModule.App.Style.AppStyleProvider
RoactModule.setGlobalConfig({ elementTracing = true })
local Config = {
	Default = { themeName = "Light", fontName = "Gotham" },
	Light = { themeName = "Light", fontName = "Gotham" },
	Dark = { themeName = "Dark", fontName = "Gotham" }
}
local Config1 = { language = "en-us" }

return {
	name = "PlayerContextualMenu",
	storyRoot = PlayerContextualMenu,
	roact = RoactModule,
	mapDefinition = function(p1)
		-- upvalues: DashModule (copy), Config1 (copy)
		return DashModule.join(p1, { controls = DashModule.join(Config1, p1.controls) })
	end,
	mapStory = function(p1)
		-- upvalues: RoactModule (copy), AppStyleProvider (copy), Config (copy), MockLocaleFunction (copy)
		return function(p2)
			-- upvalues: RoactModule (upval), AppStyleProvider (upval), Config (upval), MockLocaleFunction (upval), p1 (copy)
			return RoactModule.createElement(AppStyleProvider, { style = p2 and Config[p2.theme] or Config.Default }, { Child = MockLocaleFunction(p1, p2) })
		end
	end
}