-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
require(Parent.UIBlox).init((require(Parent.Dev.RobloxAppUIBloxConfig)))
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local RoactRoduxModule = require(Parent.RoactRodux)
local RoduxModule = require(Parent.Rodux)
local CryoModule = require(Parent.Cryo)
local StyleModule = require(Parent.Style)
local ApolloClientModule = require(Parent.ApolloClient)
local FoundationModule = require(Parent.Foundation)
local MockLocaleFunction = require(Parent.Dev.SocialTestHelpers).StoryHelpers.mockLocale
local FoundationProvider = FoundationModule.FoundationProvider
local StyleProviderWithDefaultTheme = StyleModule.StyleProviderWithDefaultTheme
local DesignTokenProvider = require(Parent.Style).DesignTokenProvider
local MockApolloClientFunction = require(Parent.GraphQLServer).ApolloClientTestUtils.mockApolloClient
local ColorMode = FoundationModule.Enums.ColorMode
local Device = FoundationModule.Enums.Device
local UniversalAppPolicyModule = require(Parent.UniversalAppPolicy)
local Config = { language = "en-us" }
local Data = { Light = ColorMode.Light, Dark = ColorMode.Dark }
local Data1 = { Console = Device.Console, Desktop = Device.Desktop }

local function v19(State)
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
	name = "EditProfile",
	storyRoot = EditProfile,
	roact = ReactModule,
	reactRoblox = ReactRobloxModule,
	roactRodux = RoactRoduxModule,
	mapDefinition = function(p1)
		-- upvalues: CryoModule (copy), Config (copy)
		return CryoModule.Dictionary.join(p1, {
			controls = CryoModule.Dictionary.join(Config, p1.controls or {})
		})
	end,
	mapStory = function(p1)
		-- upvalues: Data (copy), ReactModule (copy), StyleProviderWithDefaultTheme (copy), RoactRoduxModule (copy), v19 (copy), UniversalAppPolicyModule (copy), ApolloClientModule (copy), MockApolloClientFunction (copy), FoundationProvider (copy), Data1 (copy), DesignTokenProvider (copy), MockLocaleFunction (copy)
		return function(p2)
			-- upvalues: Data (upval), ReactModule (upval), StyleProviderWithDefaultTheme (upval), RoactRoduxModule (upval), v19 (upval), UniversalAppPolicyModule (upval), ApolloClientModule (upval), MockApolloClientFunction (upval), FoundationProvider (upval), Data1 (upval), DesignTokenProvider (upval), MockLocaleFunction (upval), p1 (copy)
			return ReactModule.createElement(StyleProviderWithDefaultTheme, { withDarkTheme = true, withUiModeSupport = false }, {
				storeProvider = ReactModule.createElement(RoactRoduxModule.StoreProvider, { store = v19(p2.definition.state or {}) }, {
					policyProvider = ReactModule.createElement(UniversalAppPolicyModule.RoactAppPolicy.Provider, { policy = { UniversalAppPolicyModule.AppFeaturePolicies } }, {
						apolloClient = ReactModule.createElement(ApolloClientModule.ApolloProvider, { client = MockApolloClientFunction({}) }, {
							foundationProvider = ReactModule.createElement(FoundationProvider, {
								colorMode = Data[p2.theme],
								device = Data1[p2.platform],
								preferences = p2.settings
							}, {
								designTokenProvider = ReactModule.createElement(DesignTokenProvider, { tokenMappers = {} }, { Child = MockLocaleFunction(p1, p2) })
							})
						})
					})
				})
			})
		end
	end
}