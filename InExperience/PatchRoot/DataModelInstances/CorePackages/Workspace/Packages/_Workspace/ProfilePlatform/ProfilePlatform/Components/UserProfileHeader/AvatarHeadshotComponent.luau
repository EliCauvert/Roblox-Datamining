-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.4ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UserTile = require(Parent.UserTile).UserTile
local LayoutMode = require(Parent.UserTile).LayoutMode
local IconsActionsEditCopy = require(Parent.FoundationImages).Images["icons/actions/edit/copy"]
local ConstantsModule = require(ProfilePlatform.Common.Constants)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local UseCurrentProfileFriendStatusModule = require(ProfilePlatform.Hooks.useCurrentProfileFriendStatus)
local ConvertToFoundationPresenceEnumFunction = require(Parent.SocialCommon).Utils.convertToFoundationPresenceEnum
local UseDynamicSizeMarginModule = require(ProfilePlatform.Hooks.useDynamicSizeMargin)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local FFlagProfileInspectAvatarSlideIn = require(Parent.SharedFlags).FFlagProfileInspectAvatarSlideIn
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local UseLocalUserIdFunction = require(Parent.RobloxAppHooks).useLocalUserId
local Default = require(Parent.ExternalContentSharingProtocol).ExternalContentSharingProtocol.default
local Contexts = require(Parent.SocialLuaAnalytics).Analytics.Enums.Contexts
local SetCurrentToastMessageFunction = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local TextKeysModule = require(ProfilePlatform.Common.TextKeys)
local EventNamesModule = require(ProfilePlatform.Analytics.EventNames)
local UseProfileAnalyticsContextModule = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local ProfileBottomSnackbarModule = require(ProfilePlatform.Components.ProfileBottomSnackbar.ProfileBottomSnackbar)
local FFlagEnableFontStylisticAlternativesOnSocialScreens = require(Parent.SharedFlags).FFlagEnableFontStylisticAlternativesOnSocialScreens
local FFlagEnableBlackbirdCheck = require(Parent.SharedFlags).FFlagEnableBlackbirdCheck
local FFlagDisableCopyUsernameOnConsole = require(Parent.SharedFlags).FFlagDisableCopyUsernameOnConsole
local FFlagEnableUserRecentActivityEntryPoint = require(Parent.SharedFlags).FFlagEnableUserRecentActivityEntryPoint
local ResponsiveModule = require(Parent.Responsive)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local FFlagProfilePlatformUniformIdentityBadgeSize = require(Parent.SharedFlags).FFlagProfilePlatformUniformIdentityBadgeSize
local FFlagTrustedFriendStarEnabled = require(Parent.SharedFlags).FFlagTrustedFriendStarEnabled
local UseIsRobloxSubscriberFunction = require(Parent.UserProfiles).Hooks.useIsRobloxSubscriber
local GetBuilderIconForCurrentPlatformFunction = FoundationModule.Utility.getBuilderIconForCurrentPlatform

