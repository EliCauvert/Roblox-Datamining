-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local RoactRoduxModule = require(Parent.RoactRodux)
local RoduxModule = require(Parent.Rodux)
local StyleModule = require(Parent.Style)
local FoundationModule = require(Parent.Foundation)
local RoactNavigationModule = require(Parent.RoactNavigation)
local FoundationProvider = FoundationModule.FoundationProvider
local StyleProviderWithDefaultTheme = StyleModule.StyleProviderWithDefaultTheme
local DesignTokenProvider = StyleModule.DesignTokenProvider
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local ColorMode = FoundationModule.Enums.ColorMode
local Data = { Light = ColorMode.Light, Dark = ColorMode.Dark }
local Localization = {
	Format = function(_, p1)
		return p1:match("[^%.]+$") or p1
	end,
	GetLocale = function(): string
		return "en-us"
	end,
	changed = {
		connect = function(_, _)
			return { disconnect = function() end }
		end
	}
}

local function createStore(_)
	-- upvalues: RoduxModule (copy)
	return RoduxModule.Store.new(function()
		return {
			ScreenSize = Vector2.new(600, 600),
			TopBar = { topBarHeight = 100 },
			GlobalGuiInset = { left = 0, top = 0, right = 0, bottom = 34 }
		}
	end, {}, { RoduxModule.thunkMiddleware })
end

local function mockNavigation(Child)
	-- upvalues: ReactModule (copy), RoactNavigationModule (copy)
	return ReactModule.createElement(RoactNavigationModule.Provider, {
		value = {
			state = { routeName = "appPage" },
			isFocused = function(): boolean
				return true
			end,
			addListener = function()
				return { remove = function() end }
			end,
			getParam = function(_, p1)
				return p1
			end,
			navigate = function() end
		}
	}, { Child = Child })
end

return {
	name = "UserList",
	storyRoot = UserList,
	roact = ReactModule,
	reactRoblox = ReactRobloxModule,
	mapStory = function(Callback)
		-- upvalues: ReactModule (copy), LocalizationProvider (copy), Localization (copy), FoundationProvider (copy), Data (copy), ColorMode (copy), StyleProviderWithDefaultTheme (copy), RoactRoduxModule (copy), createStore (copy), mockNavigation (copy), DesignTokenProvider (copy)
		return function(p1)
			-- upvalues: ReactModule (upval), LocalizationProvider (upval), Localization (upval), FoundationProvider (upval), Data (upval), ColorMode (upval), StyleProviderWithDefaultTheme (upval), RoactRoduxModule (upval), createStore (upval), mockNavigation (upval), DesignTokenProvider (upval), Callback (copy)
			return ReactModule.createElement(LocalizationProvider, { localization = Localization }, {
				FoundationProvider = ReactModule.createElement(FoundationProvider, { colorMode = Data[p1.theme] or ColorMode.Light }, {
					StyleProvider = ReactModule.createElement(StyleProviderWithDefaultTheme, { withDarkTheme = true, withUiModeSupport = false }, {
						ReactModule.createElement(RoactRoduxModule.StoreProvider, { store = createStore(nil) }, {
							navigationProvider = mockNavigation(ReactModule.createElement(DesignTokenProvider, { tokenMappers = {} }, { Child = Callback(p1) }))
						})
					})
				})
			})
		end
	end
}