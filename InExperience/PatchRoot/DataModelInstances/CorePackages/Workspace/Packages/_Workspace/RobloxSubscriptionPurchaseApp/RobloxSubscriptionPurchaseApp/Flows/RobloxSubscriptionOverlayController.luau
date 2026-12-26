-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.7ms ]]

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local LocalizationService = game:GetService("LocalizationService")
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local SignalsReactModule = require(Parent.SignalsReact)
local StyleModule = require(Parent.Style)
local RoactRoduxModule = require(Parent.RoactRodux)
local RoduxModule = require(Parent.Rodux)
local UseSelectedThemeFunction = require(Parent.RoactUtils).Hooks.useSelectedTheme
local StyleProviderWithDefaultTheme = StyleModule.StyleProviderWithDefaultTheme
local FoundationProvider = require(Parent.Foundation).FoundationProvider
local UIBloxModule = require(Parent.UIBlox)
local SelectionCursorProvider = UIBloxModule.App.SelectionImage.SelectionCursorProvider
local CursorProvider = UIBloxModule.App.SelectionCursor.CursorProvider
local Localization = require(Parent.AppLocales).Localization
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local ProviderContainer = require(Parent.RoactUtils).Components.ProviderContainer
local RobloxSubscriptionContainerModule = require(RobloxSubscriptionPurchaseApp.Components.RobloxSubscriptionContainer)
local RobloxSubscriptionStoreModule = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)
local FFlagSubscriptionPurchaseFollowsAppTheme = require(Parent.SharedFlags).FFlagSubscriptionPurchaseFollowsAppTheme
local FFlagAppClassicThemeGreenButtonColors = StyleModule.FFlagAppClassicThemeGreenButtonColors
local Callback: (() -> ())? = nil
local List = { RoduxModule.thunkMiddleware }

local function close()
	-- upvalues: Callback (ref)
	if Callback then
		Callback()
		Callback = nil
	end
end

local function ThemedOverlay(p1)
	-- upvalues: UseSelectedThemeFunction (copy), FFlagSubscriptionPurchaseFollowsAppTheme (copy), SignalsReactModule (copy), StyleModule (copy), ReactModule (copy), RoduxModule (copy), List (copy), RoactRoduxModule (copy), StyleProviderWithDefaultTheme (copy), LocalizationProvider (copy), Localization (copy), LocalizationService (copy), SelectionCursorProvider (copy), CursorProvider (copy), FFlagAppClassicThemeGreenButtonColors (copy), FoundationProvider (copy), ProviderContainer (copy), RobloxSubscriptionContainerModule (copy)
	local UseSelectedThemeResult = UseSelectedThemeFunction()
	local UseSignalStateResult = if FFlagSubscriptionPurchaseFollowsAppTheme then SignalsReactModule.useSignalState(StyleModule.AppFoundationThemeName.getAppFoundationThemeName) else nil
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: RoduxModule (upval), List (upval)
		return RoduxModule.Store.new(RoduxModule.combineReducers({}), nil, List)
	end, {})
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: RoactRoduxModule (upval), UseMemoResult (copy), StyleProviderWithDefaultTheme (upval), UseSelectedThemeResult (copy), LocalizationProvider (upval), Localization (upval), LocalizationService (upval), SelectionCursorProvider (upval), CursorProvider (upval)
		local List = {}
		table.insert(List, {
			class = RoactRoduxModule.StoreProvider,
			props = { store = UseMemoResult }
		})
		table.insert(List, {
			class = StyleProviderWithDefaultTheme,
			props = {
				withUiModeSupport = false,
				withDarkTheme = UseSelectedThemeResult ~= "light"
			}
		})
		table.insert(List, {
			class = LocalizationProvider,
			props = {
				localization = Localization.new(LocalizationService.RobloxLocaleId)
			}
		})
		table.insert(List, { class = SelectionCursorProvider, props = {} })
		table.insert(List, { class = CursorProvider, props = {} })
		
		return List
	end, { UseSelectedThemeResult, UseMemoResult })
	local Light: string = if UseSelectedThemeResult == "light" then "Light" else "Dark"
	
	return ReactModule.createElement(FoundationProvider, {
		colorMode = Light,
		themeName = UseSignalStateResult,
		tokenOverrides = if FFlagSubscriptionPurchaseFollowsAppTheme and FFlagAppClassicThemeGreenButtonColors then StyleModule.getClassicThemeTokenOverrides(UseSignalStateResult, Light) else nil
	}, {
		Providers = ReactModule.createElement(ProviderContainer, { providers = UseMemoResult1 }, {
			Sheet = ReactModule.createElement(RobloxSubscriptionContainerModule, {
				title = p1.params and p1.params.title or nil,
				message = p1.params and p1.params.message or nil,
				onClose = p1.onClose
			})
		})
	})
end

return {
	render = function(Params)
		-- upvalues: RobloxSubscriptionStoreModule (copy), ReactRobloxModule (copy), ReactModule (copy), ThemedOverlay (copy), close (copy), Callback (ref)
		local GetResult = RobloxSubscriptionStoreModule.get()
		GetResult.triggerUnmountUI()
		local RobloxSubscriptionPurchaseOverlay = Instance.new("Folder")
		RobloxSubscriptionPurchaseOverlay.Name = "RobloxSubscriptionPurchaseOverlay"
		RobloxSubscriptionPurchaseOverlay.Parent = game:GetService("CoreGui")
		local Root = ReactRobloxModule.createRoot(RobloxSubscriptionPurchaseOverlay)
		Root:render(ReactModule.createElement(ThemedOverlay, { params = Params, onClose = close }))
		
		local function cleanup()
			-- upvalues: Root (copy), RobloxSubscriptionPurchaseOverlay (copy)
			Root:unmount()
			RobloxSubscriptionPurchaseOverlay:Destroy()
		end
		
		Callback = cleanup
		GetResult.setOnUnmountUI(cleanup)
		
		return cleanup
	end,
	close = close
}