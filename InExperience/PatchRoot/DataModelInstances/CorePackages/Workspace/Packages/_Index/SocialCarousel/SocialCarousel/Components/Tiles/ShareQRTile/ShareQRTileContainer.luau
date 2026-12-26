-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local RoactUtilsModule = require(Parent.RoactUtils)
local NavigationRoduxModule = require(Parent.NavigationRodux)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateBackFunction = NavigationRoduxModule.Thunks.NavigateBack
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local ShareQRTileModule = require(script.Parent.ShareQRTile)
local UseSocialCarouselAnalyticsModule = require(SocialCarousel.Analytics.useSocialCarouselAnalytics)
local UseSocialCarouselContextModule = require(SocialCarousel.Contexts.useSocialCarouselContext)
local ConstantsModule = require(SocialCarousel.Common.Constants)
local FFlagSocialCarouselShareQRBackToAddFriends = require(Parent.SharedFlags).FFlagSocialCarouselShareQRBackToAddFriends
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if FFlagSignalsNavP3Dispatch then require(Parent.RobloxAppNavigation).NavigationCommands else nil

return function(p1)
	-- upvalues: UseNavigationFunction (copy), UseDispatchFunction (copy), UseSocialCarouselAnalyticsModule (copy), UseSocialCarouselContextModule (copy), ReactModule (copy), FFlagSocialCarouselShareQRBackToAddFriends (copy), FFlagSignalsNavP3Dispatch (copy), NavigationCommands (copy), NavigateBackFunction (copy), AppPage (copy), ConstantsModule (copy), ShareQRTileModule (copy), CryoModule (copy)
	local UseNavigationResult = UseNavigationFunction()
	local UseDispatchResult = UseDispatchFunction()
	local UseSocialCarouselAnalyticsModuleResult = UseSocialCarouselAnalyticsModule()
	local UseSocialCarouselContextModuleResult = UseSocialCarouselContextModule()
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseSocialCarouselAnalyticsModuleResult (copy), p1 (copy), FFlagSocialCarouselShareQRBackToAddFriends (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), UseDispatchResult (copy), NavigateBackFunction (upval), UseNavigationResult (copy), AppPage (upval), UseSocialCarouselContextModuleResult (copy), ConstantsModule (upval)
		UseSocialCarouselAnalyticsModuleResult.shareQRPressed(p1.index)
		local OnClose = if FFlagSocialCarouselShareQRBackToAddFriends then function()
			-- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), UseDispatchResult (upval), NavigateBackFunction (upval), UseNavigationResult (upval), AppPage (upval)
			if FFlagSignalsNavP3Dispatch then
				NavigationCommands.back(true)
			else
				UseDispatchResult(NavigateBackFunction(true))
			end
			UseNavigationResult.navigate(AppPage.CoHubAddConnections)
		end else nil
		
		if UseSocialCarouselContextModuleResult.navigateToQRCodePage then
			UseSocialCarouselContextModuleResult.navigateToQRCodePage({
				source = ConstantsModule.ANALYTICS.SRC.HOMEPAGE_FRIENDS_CAROUSEL,
				onClose = OnClose
			})
		end
	end, {
		UseDispatchResult,
		UseNavigationResult,
		p1.index,
		UseSocialCarouselAnalyticsModuleResult.shareQRPressed,
		UseSocialCarouselContextModuleResult.navigateToQRCodePage
	})
	ReactModule.useEffect(function()
		-- upvalues: UseSocialCarouselContextModuleResult (copy), ConstantsModule (upval)
		UseSocialCarouselContextModuleResult.onSuccessfulRender(ConstantsModule.ANALYTICS.UI_LOADING_EVENTS.SHARE_QR)
	end, {})
	
	return ReactModule.createElement(ShareQRTileModule, CryoModule.Dictionary.join(p1, { onActivated = UseResult }))
end