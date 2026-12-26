-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local CorePackages = game:GetService("CorePackages")
local IsInExperienceUIVREnabled = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
local IsSpatialFunction = require(CorePackages.Workspace.Packages.AppCommonLib).isSpatial
local SharedFlagsModule = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagEnableInExperienceAvatarSwitcher = SharedFlagsModule.FFlagEnableInExperienceAvatarSwitcher
local FFlagAddInviteFriendsIntegration = SharedFlagsModule.FFlagAddInviteFriendsIntegration
local FFlagAppNavMyStatsTab = SharedFlagsModule.FFlagAppNavMyStatsTab
local IsSideSheetEnabledModule = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)
local FFlagEnableInExperienceShop = SharedFlagsModule.FFlagEnableInExperienceShop
local FFlagEnableOffersPrefetch = SharedFlagsModule.FFlagEnableOffersPrefetch
local FFlagIntegrateTraversalHistoryInSideSheet = SharedFlagsModule.FFlagIntegrateTraversalHistoryInSideSheet
local FFlagRemoveFriendsChatUnibarEntrypoints = SharedFlagsModule.FFlagRemoveFriendsChatUnibarEntrypoints
local FFlagExpChatCanShowFriendsTab = SharedFlagsModule.FFlagExpChatCanShowFriendsTab
local FFlagShowSwitchServerButton = SharedFlagsModule.FFlagShowSwitchServerButton
local IsPioneerLaunchFunction = require(CorePackages.Workspace.Packages.PioneerUtils).isPioneerLaunch
local FFlagEnableSideSheetRobuxWidgetModule = require(script.Parent.Flags.FFlagEnableSideSheetRobuxWidget)
local FFlagKeepSideSheetOpenBesideMenu = require(CorePackages.Workspace.Packages.InExperienceSideSheet).Flags.FFlagKeepSideSheetOpenBesideMenu
local FFlagAddTraversalHistory = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon).Traversal.Flags.FFlagAddTraversalHistory

if game:DefineFastFlag("SideSheetCloseOtherWindows", false) or FFlagKeepSideSheetOpenBesideMenu then
	require(script.closeShopAndAvatarSwitcherOnSideSheet)()
end
if FFlagKeepSideSheetOpenBesideMenu then
	require(script.registerCloseWindowBesideSideSheet)()
end
return {
	OverflowMenu = require(script.OverflowMenu),
	AssistantBuild = if FFlagAppNavMyStatsTab then require(script.AssistantBuild) else nil,
	Chat = require(script.ExpChat.ChatChromeIntegration),
	ConnectDropdown = if FFlagRemoveFriendsChatUnibarEntrypoints and FFlagExpChatCanShowFriendsTab then nil else require(script.Connect.ConnectIconDropdown),
	TrustAndSafety = require(script.TrustAndSafety),
	DummyWindow = require(script.DummyWindow),
	DummyWindow2 = require(script.DummyWindow2),
	ToggleMic = require(script.ToggleMic),
	JoinVoice = require(script.JoinVoice),
	SelfieView = require(script.SelfieView),
	CapturesEntrypoint = require(script.Captures.CapturesEntrypoint),
	AvatarSwitcherEntryPoint = if FFlagEnableInExperienceAvatarSwitcher then require(script.AvatarSwitcher.AvatarSwitcherEntrypoint) else nil,
	MusicEntrypoint = require(script.MusicUtility.MusicEntrypoint),
	PartyEntrypoint = require(script.Party.PartyEntrypoint),
	PartyMic = require(script.Party.PartyMic),
	VRToggleButton = if IsInExperienceUIVREnabled and IsSpatialFunction() then require(script.VRToggleButton) else nil,
	VRSafeBubble = if IsInExperienceUIVREnabled and IsSpatialFunction() then require(script.VRSafeBubble) else nil,
	People = require(script.Pages.People),
	InviteFriends = if FFlagAddInviteFriendsIntegration then require(script.Pages.InviteFriends) else nil,
	Settings = require(script.Pages.Settings),
	Gallery = require(script.Pages.Gallery),
	Help = require(script.Pages.Help),
	TraversalHistory = if FFlagAddTraversalHistory and FFlagIntegrateTraversalHistoryInSideSheet then require(script.Pages.TraversalHistory) else nil,
	LeaveConfirmation = if IsSideSheetEnabledModule then require(script.Pages.LeaveConfirmation) else nil,
	RespawnConfirmation = if IsSideSheetEnabledModule then require(script.Pages.RespawnConfirmation) else nil,
	RobuxWidget = if FFlagEnableSideSheetRobuxWidgetModule and IsSideSheetEnabledModule then require(script.RobuxWidget) else nil,
	ShopEntrypoint = if FFlagEnableInExperienceShop then require(script.InExperienceShop.ShopEntrypoint) else nil,
	InitOffersPrefetch = if FFlagEnableOffersPrefetch then require(script.InExperienceOffers.initOffersPrefetch) else nil,
	SwitchServer = if IsSideSheetEnabledModule and (IsPioneerLaunchFunction() or FFlagShowSwitchServerButton) then require(script.SwitchServer) else nil,
	AccountUpsell = if IsPioneerLaunchFunction() then require(script.AccountUpsell) else nil
}