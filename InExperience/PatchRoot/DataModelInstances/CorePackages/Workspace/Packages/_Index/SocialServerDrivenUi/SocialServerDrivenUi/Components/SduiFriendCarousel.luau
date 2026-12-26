-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local SocialServerDrivenUi = script:FindFirstAncestor("SocialServerDrivenUi")
local Parent = SocialServerDrivenUi.Parent
local ReactModule = require(Parent.React)
local SharedFlagsModule = require(Parent.SharedFlags)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local DiscoveryTypesModule = require(Parent.DiscoveryTypes)
local FindAnalyticsFieldFunction = require(Parent.SduiCoreSystem).findAnalyticsField
local SocialCarouselModule = require(Parent.SocialCarousel)
local FlyoutSidePanelIXP = require(Parent.SharedExperimentDefinition).FlyoutSidePanelIXP
local OpenProfileQRCodePageBridgeModule = require(SocialServerDrivenUi.System.OpenProfileQRCodePageBridge)
local FFlagFlyoutHideFriendsHeader = SocialCarouselModule.Flags.FFlagFlyoutHideFriendsHeader
local FFlagLuaAppCompositionAlways = SharedFlagsModule.FFlagLuaAppCompositionAlways
local FFlagMobileGameJoinCardVideo = SharedFlagsModule.FFlagMobileGameJoinCardVideo
local FFlagLuaAppFriendsSortHeaderByPosition = SharedFlagsModule.FFlagLuaAppFriendsSortHeaderByPosition
local FFlagLuaAppHomeFriendsRemoveItemImpressions = SharedFlagsModule.FFlagLuaAppHomeFriendsRemoveItemImpressions
local FFlagSocialCarouselShareQREnabled = SharedFlagsModule.FFlagSocialCarouselShareQREnabled
local FIntLuaAppFriendsSortHeaderMaxHiddenPosition = SharedFlagsModule.FIntLuaAppFriendsSortHeaderMaxHiddenPosition
local SortIndexSelectionOrderMultiplier = DiscoveryTypesModule.Constants.SORT_INDEX_SELECTION_ORDER_MULTIPLIER
local SortSelectionOrderBase = DiscoveryTypesModule.Constants.SORT_SELECTION_ORDER_BASE

local function getShouldHideCarouselHeader(Number) --[[ Line: 45 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FIntLuaAppFriendsSortHeaderMaxHiddenPosition (copy), FFlagFlyoutHideFriendsHeader (copy), FlyoutSidePanelIXP (copy)
	return not (FIntLuaAppFriendsSortHeaderMaxHiddenPosition < Number) and (FFlagFlyoutHideFriendsHeader and FlyoutSidePanelIXP.isFriendsSortHeaderHiddenInFlyoutIxp())
end

return function(p1)
	-- upvalues: FindAnalyticsFieldFunction (copy), ReactModule (copy), SocialCarouselModule (copy), FFlagLuaAppHomeFriendsRemoveItemImpressions (copy), SortSelectionOrderBase (copy), SortIndexSelectionOrderMultiplier (copy), FFlagLuaAppFriendsSortHeaderByPosition (copy), FIntLuaAppFriendsSortHeaderMaxHiddenPosition (copy), FFlagFlyoutHideFriendsHeader (copy), FlyoutSidePanelIXP (copy), FFlagLuaAppCompositionAlways (copy), FFlagSocialCarouselShareQREnabled (copy), OpenProfileQRCodePageBridgeModule (copy), FFlagMobileGameJoinCardVideo (copy), AppPage (copy), getShouldHideCarouselHeader (copy)
	local Number: number = tonumber(FindAnalyticsFieldFunction("collectionPosition", p1.analyticsContext.analyticsData or {}, -1)) or -1
	
	return ReactModule.createElement(SocialCarouselModule.Entry, {
		unifiedLogging = {
			impressionTag = "HomeFriendCarousel",
			sortIndex = Number,
			appPage = p1.sduiContext.appPage,
			sortId = p1.sortId or "",
			scrollViewPositionChangedSignal = p1.scrollViewPositionChangedSignal,
			skipItemImpressionsLog = if FFlagLuaAppHomeFriendsRemoveItemImpressions then true else nil
		},
		sortAnalyticsData = ReactModule.useMemo(function()
			-- upvalues: Number (copy), p1 (copy)
			return {
				sortIndex = Number,
				appPage = p1.sduiContext.appPage,
				sortId = p1.sortId,
				startRow = p1.startRow
			}
		end, { Number, p1.sduiContext.appPage, p1.sortId, p1.startRow }),
		refreshSignal = p1.refreshSignal,
		selectionOrderBase = SortSelectionOrderBase + Number * SortIndexSelectionOrderMultiplier,
		source = SocialCarouselModule.Constants.ANALYTICS.SRC.HOMEPAGE_FRIENDS_CAROUSEL,
		hideCarouselHeader = if FFlagLuaAppFriendsSortHeaderByPosition then getShouldHideCarouselHeader(Number) elseif FFlagFlyoutHideFriendsHeader and FlyoutSidePanelIXP.isFriendsSortHeaderHiddenInFlyoutIxp() then true else nil,
		appCompositionEnabled = if FFlagLuaAppCompositionAlways then true else p1.sduiContext.appCompositionEnabled,
		navigateToQRCodePage = if FFlagSocialCarouselShareQREnabled then OpenProfileQRCodePageBridgeModule.requestOpen else nil,
		isJoinCardVideoEnabled = if FFlagMobileGameJoinCardVideo then p1.sduiContext.appPage == AppPage.Home else nil,
		videoPlaybackContext = if FFlagMobileGameJoinCardVideo then p1.sduiContext.videoPlaybackContext else nil
	})
end