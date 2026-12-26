-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local EnumsModule = require(script.Common.Enums)
local TypesModule = require(script.Common.Types)
local GetProfilePlatformModule = require(script.Networking.getProfilePlatform)
local RefreshProfilePlatformActionInfoModule = require(script.Networking.refreshProfilePlatformActionInfo)
local SharedFlagsModule = require(script.Parent.SharedFlags)
local FFlagMoveInExperienceModeToEditProfile = SharedFlagsModule.FFlagMoveInExperienceModeToEditProfile
local FFlagAddIEMProfilePage = SharedFlagsModule.FFlagAddIEMProfilePage
local FFlagTCUpdateProfileCTAButton = SharedFlagsModule.FFlagTCUpdateProfileCTAButton
local FFlagEnableRecentActivityInspectAndBuy = SharedFlagsModule.FFlagEnableRecentActivityInspectAndBuy
local FFlagProfilePlatformEnableMomentsModule = require(script.Flags.FFlagProfilePlatformEnableMoments)

return {
	["jest.config"] = script["jest.config"],
	RoduxKey = require(script.Common.Constants).RODUX_KEY,
	installReducer = require(script.Rodux.installReducer),
	EnableCommunityProfilePageIXP = require(script.Flags.EnableCommunityProfilePageIXP),
	EventNames = require(script.Analytics.EventNames),
	LoadingStagesExtension = require(script.Analytics.LoadingStagesExtension),
	initializeProfileAnalytics = require(script.Analytics.initializeProfileAnalytics),
	ProfilePlatformNavigator = require(script.Navigation.ProfilePlatformNavigatorWithProviders),
	ProfileWrapperContext = require(script.Contexts.ProfileWrapperContext),
	ProfileTypes = EnumsModule.ProfileTypes,
	Components = EnumsModule.Components,
	CurrentlyWearing = if FFlagAddIEMProfilePage then require(script.Components.CurrentlyWearing) else nil,
	UserLists = require(script.Components.UserProfileHeader.SocialChipCountsRow.UserLists),
	AvatarHeadshotComponent = if FFlagAddIEMProfilePage then require(script.Components.UserProfileHeader.AvatarHeadshotComponent) else nil,
	SocialChipCountsRow = if FFlagAddIEMProfilePage then require(script.Components.UserProfileHeader.SocialChipCountsRow).SocialChipCountsRowContainer else nil,
	AboutDetailsSheet = require(script.Components.AboutDetailsSheet),
	RecentActivityInspectAndBuy = if FFlagEnableRecentActivityInspectAndBuy then require(script.Components.RecentActivityInspectAndBuy.RecentActivityInspectAndBuyContainer) else nil,
	MomentsFeedPage = if FFlagProfilePlatformEnableMomentsModule then require(script.Components.Moments.MomentsFeedPage) else nil,
	useDynamicSizeMargin = if FFlagAddIEMProfilePage then require(script.Hooks.useDynamicSizeMargin) else nil,
	useProfileJsonComponent = if FFlagAddIEMProfilePage then require(script.Hooks.useProfileJsonComponent) else nil,
	Screens = EnumsModule.Screens,
	Sources = EnumsModule.Sources,
	DisabledReasons = EnumsModule.DisabledReasons,
	ProfileActions = EnumsModule.ProfileActions,
	getProfilePlatform = if FFlagMoveInExperienceModeToEditProfile or FFlagAddIEMProfilePage then GetProfilePlatformModule else nil,
	refreshProfilePlatformActionInfo = if FFlagTCUpdateProfileCTAButton then RefreshProfilePlatformActionInfoModule else nil,
	ProfilePlatformTypes = if FFlagMoveInExperienceModeToEditProfile then TypesModule else nil,
	FFlagProfilePlatformEnableEditAppearanceMenu = require(script.Flags.FFlagProfilePlatformEnableEditAppearanceMenu),
	FFlagProfilePlatformEditBackgroundMenuItem = require(script.Flags.FFlagProfilePlatformEditBackgroundMenuItem),
	FFlagProfilePlatformEnableMoments = require(script.Flags.FFlagProfilePlatformEnableMoments),
	FFlagProfilePlatformGracefulVisibility = require(script.Flags.FFlagProfilePlatformGracefulVisibility)
}