-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local FlyoutSidePanel = script:FindFirstAncestor("FlyoutSidePanel")
local Parent = FlyoutSidePanel.Parent
local ReactModule = require(Parent.React)
local UseAppPolicyFunction = require(Parent.UniversalAppPolicy).useAppPolicy
local RoactUtilsModule = require(Parent.RoactUtils)
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateDownFunction = require(Parent.NavigationRodux).Thunks.NavigateDown
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagSignalsNavP3Dispatch = SharedFlagsModule.FFlagSignalsNavP3Dispatch
local FFlagEnableArgus = SharedFlagsModule.FFlagEnableArgus
local FFlagFlyoutFilterWebViewsAndBrowserLinks = SharedFlagsModule.FFlagFlyoutFilterWebViewsAndBrowserLinks
local FFlagEnableGroupSidebarSdui = SharedFlagsModule.FFlagEnableGroupSidebarSdui
local FFlagFlyoutResolveItemContextOnActivationModule = require(FlyoutSidePanel.Flags.FFlagFlyoutResolveItemContextOnActivation)
local NavigationCommands = if FFlagSignalsNavP3Dispatch then require(Parent.RobloxAppNavigation).NavigationCommands else nil
local LinkingProtocolModule = require(Parent.LinkingProtocol)
local DeepLinkSource = LinkingProtocolModule.Enums.DeepLinkSource
local Default = LinkingProtocolModule.LinkingProtocol.default
local UseRoactServiceFunction = require(Parent.RobloxAppHooks).useRoactService
local AppEventIngestService = require(Parent.RoactServiceTags).AppEventIngestService
local FlyoutContentSettingsModule = require(script.Parent.Parent.Config.FlyoutContentSettings)
local FlyoutAnalyticsModule = require(script.Parent.Parent.Analytics.FlyoutAnalytics)
local FlyoutGiftCardSourceParam = game:DefineFastString("FlyoutGiftCardSourceParam", "flyout-side-panel")

