-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local LoggerModule = require(FriendsLanding.Logger)
local DependenciesModule = require(FriendsLanding.dependencies)
local AppStyleProvider = DependenciesModule.UIBlox.App.Style.AppStyleProvider
local Roact = DependenciesModule.Roact
local UniversalAppPolicy = DependenciesModule.UniversalAppPolicy
local Llama = DependenciesModule.llama
local Parent = FriendsLanding.Parent
local MockLocaleFunction = require(Parent.Dev.SocialTestHelpers).StoryHelpers.mockLocale
local FoundationModule = require(Parent.Foundation)
local FoundationProvider = FoundationModule.FoundationProvider
local ColorMode = FoundationModule.Enums.ColorMode
local NewResult = DependenciesModule.Lumberyak.Logger.new()
NewResult:addSink({
	maxLevel = NewResult.Levels.fromString("info"),
	log = function(_, p1, _)
		print(p1)
	end
})
LoggerModule:setParent(NewResult)
local Config = {
	Default = { themeName = "Light", fontName = "Gotham" },
	Light = { themeName = "Light", fontName = "Gotham" },
	Dark = { themeName = "Dark", fontName = "Gotham" }
}
local Data = { Light = ColorMode.Light, Dark = ColorMode.Dark }
local Config1 = { language = "en-us" }

return {
	mapDefinition = function(p1)
		-- upvalues: Llama (copy), Config1 (copy)
		return Llama.Dictionary.join(p1, {
			controls = Llama.Dictionary.join(Config1, p1.controls or {})
		})
	end,
	roact = Roact,
	mapStory = function(p1)
		-- upvalues: Config (copy), Roact (copy), FoundationProvider (copy), Data (copy), AppStyleProvider (copy), UniversalAppPolicy (copy), MockLocaleFunction (copy)
		return function(p2)
			-- upvalues: Config (upval), Roact (upval), FoundationProvider (upval), Data (upval), AppStyleProvider (upval), UniversalAppPolicy (upval), MockLocaleFunction (upval), p1 (copy)
			local Setting = p2 and Config[p2.theme] or Config.Default
			
			return Roact.createElement(FoundationProvider, { colorMode = Data[Setting.themeName] }, {
				AppStyle = Roact.createElement(AppStyleProvider, { style = Setting }, {
					Roact.createElement(UniversalAppPolicy.Provider, {
						policy = {
							function()
								-- upvalues: p2 (copy)
								return {
									getShowDisplayName = function()
										-- upvalues: p2 (upval)
										return p2.controls.getShowDisplayName
									end
								}
							end
						}
					}, { Child = MockLocaleFunction(p1, p2) })
				})
			})
		end
	end
}