return function(p1)
	-- upvalues: UseTokensFunction (copy), FFlagTrustedFriendStarEnabled (copy), UseDynamicSizeMarginModule (copy), UseLocalUserIdFunction (copy), ConvertToFoundationPresenceEnumFunction (copy), FFlagEnableFontStylisticAlternativesOnSocialScreens (copy), UseDispatchFunction (copy), UseProfileAnalyticsContextModule (copy), ReactModule (copy), UseLocalizationFunction (copy), TextKeysModule (copy), GetBuilderIconForCurrentPlatformFunction (copy), FFlagEnableBlackbirdCheck (copy), UseIsRobloxSubscriberFunction (copy), FFlagDisableCopyUsernameOnConsole (copy), ResponsiveModule (copy), FFlagEnableUserRecentActivityEntryPoint (copy), UseCurrentProfileFriendStatusModule (copy), EnumsModule (copy), UseNavigationFunction (copy), AppPage (copy), Default (copy), Contexts (copy), EventNamesModule (copy), SetCurrentToastMessageFunction (copy), IconsActionsEditCopy (copy), FFlagProfileInspectAvatarSlideIn (copy), ConstantsModule (copy), UserTile (copy), FFlagProfilePlatformUniformIdentityBadgeSize (copy), FoundationModule (copy), LayoutMode (copy), ProfileBottomSnackbarModule (copy)
	local UseTokensResult = UseTokensFunction()
	local IsShowInsignia: boolean = FFlagTrustedFriendStarEnabled and p1.showInsignia == true
	local UseDynamicSizeMarginModuleResult, UseDynamicSizeMarginModuleResult2 = UseDynamicSizeMarginModule()
	local UserId = p1.userId
	local IsUserIdMatch = UserId == tostring((UseLocalUserIdFunction()))
	local ConvertToFoundationPresenceEnumResult = if IsUserIdMatch or not p1.userPresenceType then nil else ConvertToFoundationPresenceEnumFunction(p1.userPresenceType)
	local Message: string = if p1.username and p1.username ~= "" then if FFlagEnableFontStylisticAlternativesOnSocialScreens then `<font features="zero, ss03">@{p1.username}</font>` else "@" .. p1.username else ""
	local UseDispatchResult = UseDispatchFunction()
	local UseProfileAnalyticsContextModuleResult = if FFlagTrustedFriendStarEnabled then UseProfileAnalyticsContextModule() else nil
	local ShownAt = nil
	local Callback = nil
	
	if FFlagTrustedFriendStarEnabled then
		ShownAt, Callback = ReactModule.useState(nil)
	end
	local UseLocalizationResult = UseLocalizationFunction({
		usernameCopied = TextKeysModule.UsernameCopied,
		viewRecentActivity = TextKeysModule.ViewRecentActivity
	})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: GetBuilderIconForCurrentPlatformFunction (upval)
		return GetBuilderIconForCurrentPlatformFunction()
	end, {})
	local UseIsRobloxSubscriberResult = if FFlagEnableBlackbirdCheck then UseIsRobloxSubscriberFunction(UserId) else nil
	local IsUsePreferredInputResultMatch: boolean = if FFlagDisableCopyUsernameOnConsole then ResponsiveModule.usePreferredInput() == ResponsiveModule.Input.Directional else false
	local UseCurrentProfileFriendStatusModuleResult = if FFlagEnableUserRecentActivityEntryPoint then UseCurrentProfileFriendStatusModule() else nil
	local IsUserIdMatch1: boolean = if FFlagEnableUserRecentActivityEntryPoint then IsUserIdMatch or UseCurrentProfileFriendStatusModuleResult == EnumsModule.FriendStatus.Friends else false
	local UseNavigationResult = if FFlagEnableUserRecentActivityEntryPoint then UseNavigationFunction() else nil
	local UseResult = if FFlagEnableUserRecentActivityEntryPoint then ReactModule.useCallback(function()
		-- upvalues: UseNavigationResult (copy), AppPage (upval), p1 (copy)
		UseNavigationResult.navigate(AppPage.UserRecentActivity, { userId = p1.userId, primaryName = p1.primaryName })
	end, { UseNavigationResult, p1.userId, p1.primaryName }) else nil
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: Default (upval), Contexts (upval), p1 (copy), FFlagTrustedFriendStarEnabled (upval), IsShowInsignia (copy), UseProfileAnalyticsContextModuleResult (copy), EventNamesModule (upval), Callback (ref), UseDispatchResult (copy), SetCurrentToastMessageFunction (upval), UseLocalizationResult (copy), IconsActionsEditCopy (upval)
		Default:setClipboardText({ context = Contexts.ProfileCard, text = p1.username })
		
		if FFlagTrustedFriendStarEnabled and IsShowInsignia then
			UseProfileAnalyticsContextModuleResult.fireAnalyticsEvent(EventNamesModule.UsernameCopied)
			Callback(os.clock())
		else
			UseDispatchResult(SetCurrentToastMessageFunction({
				isLocalized = true,
				toastMessage = UseLocalizationResult.usernameCopied,
				toastIcon = IconsActionsEditCopy
			}))
		end
	end)
	local UseResult2 = if FFlagTrustedFriendStarEnabled then ReactModule.useCallback(function()
		-- upvalues: Callback (ref)
		Callback(nil)
	end, {}) else nil
	local OpenAboutDetailsSheetFunction = p1.openAboutDetailsSheet
	local HasGroupTransparency: boolean = FFlagProfileInspectAvatarSlideIn and p1.groupTransparency ~= nil
	
	return ReactModule.createElement(if HasGroupTransparency then "CanvasGroup" else "Frame", {
		Size = UDim2.new(1, 0, 0, ConstantsModule.AVATAR_HEADSHOT_HEIGHT),
		Position = UDim2.new(0, 0, 0, -(ConstantsModule.AVATAR_HEADSHOT_HEIGHT / 2) - UseTokensResult.Gap.Large),
		LayoutOrder = p1.layoutOrder,
		BackgroundTransparency = 1,
		GroupTransparency = if HasGroupTransparency then p1.groupTransparency else nil,
		[ReactModule.Change.AbsoluteSize] = UseDynamicSizeMarginModuleResult2
	}, {
		UIPadding = ReactModule.createElement("UIPadding", {
			PaddingLeft = UDim.new(0, UseDynamicSizeMarginModuleResult),
			PaddingRight = UDim.new(0, UseDynamicSizeMarginModuleResult)
		}),
		UserTile = ReactModule.createElement(UserTile, {
			layoutOrder = 1,
			trustedConnectionIndicatorEnabled = true,
			userId = p1.userId,
			title = p1.primaryName,
			isVerified = p1.isVerified,
			isPremium = p1.isPremium,
			isRobloxAdmin = p1.isRobloxAdmin,
			badgeSize = if FFlagProfilePlatformUniformIdentityBadgeSize or IsShowInsignia then FoundationModule.Enums.IconSize.Medium else nil,
			subtitle = Message,
			contextualInfo = p1.platformName,
			contextualInfoIcon = UseMemoResult,
			layoutMode = LayoutMode.wide,
			userPresenceType = ConvertToFoundationPresenceEnumResult,
			titleStyle = UseTokensResult.Typography.HeadingSmall,
			subtitleStyle = UseTokensResult.Typography.BodyMedium,
			onSubtitleClicked = if IsUsePreferredInputResultMatch then nil else UseResult1,
			isRobloxSubscriber = if FFlagEnableBlackbirdCheck then UseIsRobloxSubscriberResult else nil,
			extraInfo = if IsUserIdMatch1 then UseLocalizationResult.viewRecentActivity else nil,
			onExtraInfoClicked = if IsUserIdMatch1 then UseResult else nil,
			showInsignia = if IsShowInsignia then true else nil,
			showTrustedLabel = not IsShowInsignia and nil,
			onTitleStackActivated = if IsShowInsignia and OpenAboutDetailsSheetFunction then function()
				-- upvalues: IsUsePreferredInputResultMatch (copy), p1 (copy), UseResult1 (copy), OpenAboutDetailsSheetFunction (copy)
				if not IsUsePreferredInputResultMatch and p1.username and p1.username ~= "" then
					UseResult1()
				end
				OpenAboutDetailsSheetFunction()
			end else nil
		}),
		UsernameCopiedSnackbar = if FFlagTrustedFriendStarEnabled and ShownAt ~= nil then ReactModule.createElement(ProfileBottomSnackbarModule, {
			titleText = UseLocalizationResult.usernameCopied,
			shownAt = ShownAt,
			onClose = UseResult2
		}) else nil
	})
end