return function(p1, Callback, p2)
	-- upvalues: UseDispatchFunction (copy), UseNavigationFunction (copy), UseSelectorFunction (copy), UseAppPolicyFunction (copy), UseRoactServiceFunction (copy), AppEventIngestService (copy), ReactModule (copy), FFlagFlyoutResolveItemContextOnActivationModule (copy), AppPage (copy), FFlagEnableArgus (copy), FFlagSignalsNavP3Dispatch (copy), NavigationCommands (copy), NavigateDownFunction (copy), FFlagEnableGroupSidebarSdui (copy), Default (copy), DeepLinkSource (copy), FlyoutContentSettingsModule (copy), FlyoutGiftCardSourceParam (copy), FFlagFlyoutFilterWebViewsAndBrowserLinks (copy), FlyoutAnalyticsModule (copy)
	local UseDispatchResult = UseDispatchFunction()
	local UseNavigationResult = UseNavigationFunction()
	local UseSelectorResult = UseSelectorFunction(function(p3)
		return p3.LocalUserId
	end)
	local UseAppPolicyResult = UseAppPolicyFunction(function(p3)
		return p3.getGiftCardSourceRefOverride()
	end)
	local UseAppPolicyResult1 = UseAppPolicyFunction(function(p3)
		return p3
	end)
	local UseRoactServiceResult = UseRoactServiceFunction(AppEventIngestService)
	
	return ReactModule.useCallback(function()
		-- upvalues: Callback (copy), FFlagFlyoutResolveItemContextOnActivationModule (upval), p1 (copy), AppPage (upval), UseNavigationResult (copy), FFlagEnableArgus (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), UseDispatchResult (copy), NavigateDownFunction (upval), FFlagEnableGroupSidebarSdui (upval), Default (upval), DeepLinkSource (upval), FlyoutContentSettingsModule (upval), UseSelectorResult (copy), UseAppPolicyResult (copy), FlyoutGiftCardSourceParam (upval), p2 (copy), UseAppPolicyResult1 (copy), FFlagFlyoutFilterWebViewsAndBrowserLinks (upval), FlyoutAnalyticsModule (upval), UseRoactServiceResult (copy)
		Callback()
		local Url = nil
		local Context = if FFlagFlyoutResolveItemContextOnActivationModule and p1.getContext then p1.getContext() else p1.context
		
		if Context then
			if Context.url then
				Url = Context.url
			elseif Context.appPage then
				local AppPage1 = Context.appPage
				
				if AppPage1 == AppPage.CoHubMyConnections then
					UseNavigationResult.navigate(AppPage1)
				elseif FFlagEnableArgus and AppPage1 == AppPage.Moments then
					local Data = { source = "flyout_menu", name = AppPage.MomentsImmersive }
					
					if FFlagSignalsNavP3Dispatch then
						NavigationCommands.down(NavigationCommands.fromLegacyPage(Data))
					else
						UseDispatchResult(NavigateDownFunction(Data))
					end
				elseif AppPage1 == AppPage.Moments then
					UseNavigationResult.navigate(AppPage1, { source = "flyout_menu" })
				else
					local Data = {
						name = AppPage1,
						extraProps = if FFlagEnableGroupSidebarSdui then Context.extraProps else nil
					}
					
					if FFlagSignalsNavP3Dispatch then
						NavigationCommands.down(NavigationCommands.fromLegacyPage(Data))
					else
						UseDispatchResult(NavigateDownFunction(Data))
					end
				end
			elseif Context.appUri then
				local AppUri = Context.appUri
				Default:isURLRegistered(AppUri):andThen(function(Result)
					-- upvalues: Default (upval), AppUri (copy), DeepLinkSource (upval)
					if Result then
						if Default:isInternalDlicEnabled() then
							Default:detectDeeplinkIntent((Default:createInternalDlic(AppUri, DeepLinkSource.LuaInternal)))
							
							return
						end
						Default:detectURL(AppUri)
					end
				end)
			elseif Context.urlGenerator then
				local UrlGeneratorFunction = Context.urlGenerator
				
				if p1.itemType == FlyoutContentSettingsModule.ItemType.Inventory then
					Url = UrlGeneratorFunction(UseSelectorResult)
				elseif p1.itemType == FlyoutContentSettingsModule.ItemType.GiftCards then
					if UseAppPolicyResult and UseAppPolicyResult ~= "" then
						Url = UrlGeneratorFunction(UseAppPolicyResult .. "-" .. FlyoutGiftCardSourceParam)
					end
				elseif p1.itemType == FlyoutContentSettingsModule.ItemType.CreateGames then
					Url = UrlGeneratorFunction(p2)
				elseif p1.itemType == FlyoutContentSettingsModule.ItemType.Terms or p1.itemType == FlyoutContentSettingsModule.ItemType.Privacy then
					Url = UrlGeneratorFunction(UseSelectorResult, UseAppPolicyResult1)
				end
			end
		end
		if Url then
			if FFlagFlyoutFilterWebViewsAndBrowserLinks and (Context ~= nil and (Context.destinationType == FlyoutContentSettingsModule.DestinationType.WebLink and UseAppPolicyResult1.shouldUseExternalBrowserForMorePageItem())) then
				Default:openURL(Url)
			else
				local Data = {
					name = AppPage.GenericWebPage,
					detail = Url,
					extraProps = { titleKey = p1.textKey }
				}
				
				if FFlagSignalsNavP3Dispatch then
					NavigationCommands.down(NavigationCommands.fromLegacyPage(Data))
				else
					UseDispatchResult(NavigateDownFunction(Data))
				end
			end
		end
		FlyoutAnalyticsModule.sendMoreLegacyAndFlyoutItemClickEvent(UseRoactServiceResult, p1.itemType, UseSelectorResult, Url)
	end, {
		p1, Callback, UseSelectorResult, UseAppPolicyResult, UseRoactServiceResult, p2,
		UseDispatchResult, UseAppPolicyResult1, UseNavigationResult.navigate
	})
end