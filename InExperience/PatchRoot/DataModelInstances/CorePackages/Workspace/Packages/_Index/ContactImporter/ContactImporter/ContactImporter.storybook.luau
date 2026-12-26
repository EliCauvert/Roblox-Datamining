-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent
local UIBloxModule = require(Parent1.UIBlox)
UIBloxModule.init(require(Parent1.Dev.RobloxAppUIBloxConfig))
local DependenciesModule = require(Parent.dependencies)
local Roact = DependenciesModule.Roact
local Llama = DependenciesModule.llama
local MockLocaleFunction = require(Parent1.Dev.SocialTestHelpers).StoryHelpers.mockLocale
local AppStyleProvider = UIBloxModule.App.Style.AppStyleProvider
Roact.setGlobalConfig({ propValidation = true, elementTracing = true })
local Config = {
	Default = { themeName = "Light", fontName = "Gotham" },
	Light = { themeName = "Light", fontName = "Gotham" },
	Dark = { themeName = "Dark", fontName = "Gotham" }
}
local Config1 = { language = "en-us" }

return {
	name = "ContactImporter",
	storyRoot = Parent,
	roact = Roact,
	mapDefinition = function(p1)
		-- upvalues: Llama (copy), Config1 (copy)
		return Llama.Dictionary.join(p1, {
			controls = Llama.Dictionary.join(Config1, p1.controls or {})
		})
	end,
	mapStory = function(p1)
		-- upvalues: Roact (copy), AppStyleProvider (copy), Config (copy), MockLocaleFunction (copy)
		return function(p2)
			-- upvalues: Roact (upval), AppStyleProvider (upval), Config (upval), MockLocaleFunction (upval), p1 (copy)
			return Roact.createElement(AppStyleProvider, { style = p2 and Config[p2.theme] or Config.Default }, { Child = MockLocaleFunction(p1, p2) })
		end
	end
}