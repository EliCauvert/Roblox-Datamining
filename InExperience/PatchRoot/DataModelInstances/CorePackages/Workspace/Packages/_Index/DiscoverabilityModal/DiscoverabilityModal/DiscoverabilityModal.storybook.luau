-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local DiscoverabilityModal = script:FindFirstAncestor("DiscoverabilityModal")
local Parent = DiscoverabilityModal.Parent
local DependenciesModule = require(DiscoverabilityModal.dependencies)
local Roact = DependenciesModule.Roact
local Dash = DependenciesModule.Dash
local UIBlox = DependenciesModule.UIBlox
local RobloxAppUIBloxConfigModule = require(Parent.Dev.RobloxAppUIBloxConfig)
local MockLocaleFunction = require(Parent.Dev.SocialTestHelpers).StoryHelpers.mockLocale
UIBlox.init(RobloxAppUIBloxConfigModule)
local AppStyleProvider = UIBlox.App.Style.AppStyleProvider
local Config = {
	Default = { themeName = "Light", fontName = "Gotham" },
	Light = { themeName = "Light", fontName = "Gotham" },
	Dark = { themeName = "Dark", fontName = "Gotham" }
}
local Config1 = { language = "en-us" }

return {
	name = "DiscoverabilityModal",
	storyRoot = DiscoverabilityModal,
	roact = Roact,
	mapDefinition = function(p1)
		-- upvalues: Dash (copy), Config1 (copy)
		return Dash.join(p1, { controls = Dash.join(Config1, p1.controls or {}) })
	end,
	mapStory = function(p1)
		-- upvalues: Roact (copy), AppStyleProvider (copy), Config (copy), MockLocaleFunction (copy)
		return function(p2)
			-- upvalues: Roact (upval), AppStyleProvider (upval), Config (upval), MockLocaleFunction (upval), p1 (copy)
			return Roact.createElement(AppStyleProvider, { style = p2 and Config[p2.theme] or Config.Default }, { Child = MockLocaleFunction(p1, p2) })
		end
	end
}