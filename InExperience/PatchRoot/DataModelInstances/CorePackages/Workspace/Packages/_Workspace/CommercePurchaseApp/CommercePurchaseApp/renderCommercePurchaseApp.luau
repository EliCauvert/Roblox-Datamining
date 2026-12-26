-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local CoreGui = game:GetService("CoreGui")
local LocalizationService = game:GetService("LocalizationService")
local CommercePurchaseApp = script:FindFirstAncestor("CommercePurchaseApp")
local Parent = CommercePurchaseApp.Parent
local RoduxModule = require(Parent.Rodux)
local ReactRobloxModule = require(Parent.ReactRoblox)
local RoactRoduxModule = require(Parent.RoactRodux)
local ReactModule = require(Parent.React)
local HttpRequestModule = require(Parent.HttpRequest)
local DesignTokenProvider = require(Parent.Style).DesignTokenProvider
local AppStyleProvider = require(Parent.Style).AppStyleProvider
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local Localization = require(Parent.InExperienceLocales).Localization
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local Provider = require(Parent.FocusNavigationUtils).FocusNavigableSurfaceRegistry.Provider
local UIBloxModule = require(Parent.UIBlox)
local SelectionCursorProvider = UIBloxModule.App.SelectionImage.SelectionCursorProvider
local CursorProvider = UIBloxModule.App.SelectionCursor.CursorProvider
local CommercePurchaseAppModule = require(CommercePurchaseApp.CommercePurchaseApp)
local CommercePurchaseReducerModule = require(CommercePurchaseApp.Store.Reducers.CommercePurchaseReducer)
local NetworkContext = require(Parent.EconomyCommonCoreScriptHooks).NetworkContext
local Style = { themeName = "dark", fontName = "gotham" }

local function createFocusNavigationService()
	-- upvalues: ReactFocusNavigationModule (copy)
	return ReactFocusNavigationModule.FocusNavigationService.new(ReactFocusNavigationModule.EngineInterface.CoreGui)
end

local function createNetworkImpl()
	-- upvalues: HttpRequestModule (copy)
	return HttpRequestModule.config({
		requestFunction = function(p1, p2, p3)
			-- upvalues: HttpRequestModule (upval)
			return (HttpRequestModule.requestFunctions.HttpRbxApi(p1, p2, p3))
		end,
		maxRetryCount = game:DefineFastInt("CommercePurchaseMaxHttpRequestRetries", 2),
		maxWaitTime = game:DefineFastInt("CommercePurchaseMaxHttpRequestWaitTime", 1)
	})
end

local function createStore()
	-- upvalues: RoduxModule (copy), CommercePurchaseReducerModule (copy)
	return RoduxModule.Store.new(CommercePurchaseReducerModule, nil, { RoduxModule.makeThunkMiddleware() })
end

return function()
	-- upvalues: CoreGui (copy), RoduxModule (copy), CommercePurchaseReducerModule (copy), createNetworkImpl (copy), ReactFocusNavigationModule (copy), ReactModule (copy), LocalizationProvider (copy), Localization (copy), LocalizationService (copy), AppStyleProvider (copy), Style (copy), NetworkContext (copy), RoactRoduxModule (copy), DesignTokenProvider (copy), SelectionCursorProvider (copy), CursorProvider (copy), Provider (copy), CommercePurchaseAppModule (copy), ReactRobloxModule (copy)
	local CommercePurchaseApp = Instance.new("Folder")
	CommercePurchaseApp.Name = "CommercePurchaseApp"
	CommercePurchaseApp.Parent = CoreGui
	local NewResult = RoduxModule.Store.new(CommercePurchaseReducerModule, nil, { RoduxModule.makeThunkMiddleware() })
	local NetworkImpl = createNetworkImpl()
	local NewResult1 = ReactFocusNavigationModule.FocusNavigationService.new(ReactFocusNavigationModule.EngineInterface.CoreGui)
	local Element = ReactModule.createElement(LocalizationProvider, {
		localization = Localization.new(LocalizationService.RobloxLocaleId)
	}, {
		ReactModule.createElement(AppStyleProvider, { style = Style }, {
			NetworkProvider = ReactModule.createElement(NetworkContext.Provider, { value = NetworkImpl }, {
				StoreProvider = ReactModule.createElement(RoactRoduxModule.StoreProvider, { store = NewResult }, {
					DesignTokenProvider = ReactModule.createElement(DesignTokenProvider, { tokenMappers = {} }, {
						CursorProvider = ReactModule.createElement(SelectionCursorProvider, {}, {
							NewCursorProvider = ReactModule.createElement(CursorProvider, {}, {
								FocusNavigationProvider = ReactModule.createElement(ReactFocusNavigationModule.FocusNavigationContext.Provider, { value = NewResult1 }, {
									FocusNavigationRegistryProvider = ReactModule.createElement(Provider, nil, {
										CommercePurchaseApp = ReactModule.createElement(CommercePurchaseAppModule)
									})
								})
							})
						})
					})
				})
			})
		})
	})
	local Root = ReactRobloxModule.createRoot(CommercePurchaseApp)
	Root:render(Element)
	
	return Root
end