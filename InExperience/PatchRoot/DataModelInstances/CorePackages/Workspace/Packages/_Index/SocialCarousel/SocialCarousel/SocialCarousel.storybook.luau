-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local RoactModule = require(Parent.Dev.Roact)
local RoactRoduxModule = require(Parent.RoactRodux)
local RoduxModule = require(Parent.Rodux)
local UIBloxModule = require(Parent.UIBlox)
local CryoModule = require(Parent.Cryo)
local StyleModule = require(Parent.Style)
local ApolloClientModule = require(Parent.ApolloClient)
local FoundationModule = require(Parent.Foundation)
local RoactNavigationModule = require(Parent.RoactNavigation)
local MockLocaleFunction = require(Parent.Dev.SocialTestHelpers).StoryHelpers.mockLocale
local RobloxAppUIBloxConfigModule = require(Parent.Dev.RobloxAppUIBloxConfig)
local UniversalAppPolicy = require(Parent.UniversalAppPolicy).UniversalAppPolicy
UIBloxModule.init(RobloxAppUIBloxConfigModule)
local FoundationProvider = FoundationModule.FoundationProvider
local StyleProviderWithDefaultTheme = StyleModule.StyleProviderWithDefaultTheme
local DesignTokenProvider = require(Parent.Style).DesignTokenProvider
local MockApolloClientFunction = require(Parent.GraphQLServer).ApolloClientTestUtils.mockApolloClient
local ColorMode = FoundationModule.Enums.ColorMode
local Device = FoundationModule.Enums.Device
RoactModule.setGlobalConfig({ elementTracing = true })
local Config = { language = "en-us" }
local Data = { Light = ColorMode.Light, Dark = ColorMode.Dark }
local Data1 = { Console = Device.Console, Desktop = Device.Desktop }

local function v21(State)
	-- upvalues: RoduxModule (copy), CryoModule (copy)
	return RoduxModule.Store.new(function()
		-- upvalues: CryoModule (upval), State (copy)
		return CryoModule.Dictionary.join(State, {
			ScreenSize = Vector2.new(600, 600),
			TopBar = { topBarHeight = 0 },
			GlobalGuiInset = { left = 0, top = 0, right = 0, bottom = 0 }
		})
	end, {}, { RoduxModule.thunkMiddleware })
end

return {
	name = "SocialCarousel",
	storyRoot = SocialCarousel,
	roact = RoactModule,
	roactRodux = RoactRoduxModule,
	mapDefinition = function(p1)
		-- upvalues: CryoModule (copy), Config (copy)
		return CryoModule.Dictionary.join(p1, {
			controls = CryoModule.Dictionary.join(Config, p1.controls or {})
		})
	end,
	mapStory = function(p1)
		-- upvalues: Data (copy), RoactModule (copy), StyleProviderWithDefaultTheme (copy), UniversalAppPolicy (copy), RoactNavigationModule (copy), RoactRoduxModule (copy), v21 (copy), ApolloClientModule (copy), MockApolloClientFunction (copy), FoundationProvider (copy), Data1 (copy), DesignTokenProvider (copy), MockLocaleFunction (copy)
		return function(p2)
			-- upvalues: Data (upval), RoactModule (upval), StyleProviderWithDefaultTheme (upval), UniversalAppPolicy (upval), RoactNavigationModule (upval), RoactRoduxModule (upval), v21 (upval), ApolloClientModule (upval), MockApolloClientFunction (upval), FoundationProvider (upval), Data1 (upval), DesignTokenProvider (upval), MockLocaleFunction (upval), p1 (copy)
			return RoactModule.createElement(StyleProviderWithDefaultTheme, { withDarkTheme = true, withUiModeSupport = false }, {
				RoactModule.createElement(UniversalAppPolicy.Provider, {
					policy = {
						function()
							return {
								useGridPageLayout = function(): boolean
									return true
								end
							}
						end
					}
				}, {
					navigationProvider = RoactModule.createElement(RoactNavigationModule.Provider, {
						value = {
							state = { routeName = "appPage" },
							isFocused = function(): boolean
								return false
							end,
							addListener = function()
								return { remove = function() end }
							end,
							getParam = function(_, p3)
								return p3
							end,
							navigate = function() end
						}
					}, {
						storeProvider = RoactModule.createElement(RoactRoduxModule.StoreProvider, { store = v21(p2.definition.state or {}) }, {
							apolloClient = RoactModule.createElement(ApolloClientModule.ApolloProvider, { client = MockApolloClientFunction({}) }, {
								foundationProvider = RoactModule.createElement(FoundationProvider, {
									colorMode = Data[p2.theme],
									device = Data1[p2.platform],
									preferences = p2.settings
								}, {
									designTokenProvider = RoactModule.createElement(DesignTokenProvider, { tokenMappers = {} }, { Child = MockLocaleFunction(p1, p2) })
								})
							})
						})
					})
				})
			})
		end
	end
}