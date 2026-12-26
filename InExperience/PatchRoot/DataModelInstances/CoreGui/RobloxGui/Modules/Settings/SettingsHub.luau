-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 162.5ms ]]

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local FFlagEnableNewBackpack = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableNewBackpack
local Features = if FFlagEnableNewBackpack then require(CorePackages.Workspace.Packages.System).Features else nil
local Symbol = require(CorePackages.Workspace.Packages.AppCommonLib).Symbol
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local IXPService = game:GetService("IXPService")
local TelemetryService = game:GetService("TelemetryService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local FFlagResponsiveUnitsDeprecateTenFoot = require(CorePackages.Workspace.Packages.SharedFlags).FFlagResponsiveUnitsDeprecateTenFoot
local IsEnabled = require(RobloxGui.Modules.TenFootInterface):IsEnabled()
local NoFFlagResponsiveUnitsDeprecateTenFoot: boolean = IsEnabled and not FFlagResponsiveUnitsDeprecateTenFoot
local RoactModule = require(CorePackages.Packages.Roact)
local CryoModule = require(CorePackages.Packages.Cryo)
local OtterModule = require(CorePackages.Packages.Otter)
local ReactModule = require(CorePackages.Packages.React)
local ReactRobloxModule = require(CorePackages.Packages.ReactRoblox)
local FoundationModule = require(CorePackages.Packages.Foundation)
local FoundationProvider = FoundationModule.FoundationProvider
local Traversal = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon).Traversal
local InExperienceMenuReactModule = require(script.Parent.InExperienceMenuReact)
local InExperienceMenuReactPageModule = require(script.Parent.Pages.InExperienceMenuReactPage)
local ReactPageSignalModule = require(script.Parent.ReactPageSignal)
local IsAppChatShownBesideSideSheetModule = require(script.Parent.isAppChatShownBesideSideSheet)
local SideSheetSystemScrimPolicyModule = require(script.Parent.sideSheetSystemScrimPolicy)
local UtilsModule = require(script.Parent.Integrations.Utils)
local UtilityModule = require(RobloxGui.Modules.Settings.Utility)
local VRHub = require(CorePackages.Workspace.Packages.VrCommon).VRHub
local CachedPolicyServiceModule = require(CorePackages.Workspace.Packages.CachedPolicyService)
local PerfUtilsModule = require(RobloxGui.Modules.Common.PerfUtils)
local CoreScriptsCommonModule = require(CorePackages.Workspace.Packages.CoreScriptsCommon)
local MouseIconOverrideService = CoreScriptsCommonModule.MouseIconOverrideService
local InGameMenu = CoreScriptsCommonModule.Constants.InGameMenu
local IsSubjectToDesktopPoliciesFunction = require(CorePackages.Workspace.Packages.SharedFlags).isSubjectToDesktopPolicies
local SwitchTabHint = require(RobloxGui.Modules.Settings.Components.TabHeader).SwitchTabHint
local MenuBackButtonModule = require(RobloxGui.Modules.Settings.Components.MenuBackButton)
local MenuFrontButtonModule = require(RobloxGui.Modules.Settings.Components.MenuFrontButton)
local MenuButtonsContainerModule = require(RobloxGui.Modules.Settings.Components.MenuButtons.MenuButtonsContainer)
local RoactAppExperimentModule = require(CorePackages.Packages.RoactAppExperiment)
local IXPServiceWrapper = require(CorePackages.Workspace.Packages.IxpServiceWrapper).IXPServiceWrapper
local AppFonts = require(CorePackages.Workspace.Packages.Style).AppFonts
local CapturesPolicy = require(CorePackages.Workspace.Packages.CapturesInExperience).CapturesPolicy
local InExperienceCapabilities = require(CorePackages.Workspace.Packages.InExperienceCapabilities).InExperienceCapabilities
local GetCamMicPermissionsModule = require(CoreGui.RobloxGui.Modules.Settings.getCamMicPermissions)
local CreateFunction = require(CorePackages.Workspace.Packages.AppCommonLib).Create
local Stores = require(CorePackages.Workspace.Packages.CoreGuiCommon).Stores
local SignalsModule = require(CorePackages.Packages.Signals)
local CreateSignalFunction = SignalsModule.createSignal
local AppStyleProvider = require(CorePackages.Packages.UIBlox).App.Style.AppStyleProvider
local Dark = require(CorePackages.Packages.Foundation).Enums.ColorMode.Dark
local IsSpatialFunction = require(CorePackages.Workspace.Packages.AppCommonLib).isSpatial
local HelpPageModule = require(CorePackages.Workspace.Packages.HelpPage)
local LeaveGameModule = require(RobloxGui.Modules.Settings.leaveGame)
local ThemeModule = require(script.Parent.Theme)
local SettingsShield = ThemeModule.color("SETTINGS_SHIELD", Color3.new(0.1607843137254902, 0.1607843137254902, 0.1607843137254902))
local SettingsShieldTransparency = ThemeModule.transparency("SETTINGS_SHIELD_TRANSPARENCY", 0.2)
local ShieldInactivePosition = ThemeModule.SHIELD_INACTIVE_POSITION
local SettingsHubCursorOverride = Symbol.named("SettingsHubCursorOverride")
local YOffset: number = if NoFFlagResponsiveUnitsDeprecateTenFoot then 32 elseif UtilityModule:IsSmallTouchScreen() then 24 else 26
local CheckLeaveGameUpsellCooldown = game:DefineFastInt("CheckLeaveGameUpsellCooldown", 300)
local GetServerChannelRetries = game:DefineFastInt("GetServerChannelRetries", 10)
local SharedFlagsModule = require(CorePackages.Workspace.Packages.SharedFlags)
local FlagsModule = require(script.Parent.Flags)
local FFlagInfo = {
	EngineFeatureRbxAnalyticsServiceExposePlaySessionId = game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId"),
	EngineFeatureTeleportHistoryButtons = game:GetEngineFeature("TeleportHistoryButtons"),
	EngineFeaturePlayerScriptStatusProperty = game:GetEngineFeature("PlayerScriptStatusProperty"),
	FFlagPreventHiddenSwitchPage = game:DefineFastFlag("PreventHiddenSwitchPage", false),
	FFlagFixDisableTopPaddingError = game:DefineFastFlag("FixDisableTopPaddingError", false),
	FFlagWaitPlayerModuleStatus = game:DefineFastFlag("WaitPlayerModuleStatus", false),
	FFlagEnableInGameMenuDurationLogger = require(RobloxGui.Modules.Common.Flags.GetFFlagEnableInGameMenuDurationLogger)(),
	isNewInGameMenuEnabled = require(RobloxGui.Modules.isNewInGameMenuEnabled),
	GetFFlagRemoveAssetVersionEndpoint = require(RobloxGui.Modules.Flags.GetFFlagRemoveAssetVersionEndpoint),
	GetFFlagNewEventIngestPlayerScriptsDimensions = require(RobloxGui.Modules.Flags.GetFFlagNewEventIngestPlayerScriptsDimensions),
	GetFFlagReportAbuseMenuEntrypointAnalytics = require(RobloxGui.Modules.Settings.Flags.GetFFlagReportAbuseMenuEntrypointAnalytics),
	GetFFlagEnableLeaveGameUpsellEntrypoint = require(RobloxGui.Modules.Settings.Flags.GetFFlagEnableLeaveGameUpsellEntrypoint),
	GetFStringInExperienceMenuIXPLayer = require(RobloxGui.Modules.Settings.Flags.GetFStringInExperienceMenuIXPLayer),
	GetFStringExitModalIXPLayer = require(RobloxGui.Modules.Settings.Flags.GetFStringExitModalIXPLayer),
	GetFStringInExperienceMenuIXPVar = require(RobloxGui.Modules.Settings.Flags.GetFStringInExperienceMenuIXPVar),
	FFlagSpatialUIFixMenuPanelChatExclusive = require(RobloxGui.Modules.Settings.Flags.FFlagSpatialUIFixMenuPanelChatExclusive),
	FFlagAppChatLeaveMenuHandoffToSideSheet = require(RobloxGui.Modules.Settings.Flags.FFlagAppChatLeaveMenuHandoffToSideSheet),
	FFlagRemoveLoadingTimeout = require(RobloxGui.Modules.Flags.FFlagRemoveLoadingTimeout),
	FFlagVRFlatPresentationCoreScripts = require(RobloxGui.Modules.Flags.FFlagVRFlatPresentationCoreScripts),
	ChromeEnabled = require(CorePackages.Workspace.Packages.Chrome).Enabled(),
	FFlagRespawnChromeShortcutTelemetry = require(RobloxGui.Modules.Chrome.Flags.FFlagRespawnChromeShortcutTelemetry),
	FFlagLocalizeVersionLabels = settings():GetFFlag("LocalizeVersionLabels"),
	isInExperienceUIVREnabled = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled,
	InExperienceUIVRIXP = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).InExperienceUIVRIXP,
	FFlagAddSwitchTabHintsToIEM = SharedFlagsModule.FFlagAddSwitchTabHintsToIEM,
	GetFFlagEnableAppChatInExperience = SharedFlagsModule.GetFFlagEnableAppChatInExperience,
	GetFFlagEnableInExpPhoneVoiceUpsellEntrypoints = SharedFlagsModule.GetFFlagEnableInExpPhoneVoiceUpsellEntrypoints,
	GetFFlagDisplayServerChannel = SharedFlagsModule.GetFFlagDisplayServerChannel,
	FFlagSettingsHubIndependentBackgroundVisibility = SharedFlagsModule.getFFlagSettingsHubIndependentBackgroundVisibility(),
	GetFFlagPackagifySettingsShowSignal = SharedFlagsModule.GetFFlagPackagifySettingsShowSignal,
	FFlagEnableConsoleExpControls = SharedFlagsModule.FFlagEnableConsoleExpControls,
	FFlagIEMTabFocusNav = SharedFlagsModule.FFlagIEMTabFocusNav,
	FFlagIEMFocusNavSupportNewButtons = FlagsModule.FFlagIEMFocusNavSupportNewButtons,
	FFlagAddUILessMode = SharedFlagsModule.FFlagAddUILessMode,
	FIntAddUILessModeVariant = SharedFlagsModule.FIntAddUILessModeVariant,
	FFlagInExperienceReportClosingBugfix = SharedFlagsModule.FFlagInExperienceReportClosingBugfix,
	FFlagEnableSettingsHubUIDelegateRollout = SharedFlagsModule.FFlagEnableSettingsHubUIDelegateRollout,
	FFlagAddIEMProfilePage = SharedFlagsModule.FFlagAddIEMProfilePage,
	FFlagFixSpatialUICaptures = SharedFlagsModule.FFlagFixSpatialUICaptures,
	FFlagUseUIOverlayForCloudPlay = SharedFlagsModule.FFlagUseUIOverlayForCloudPlay,
	FFlagVoiceRewarmTelemetry = SharedFlagsModule.FFlagVoiceRewarmTelemetry,
	FFlagAddTraversalBackButton = Traversal.Flags.FFlagAddTraversalBackButton,
	FFlagAddTraversalHistory = Traversal.Flags.FFlagAddTraversalHistory,
	FFlagEnableSystemScrimInSettingsHub = game:DefineFastFlag("EnableSystemScrimInSettingsHub", false),
	FFlagSideSheetScrimCoversSafeZone = game:DefineFastFlag("SideSheetScrimCoversSafeZone", false),
	FFlagHelpPageIXPExposure = HelpPageModule.Flags.FFlagHelpPageIXPExposure,
	FStringHelpPageIXPLayer = HelpPageModule.Flags.FStringHelpPageIXPLayer,
	FFlagFixDisabledScrollOnIos = game:DefineFastFlag("FixDisabledScrollOnIos", false),
	FFlagAddInviteFriendsIntegration = SharedFlagsModule.FFlagAddInviteFriendsIntegration,
	FFlagIntegrateTraversalHistoryInSideSheet = SharedFlagsModule.FFlagIntegrateTraversalHistoryInSideSheet,
	FFlagMoveTraversalButtonToSideSheet = SharedFlagsModule.FFlagMoveTraversalButtonToSideSheet,
	FFlagShowSwitchServerButton = SharedFlagsModule.FFlagShowSwitchServerButton,
	isExitModalRemoved = require(RobloxGui.Modules.Settings.Flags.isExitModalRemoved),
	FFlagEnableExitModalExposure = game:DefineFastFlag("EnableExitModalExposure", false),
	FFlagRemoveLeaveGameToHomePage = game:DefineFastFlag("RemoveLeaveGameToHomePage", false)
}
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local ContentProvider = game:GetService("ContentProvider")
local StarterGui = game:GetService("StarterGui")
local StarterPlayer = game:GetService("StarterPlayer")
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local VRService = game:GetService("VRService")
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
local GameSettings = UserSettings().GameSettings
local ExperienceMenuSessionManagerInstance = require(CorePackages.Workspace.Packages.InExperienceSessionization).ExperienceMenuSessionManagerInstance
local PlatformService = nil
pcall(function()
	-- upvalues: PlatformService (ref)
	PlatformService = game:GetService("PlatformService")
end)
local PlatformFriendsService = nil
pcall(function()
	-- upvalues: PlatformFriendsService (ref)
	PlatformFriendsService = game:GetService("PlatformFriendsService")
end)
local GetServerVersion = nil
spawn(function()
	-- upvalues: GetServerVersion (ref), RobloxReplicatedStorage (copy)
	GetServerVersion = RobloxReplicatedStorage:WaitForChild("GetServerVersion", math.huge)
end)
local GetServerChannel = nil

if FFlagInfo.GetFFlagDisplayServerChannel() then
	spawn(function()
		-- upvalues: GetServerChannel (ref), RobloxReplicatedStorage (copy)
		GetServerChannel = RobloxReplicatedStorage:WaitForChild("GetServerChannel", math.huge)
	end)
end
RobloxGui:WaitForChild("Modules"):WaitForChild("TenFootInterface")
local BaseUrl: string = ContentProvider.BaseUrl
local Inverted = not string.find(BaseUrl, "www.roblox.com")
local DevConsoleMasterModule = require(RobloxGui.Modules.DevConsoleMaster)
local LastInputTypeChangedConnection = nil
local Flag = false
local ServerResult = nil
local ServerResult1 = nil
local SettingsFullScreenTitleBarModule = require(RobloxGui.Modules.Settings.Components.SettingsFullScreenTitleBar)
local MenuLeaveGameTelemetryConfigModule = require(RobloxGui.Modules.Settings.Analytics.MenuLeaveGameTelemetryConfig)
local MenuResetCharacterTelemetryConfigModule = require(RobloxGui.Modules.Settings.Analytics.MenuResetCharacterTelemetryConfig)
local MenuResumeTelemetryConfigModule = require(RobloxGui.Modules.Settings.Analytics.MenuResumeTelemetryConfig)
local ReactPageAnalyticsModule = require(RobloxGui.Modules.Settings.Analytics.ReactPageAnalytics)
local GameInviteModule = require(CorePackages.Workspace.Packages.GameInvite)
local GameInviteModalManager = GameInviteModule.GameInviteModalManager
local GameInviteConstants = GameInviteModule.GameInviteConstants
local CapturesAppModule = require(RobloxGui.Modules.Captures.CapturesApp)
local GetCloudClientServiceFunction = require(CorePackages.Workspace.Packages.InExperienceCloudPlay).getCloudClientService
local ConstantsModule = require(RobloxGui.Modules:WaitForChild("InGameMenu"):WaitForChild("Resources"):WaitForChild("Constants"))
local IsSubjectToChinaPolicies = CachedPolicyServiceModule:IsSubjectToChinaPolicies()
local Default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local ConstantsModule1 = require(RobloxGui.Modules.VoiceChat.Constants)
local SettingsHubRaceConditionFix = game:DefineFastFlag("SettingsHubRaceConditionFix", false)
local FixReportButtonCutOff = game:DefineFastFlag("FixReportButtonCutOff", false)
local InExperienceAppChatModalModule = require(CorePackages.Workspace.Packages.AppChat.InExperienceAppChatModal)
local SettingsShowSignal = if FFlagInfo.GetFFlagPackagifySettingsShowSignal() then require(CorePackages.Workspace.Packages.CoreScriptsCommon).SettingsShowSignal else nil
local SettingsUtility = if FFlagInfo.GetFFlagPackagifySettingsShowSignal() then require(CorePackages.Workspace.Packages.CoreScriptsCommon).SettingsUtility else nil
local Config = { frequency = 4, dampingRatio = 1 }
local InExperienceSideSheetModule = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local GetDidSideSheetOpenWithPeoplePageFunction = InExperienceSideSheetModule.getDidSideSheetOpenWithPeoplePage
local GetHasRoomForPeoplePageFunction = InExperienceSideSheetModule.getHasRoomForPeoplePage
local GetIsPeoplePageOpenFunction = InExperienceSideSheetModule.getIsPeoplePageOpen
local GetSideSheetAnimationDurationFunction = InExperienceSideSheetModule.getSideSheetAnimationDuration
local GetSideSheetDrawerWidthFunction = InExperienceSideSheetModule.getSideSheetDrawerWidth
local GetBesideSideSheetWindowAreaFunction = InExperienceSideSheetModule.getBesideSideSheetWindowArea
local GetSideSheetMenuPageHeightFunction = InExperienceSideSheetModule.getSideSheetMenuPageHeight
local GetSideSheetMenuPageWidthFunction = InExperienceSideSheetModule.getSideSheetMenuPageWidth
local ToggleSideSheetFunction = InExperienceSideSheetModule.toggleSideSheet
local LogSidesheetClosedFunction = InExperienceSideSheetModule.logSidesheetClosed
local ShouldDismissPairedSideSheetAfterInviteFunction = InExperienceSideSheetModule.shouldDismissPairedSideSheetAfterInvite
local Source = InExperienceSideSheetModule.Analytics.Source
local IntegrationIds = InExperienceSideSheetModule.Constants.IntegrationIds
local NominalSideSheetWidth = InExperienceSideSheetModule.Constants.NominalSideSheetWidth
local IsNotFIntSideSheetLoadBehaviorMatch = InExperienceSideSheetModule.Flags.FIntSideSheetLoadBehavior ~= InExperienceSideSheetModule.Constants.SideSheetLoadBehavior.Startup
local GetSideSheetVisibilityFunction = InExperienceSideSheetModule.getSideSheetVisibility
local SetupInGameMenuPeoplePageActionsFunction: (any) -> () = InExperienceSideSheetModule.setupInGameMenuPeoplePageActions
local SetupMenuBesideSideSheetFunction: (any) -> () = InExperienceSideSheetModule.setupMenuBesideSideSheet
local SetupPeoplePageOpenTrackingFunction: (any) -> () = InExperienceSideSheetModule.setupPeoplePageOpenTracking
local DoesMenuPageCloseSideSheetFunction = InExperienceSideSheetModule.doesMenuPageCloseSideSheet
local DoesMenuStayOpenAloneOnSideSheetReleaseFunction = InExperienceSideSheetModule.doesMenuStayOpenAloneOnSideSheetRelease
local GetIsMenuShownBesideSideSheetFunction = InExperienceSideSheetModule.getIsMenuShownBesideSideSheet
local SetIsMenuShownBesideSideSheetFunction = InExperienceSideSheetModule.setIsMenuShownBesideSideSheet
local GetWindowShownBesideSideSheetFunction = InExperienceSideSheetModule.getWindowShownBesideSideSheet
local SetDidSideSheetOpenWithPeoplePageFunction = InExperienceSideSheetModule.setDidSideSheetOpenWithPeoplePage
local SetWindowShownBesideSideSheetFunction = InExperienceSideSheetModule.setWindowShownBesideSideSheet
local ClosePeoplePageWhenNoRoomBesideSideSheetFunction = InExperienceSideSheetModule.closePeoplePageWhenNoRoomBesideSideSheet
local FFlagKeepSideSheetOpenBesideMenu = InExperienceSideSheetModule.Flags.FFlagKeepSideSheetOpenBesideMenu
local FFlagSideSheetOpenPeoplePage = InExperienceSideSheetModule.Flags.FFlagSideSheetOpenPeoplePage
local FFlagClosePeoplePageWhenNoRoomBesideSideSheet = InExperienceSideSheetModule.Flags.FFlagClosePeoplePageWhenNoRoomBesideSideSheet
local IsSideSheetEnabledModule = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)
local GetSwitchServerStoreFunction = require(CorePackages.Workspace.Packages.SwitchServer).GetSwitchServerStore
local IsPioneerLaunchFunction = require(CorePackages.Workspace.Packages.PioneerUtils).isPioneerLaunch
local _ = require(RobloxGui.Modules.Settings.ReactPageFactory)
local FFlagLocalizeVersionLabels = FFlagInfo.FFlagLocalizeVersionLabels or IsSubjectToChinaPolicies
local RobloxTranslatorModule = require(CorePackages.Workspace.Packages.RobloxTranslator)

local function tryTranslate(Str, Str1) --[[ Line: 307 | Recovered 8 calls inlined by the compiler ]]
	-- upvalues: RobloxTranslatorModule (copy)
	if RobloxTranslatorModule then
		local Success, Result = pcall(RobloxTranslatorModule.FormatByKey, RobloxTranslatorModule, Str)
		
		return if Success then Result else Str1
	else
		return Str1
	end
end

local ChatSelectorModule = require(RobloxGui.Modules.ChatSelector)
local GuiInset, _ = GuiService:GetGuiInset()
local _UDim2 = UDim2.new(0, 0, 0, -GuiInset.Y)
local _UDim2_1 = UDim2.new(1, 0, 1, GuiInset.Y)

local function GetServerVersionBlocking() --[[ Line: 323 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ServerResult (ref), GetServerVersion (ref)
	if ServerResult then
		return ServerResult
	end
	if not GetServerVersion then
		repeat
			wait()
		until GetServerVersion
	end
	ServerResult = GetServerVersion:InvokeServer()
	
	return ServerResult
end

local function GetServerChannelBlocking()
	-- upvalues: ServerResult1 (ref), GetServerChannelRetries (copy), GetServerChannel (ref)
	if ServerResult1 then
		return ServerResult1
	end
	local GetServerChannelRetries1: number = GetServerChannelRetries
	
	if not GetServerChannel then
		repeat
			task.wait()
			GetServerChannelRetries1 -= 1
		until GetServerChannel or GetServerChannelRetries1 == 0
	end
	if GetServerChannel then
		ServerResult1 = GetServerChannel:InvokeServer()
	else
		warn("GetServerChannelRemote not available")
		ServerResult1 = "Unknown"
	end
	return ServerResult1
end

local function GetPlaceVersionText() --[[ Line: 357 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FFlagInfo (copy), HttpRbxApiService (copy), HttpService (copy)
	if FFlagInfo.GetFFlagRemoveAssetVersionEndpoint() then
		return game.PlaceVersion
	else
		local PlaceVersion = game.PlaceVersion
		pcall(function()
			-- upvalues: HttpRbxApiService (upval), HttpService (upval), PlaceVersion (ref)
			PlaceVersion = string.format("%s (Latest: %d)", PlaceVersion, HttpService:JSONDecode((HttpRbxApiService:GetAsync(string.format("assets/%d/versions", game.PlaceId))))[1].VersionNumber)
		end)
		
		return PlaceVersion
	end
end

local function createReactPage(Parent)
	-- upvalues: CreateFunction (copy)
	return CreateFunction("Frame")({
		Name = "InExperienceMenuPage",
		BackgroundTransparency = 1,
		Visible = false,
		Size = UDim2.fromScale(0, 0),
		Parent = Parent
	})
end

local function CreateSettingsHub()
	-- upvalues: FFlagInfo (copy), RobloxGui (copy), SettingsShowSignal (copy), UtilityModule (copy), SettingsUtility (copy), ConstantsModule1 (copy), Stores (copy), RbxAnalyticsService (copy), ReactPageAnalyticsModule (copy), createReactPage (copy), IsSideSheetEnabledModule (copy), ThemeModule (copy), Default (copy), GetCamMicPermissionsModule (copy), OtterModule (copy), RobloxTranslatorModule (copy), SettingsHubRaceConditionFix (copy), StarterGui (copy), InExperienceSideSheetModule (copy), CreateSignalFunction (copy), TelemetryService (copy), MenuLeaveGameTelemetryConfigModule (copy), MenuResetCharacterTelemetryConfigModule (copy), ConstantsModule (copy), MenuResumeTelemetryConfigModule (copy), ReactRobloxModule (copy), ReactModule (copy), MenuButtonsContainerModule (copy), FlagsModule (copy), GuiService (copy), CreateFunction (copy), _UDim2_1 (copy), _UDim2 (copy), ShieldInactivePosition (copy), SettingsShieldTransparency (copy), SettingsShield (copy), YOffset (copy), NoFFlagResponsiveUnitsDeprecateTenFoot (copy), FFlagLocalizeVersionLabels (copy), GetServerChannelBlocking (copy), ServerResult (ref), GetServerVersion (ref), RunService (copy), HttpRbxApiService (copy), HttpService (copy), CachedPolicyServiceModule (copy), BaseUrl (copy), Inverted (copy), StarterPlayer (copy), Players (copy), RoactModule (copy), RoactAppExperimentModule (copy), IXPService (copy), AppStyleProvider (copy), Dark (copy), MenuBackButtonModule (copy), MenuFrontButtonModule (copy), InGameMenu (copy), AppFonts (copy), Config (copy), UserInputService (copy), FFlagKeepSideSheetOpenBesideMenu (copy), GetSideSheetVisibilityFunction (copy), GetHasRoomForPeoplePageFunction (copy), DoesMenuPageCloseSideSheetFunction (copy), Source (copy), CorePackages (copy), InExperienceAppChatModalModule (copy), SideSheetSystemScrimPolicyModule (copy), ToggleSideSheetFunction (copy), LogSidesheetClosedFunction (copy), FoundationProvider (copy), FoundationModule (copy), UtilsModule (copy), SwitchTabHint (copy), IsSubjectToDesktopPoliciesFunction (copy), SettingsFullScreenTitleBarModule (copy), FFlagSideSheetOpenPeoplePage (copy), GetDidSideSheetOpenWithPeoplePageFunction (copy), GetIsPeoplePageOpenFunction (copy), SetIsMenuShownBesideSideSheetFunction (copy), GetSideSheetAnimationDurationFunction (copy), GetSideSheetDrawerWidthFunction (copy), IsNotFIntSideSheetLoadBehaviorMatch (copy), NominalSideSheetWidth (copy), GetSideSheetMenuPageWidthFunction (copy), GetBesideSideSheetWindowAreaFunction (copy), FFlagClosePeoplePageWhenNoRoomBesideSideSheet (copy), ClosePeoplePageWhenNoRoomBesideSideSheetFunction (copy), VRService (copy), GetSideSheetMenuPageHeightFunction (copy), GetIsMenuShownBesideSideSheetFunction (copy), SignalsModule (copy), GameSettings (copy), DevConsoleMasterModule (copy), IsEnabled (copy), FixReportButtonCutOff (copy), CryoModule (copy), IXPServiceWrapper (copy), ExperienceMenuSessionManagerInstance (copy), ReactPageSignalModule (copy), MouseIconOverrideService (copy), SettingsHubCursorOverride (copy), CheckLeaveGameUpsellCooldown (copy), TweenService (copy), PerfUtilsModule (copy), ContextActionService (copy), LastInputTypeChangedConnection (ref), ChatSelectorModule (copy), FFlagEnableNewBackpack (copy), Features (copy), Flag (ref), DoesMenuStayOpenAloneOnSideSheetReleaseFunction (copy), GetWindowShownBesideSideSheetFunction (copy), IntegrationIds (copy), SetWindowShownBesideSideSheetFunction (copy), PlatformFriendsService (ref), PlatformService (ref), SetDidSideSheetOpenWithPeoplePageFunction (copy), GameInviteModalManager (copy), GameInviteConstants (copy), ShouldDismissPairedSideSheetAfterInviteFunction (copy), InExperienceCapabilities (copy), CapturesPolicy (copy), GetCloudClientServiceFunction (copy), IsSpatialFunction (copy), CapturesAppModule (copy), IsPioneerLaunchFunction (copy), GetSwitchServerStoreFunction (copy), LeaveGameModule (copy), IsAppChatShownBesideSideSheetModule (copy), InExperienceMenuReactModule (copy), InExperienceMenuReactPageModule (copy), tryTranslate (copy), GetServerVersionBlocking (copy), GetPlaceVersionText (copy)
	local Config1 = {
		Visible = false,
		Active = true,
		Pages = { CurrentPage = nil, PageTable = {} },
		MenuStack = {},
		TabHeaders = {},
		BottomBarButtonsComponents = {},
		ResizedConnection = nil,
		BackBarVisibleConnection = nil
	}
	
	if FFlagInfo.EngineFeatureTeleportHistoryButtons then
		Config1.FrontBarVisibleConnection = nil
	end
	Config1.PreferredTransparencyChangedConnection = nil
	Config1.TabConnection = nil
	Config1.LeaveGamePage = require(RobloxGui.Modules.Settings.Pages.LeaveGame)
	Config1.LeaveGameUpsellPage = if FFlagInfo.GetFFlagEnableLeaveGameUpsellEntrypoint() then require(RobloxGui.Modules.Settings.Pages.LeaveGameUpsell.LeaveGameUpsell) else nil
	Config1.ResetCharacterPage = require(RobloxGui.Modules.Settings.Pages.ResetCharacter)
	Config1.SettingsShowSignal = if FFlagInfo.GetFFlagPackagifySettingsShowSignal() then SettingsShowSignal else UtilityModule:CreateSignal()
	Config1.CurrentPageSignal = if FFlagInfo.GetFFlagPackagifySettingsShowSignal() then SettingsUtility.CreateSignal() else UtilityModule:CreateSignal()
	Config1.OpenStateChangedCount = 0
	Config1.BottomButtonFrame = nil
	Config1.addMenuKeyBindings = nil
	Config1.removeMenuKeyBindings = nil
	
	if FFlagInfo.FFlagIEMFocusNavSupportNewButtons then
		Config1.ResumeMenuButton = nil
	end
	Config1.hasMicPermissions = false
	
	if FFlagInfo.GetFFlagEnableLeaveGameUpsellEntrypoint() then
		Config1.checkedUpsell = false
		Config1.leaveGameUpsellProp = ConstantsModule1.PHONE_UPSELL_VALUE_PROP.None
		Config1.sessionStartTime = os.time()
	end
	Config1.isFetchingMicPermissions = true
	
	if FFlagInfo.FFlagAddUILessMode and FFlagInfo.FIntAddUILessModeVariant ~= 0 then
		Config1.uiLessStore = Stores.GetUILessStore(false)
	end
	Config1.PageTitleLabel = nil
	Config1.PageTitleCloseButton = nil
	Config1.PageTitleHeader = nil
	Config1.isMuted = nil
	Config1.lastVoiceRecordingIndicatorTextUpdated = nil
	Config1.playSessionId = ""
	
	if FFlagInfo.EngineFeatureRbxAnalyticsServiceExposePlaySessionId then
		Config1.playSessionId = RbxAnalyticsService:GetPlaySessionId()
	end
	Config1.reactPageAnalytics = ReactPageAnalyticsModule.new()
	local ChangedConnection = nil
	local Connection = nil
	local PoppedMenu = Instance.new("BindableEvent")
	PoppedMenu.Name = "PoppedMenu"
	Config1.PoppedMenu = PoppedMenu.Event
	Config1.ReactPage = nil
	Config1.ReactPage = createReactPage()
	
	local function getCurrentPageName() --[[ Line: 450 | Recovered 7 calls inlined by the compiler ]]
		-- upvalues: Config1 (copy)
		local CurrentPage = Config1.Pages.CurrentPage
		
		return if CurrentPage then CurrentPage.Page.Name else nil
	end
	
	local function shouldShowHubBar(CurrentPage): boolean --[[ Line: 455 | Recovered 6 calls inlined by the compiler ]]
		-- upvalues: Config1 (copy), IsSideSheetEnabledModule (upval)
		local CurrentPage1 = CurrentPage or Config1.Pages.CurrentPage
		
		return if IsSideSheetEnabledModule then CurrentPage1.ShouldShowHubBar == true else CurrentPage1.ShouldShowBottomBar == true
	end
	
	local function updatePageTitleHeader(CurrentPage) --[[ Line: 460 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Config1 (copy), IsSideSheetEnabledModule (upval), shouldShowHubBar (copy)
		if shouldShowHubBar(CurrentPage) and CurrentPage.TabHeader then
			Config1.PageTitleLabel.Text = CurrentPage.TabHeader.TabLabel.Title.Text
		else
			Config1.PageTitleLabel.Text = ""
		end
	end
	
	local function setTabHeaderSelection(p1) --[[ Line: 469 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: FFlagInfo (upval)
		if not FFlagInfo.FFlagIEMTabFocusNav then return end
		local TabHeader = p1:GetTabHeader()
		
		if not TabHeader then return end
		for _, FirstSelectableObject in p1.FirstSelectableObjects do
			FirstSelectableObject.NextSelectionUp = TabHeader
			TabHeader.NextSelectionDown = FirstSelectableObject
		end
	end
	
	local function updateTabHeaderWrapping() --[[ Line: 483 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: FFlagInfo (upval), Config1 (copy)
		if not FFlagInfo.FFlagIEMTabFocusNav then return end
		for _, TabHeader in Config1.TabHeaders do
			TabHeader.NextSelectionLeft = nil
			TabHeader.NextSelectionRight = nil
		end
		local CountTabHeaders = #Config1.TabHeaders
		
		if not (CountTabHeaders < 2) then
			Config1.TabHeaders[1].NextSelectionLeft = Config1.TabHeaders[CountTabHeaders]
			Config1.TabHeaders[CountTabHeaders].NextSelectionRight = Config1.TabHeaders[1]
		end
	end
	
	local function setBottomBarSelection(CurrentPage)
		-- upvalues: Config1 (copy), FFlagInfo (upval)
		if not Config1.BottomButtonFrame and not CurrentPage then return end
		if FFlagInfo.FFlagIEMFocusNavSupportNewButtons and Config1.ResumeMenuButton then
			CurrentPage.PageNextSelectionDown = Config1.ResumeMenuButton
		end
		if FFlagInfo.FFlagIEMTabFocusNav and Config1.BottomButtonFrame then
			local TabHeader = CurrentPage:GetTabHeader()
			local ResumeMenuButton = Config1.ResumeMenuButton
			
			if ResumeMenuButton then
				for i, _ in pairs(Config1.Pages.PageTable) do
					local TabHeader1 = i:GetTabHeader()
					
					if TabHeader1 then
						TabHeader1.NextSelectionUp = ResumeMenuButton
					end
				end
			end
			for _, Gui in Config1.BottomButtonFrame:GetDescendants() do
				if Gui:IsA("GuiObject") and Gui.Selectable then
					Gui.NextSelectionDown = TabHeader
				end
			end
		end
		for _, LastSelectableObject in CurrentPage.LastSelectableObjects do
			Config1.BottomButtonFrame.SelectionBehaviorUp = Enum.SelectionBehavior.Escape
			Config1.BottomButtonFrame.NextSelectionUp = LastSelectableObject
			LastSelectableObject.NextSelectionDown = CurrentPage.PageNextSelectionDown
			
			if FFlagInfo.FFlagIEMFocusNavSupportNewButtons then
				for _, Gui in Config1.BottomButtonFrame:GetDescendants() do
					if Gui:IsA("GuiObject") and Gui.Selectable then
						Gui.NextSelectionUp = LastSelectableObject
					end
				end
			end
		end
		if #CurrentPage.LastSelectableObjects < 1 then
			Config1.BottomButtonFrame.SelectionBehaviorUp = Enum.SelectionBehavior.Stop
			Config1.BottomButtonFrame.NextSelectionUp = nil
			
			if FFlagInfo.FFlagIEMFocusNavSupportNewButtons then
				for _, Gui in Config1.BottomButtonFrame:GetDescendants() do
					if Gui:IsA("GuiObject") and Gui.Selectable then
						Gui.NextSelectionUp = if FFlagInfo.FFlagIEMTabFocusNav then CurrentPage:GetTabHeader() else nil
					end
				end
			end
		end
	end
	
	local function shouldShowBottomBar(CurrentPage): boolean --[[ Line: 549 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Config1 (copy), UtilityModule (upval), ThemeModule (upval)
		local CurrentPage1 = CurrentPage or Config1.Pages.CurrentPage
		
		return (not UtilityModule:IsPortrait() and not UtilityModule:IsSmallTouchScreen() or ThemeModule.AlwaysShowBottomBar()) and (CurrentPage1 ~= nil and CurrentPage1.ShouldShowBottomBar == true)
	end
	
	local function shouldDisableDefaultScroll(p2): boolean
		-- upvalues: Config1 (copy)
		local p3 = p2 or Config1.Pages.CurrentPage
		
		return p3 ~= nil and p3.ShouldDisableDefaultScroll == true
	end
	
	local function setBottomBarBindings() --[[ Line: 566 | Recovered 5 calls inlined by the compiler ]]
		-- upvalues: Config1 (copy)
		if not Config1.Visible then return end
		if Config1.addMenuKeyBindings then
			Config1.addMenuKeyBindings()
		end
		if Config1.BottomButtonFrame then
			Config1.BottomButtonFrame.Visible = true
		end
	end
	
	local function removeBottomBarBindings(p2)
		-- upvalues: Config1 (copy)
		if Config1.removeMenuKeyBindings then
			Config1.removeMenuKeyBindings()
		end
		local OpenStateChangedCount = Config1.OpenStateChangedCount
		
		local function v216() --[[ Line: 586 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: Config1 (upval), OpenStateChangedCount (copy)
			if Config1.OpenStateChangedCount == OpenStateChangedCount and Config1.BottomButtonFrame then
				Config1.BottomButtonFrame.Visible = false
			end
		end
		
		if p2 then
			delay(p2, v216)
			
			return
		end
		v216()
	end
	
	local function hideVoiceUx() --[[ Line: 599 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Config1 (copy)
		local MuteButtonButton = Config1.MuteButtonButton
		
		if MuteButtonButton then
			MuteButtonButton.Visible = false
			MuteButtonButton:Destroy()
		end
	end
	
	local Flag1 = false
	local Connection1 = nil
	
	local function setupVoiceListeners()
		-- upvalues: Flag1 (ref), Config1 (copy), Default (upval), GetCamMicPermissionsModule (upval), Connection1 (ref), OtterModule (upval), RobloxTranslatorModule (upval), hideVoiceUx (copy), tryTranslate (upval)
		if game:GetEngineFeature("VoiceChatSupported") and not Flag1 then
			Flag1 = true
			
			local function showUI()
				-- upvalues: Config1 (upval), Default (upval), GetCamMicPermissionsModule (upval), Connection1 (upval), OtterModule (upval), RobloxTranslatorModule (upval), tryTranslate (upval)
				Config1.VoiceRecordingText.Visible = true
				Default:getService().StateChanged:Connect(function(_, NewState)
					-- upvalues: Config1 (upval)
					if NewState == Enum.VoiceChatState.Joined then
						Config1.VoiceRecordingText.Visible = true
					end
				end)
				Default:SetupParticipantListeners()
				GetCamMicPermissionsModule(function(p2)
					-- upvalues: Config1 (upval)
					Config1.hasMicPermissions = p2.hasMicPermissions
				end, nil, true, "PermissionsButtons.getPermissions")
				Connection1 = Default.muteChanged.Event:Connect(function(IsMuted)
					-- upvalues: Config1 (upval), OtterModule (upval), RobloxTranslatorModule (upval), tryTranslate (upval)
					Config1.isMuted = IsMuted
					Config1.lastVoiceRecordingIndicatorTextUpdated = tick()
					Config1.voiceRecordingIndicatorTextMotor:setGoal(OtterModule.instant(0))
					
					if Config1.isMuted then
						local VoiceRecordingText = Config1.VoiceRecordingText
						local InGameCommonUILabelMicOff = tryTranslate("InGame.CommonUI.Label.MicOff", "Mic Off")
						VoiceRecordingText.Text = InGameCommonUILabelMicOff
					else
						local VoiceRecordingText1 = Config1.VoiceRecordingText
						local InGameCommonUILabelMicOnRecording = tryTranslate("InGame.CommonUI.Label.MicOnRecording", "Mic On (recording audio)")
						VoiceRecordingText1.Text = InGameCommonUILabelMicOnRecording
					end
				end)
			end
			
			local function hideUI()
				-- upvalues: Config1 (upval), Connection1 (upval), hideVoiceUx (upval)
				Config1.VoiceRecordingText.Visible = false
				hideVoiceUx()
				if Connection1 then
					Connection1:Disconnect()
				end
			end
			
			if Default.voiceUIVisible then
				showUI()
			end
			Default.showVoiceUI.Event:Connect(showUI)
			Default.hideVoiceUI.Event:Connect(hideUI)
		end
	end
	
	if not SettingsHubRaceConditionFix then
		setupVoiceListeners()
	end
	function Config1:GetRespawnBehaviour()
		-- upvalues: Config1 (copy)
		return Config1:GetExperienceControlStore().getCanRespawn(false), Config1:GetExperienceControlStore().getCustomRespawnCallback(false)
	end
	
	Config1.RespawnBehaviourChangedEvent = Instance.new("BindableEvent")
	StarterGui:RegisterSetCore("ResetButtonCallback", function(Enabled)
		-- upvalues: Config1 (copy), IsSideSheetEnabledModule (upval), InExperienceSideSheetModule (upval)
		local IsBindableEvent = typeof(Enabled) == "Instance" and Enabled:IsA("BindableEvent")
		
		if IsBindableEvent or type(Enabled) == "boolean" then
			Config1.ResetCharacterPage:SetResetCallback(Enabled)
		else
			warn("ResetButtonCallback must be set to a BindableEvent or a boolean")
		end
		local CanRespawn = Config1:GetExperienceControlStore().getCanRespawn(false)
		
		if Enabled == false then
			Config1:GetExperienceControlStore().setCanRespawn(false)
			
			if IsSideSheetEnabledModule then
				InExperienceSideSheetModule.setIsRespawnEnabled(false)
			end
		elseif not CanRespawn and (IsBindableEvent or Enabled == true) then
			Config1:GetExperienceControlStore().setCanRespawn(true)
			
			if IsSideSheetEnabledModule then
				InExperienceSideSheetModule.setIsRespawnEnabled(true)
			end
		end
		if IsBindableEvent then
			Config1:GetExperienceControlStore().setCustomRespawnCallback(Enabled)
		end
		Config1.RespawnBehaviourChangedEvent:Fire(Config1:GetExperienceControlStore().getCanRespawn(false), Config1:GetExperienceControlStore().getCustomRespawnCallback(false))
	end)
	StarterGui:RegisterGetCore("ResetButtonCallback", function()
		-- upvalues: Config1 (copy)
		local RespawnBehaviour, _ = Config1:GetRespawnBehaviour()
		
		return RespawnBehaviour
	end)
	local Callback1 = nil
	local Signal, Signal2 = CreateSignalFunction(true)
	local Signal1, Signal2_1 = CreateSignalFunction(nil)
	
	function Config1:GetExperienceControlStore()
		-- upvalues: Signal (copy), Signal1 (copy), Signal2 (copy), Signal2_1 (copy), Config1 (copy), FFlagInfo (upval), ConstantsModule1 (upval), TelemetryService (upval), MenuLeaveGameTelemetryConfigModule (upval), MenuResetCharacterTelemetryConfigModule (upval), RbxAnalyticsService (upval), ConstantsModule (upval), MenuResumeTelemetryConfigModule (upval)
		return {
			getCanRespawn = Signal,
			getCustomRespawnCallback = Signal1,
			setCanRespawn = Signal2,
			setCustomRespawnCallback = Signal2_1,
			onLeaveGame = function(Source)
				-- upvalues: Config1 (upval), FFlagInfo (upval), ConstantsModule1 (upval), TelemetryService (upval), MenuLeaveGameTelemetryConfigModule (upval)
				if not Config1:GetVisibility() then return end
				Config1:AddToMenuStack(Config1.Pages.CurrentPage)
				Config1.HubBar.Visible = false
				
				if FFlagInfo.GetFFlagEnableLeaveGameUpsellEntrypoint() and Config1.leaveGameUpsellProp ~= ConstantsModule1.PHONE_UPSELL_VALUE_PROP.None then
					Config1:SwitchToPage(Config1.LeaveGameUpsellPage, false)
				else
					Config1:SwitchToPage(Config1.LeaveGamePage, false, nil, true)
				end
				TelemetryService:LogCounter(MenuLeaveGameTelemetryConfigModule, { customFields = { source = Source } })
			end,
			onRespawn = function(Source)
				-- upvalues: Signal (upval), Config1 (upval), TelemetryService (upval), MenuResetCharacterTelemetryConfigModule (upval)
				if Signal(false) then
					Config1:AddToMenuStack(Config1.Pages.CurrentPage)
					Config1.HubBar.Visible = false
					Config1:SwitchToPage(Config1.ResetCharacterPage, false, nil, true)
					TelemetryService:LogCounter(MenuResetCharacterTelemetryConfigModule, { customFields = { source = Source } })
				end
			end,
			onResume = function(Source)
				-- upvalues: FFlagInfo (upval), Config1 (upval), RbxAnalyticsService (upval), ConstantsModule (upval), TelemetryService (upval), MenuResumeTelemetryConfigModule (upval)
				if FFlagInfo.FFlagAddUILessMode then
					Config1:SetVisibility(false, nil, nil, nil, Source)
				else
					Config1:SetVisibility(false)
				end
				if FFlagInfo.FFlagAddUILessMode and FFlagInfo.FIntAddUILessModeVariant ~= 0 and Config1.uiLessStore.getUILessModeEnabled(false) then
					Config1.uiLessStore.setUIVisible(false)
				end
				RbxAnalyticsService:SetRBXEventStream(ConstantsModule.AnalyticsTargetName, ConstantsModule.AnalyticsResumeGameName, ConstantsModule.AnalyticsMenuActionName, {
					source = Source,
					playsessionid = Config1.playSessionId,
					universeid = tostring(game.GameId)
				})
				TelemetryService:LogCounter(MenuResumeTelemetryConfigModule, { customFields = { source = Source } })
			end
		}
	end
	
	local function mountMenuButtons()
		-- upvalues: Config1 (copy), ReactRobloxModule (upval), ReactModule (upval), MenuButtonsContainerModule (upval), FlagsModule (upval), FFlagInfo (upval), GuiService (upval)
		if not Config1.BottomButtonFrameRoot then
			local ExperienceControlStore = Config1:GetExperienceControlStore()
			Config1.BottomButtonFrameRoot = ReactRobloxModule.createRoot(Config1.BottomButtonFrame)
			Config1.BottomButtonFrameRoot:render(ReactModule.createElement(MenuButtonsContainerModule, {
				onLeaveGame = ExperienceControlStore.onLeaveGame,
				onRespawn = ExperienceControlStore.onRespawn,
				onResume = ExperienceControlStore.onResume,
				setAddMenuKeyBindings = function(AddMenuKeyBindings)
					-- upvalues: Config1 (upval)
					Config1.addMenuKeyBindings = AddMenuKeyBindings
				end,
				setRemoveMenuKeyBindings = function(RemoveMenuKeyBindings)
					-- upvalues: Config1 (upval)
					Config1.removeMenuKeyBindings = RemoveMenuKeyBindings
				end,
				getVisibility = function()
					-- upvalues: Config1 (upval)
					return Config1.GetVisibility()
				end,
				getCanRespawn = ExperienceControlStore.getCanRespawn,
				currentPageChangeSignal = if FlagsModule.FFlagAddTraversalHistoryReactMenuButtons then Config1.CurrentPageSignal else nil,
				setResumeMenuButton = if FFlagInfo.FFlagIEMFocusNavSupportNewButtons then function(ResumeMenuButton)
					-- upvalues: Config1 (upval), FFlagInfo (upval), GuiService (upval)
					Config1.ResumeMenuButton = ResumeMenuButton
					
					if FFlagInfo.FFlagIEMFocusNavSupportNewButtons and (not GuiService.SelectedCoreObject or not GuiService.SelectedCoreObject:IsDescendantOf(Config1.Shield)) then
						GuiService.SelectedCoreObject = ResumeMenuButton
					end
				end else nil
			}))
		end
	end
	
	local function unmountMenuButtons() --[[ Line: 810 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Config1 (copy)
		if Config1.BottomButtonFrameRoot then
			Config1.BottomButtonFrameRoot:unmount()
			Config1.BottomButtonFrameRoot = nil
		end
	end
	
	local function createGui()
		-- upvalues: UtilityModule (upval), Config1 (copy), CreateFunction (upval), _UDim2_1 (upval), _UDim2 (upval), RobloxGui (upval), ShieldInactivePosition (upval), SettingsShieldTransparency (upval), SettingsShield (upval), YOffset (upval), FFlagInfo (upval), ThemeModule (upval), NoFFlagResponsiveUnitsDeprecateTenFoot (upval), FFlagLocalizeVersionLabels (upval), RobloxTranslatorModule (upval), GetServerChannelBlocking (upval), ServerResult (upval), GetServerVersion (upval), RunService (upval), HttpRbxApiService (upval), HttpService (upval), CachedPolicyServiceModule (upval), BaseUrl (upval), Inverted (upval), StarterPlayer (upval), Players (upval), RbxAnalyticsService (upval), ConstantsModule (upval), GuiService (upval), GetCamMicPermissionsModule (upval), Default (upval), IsSideSheetEnabledModule (upval), RoactModule (upval), RoactAppExperimentModule (upval), IXPService (upval), AppStyleProvider (upval), Dark (upval), MenuBackButtonModule (upval), MenuFrontButtonModule (upval), InGameMenu (upval), AppFonts (upval), OtterModule (upval), Config (upval), UserInputService (upval), Callback1 (ref), FFlagKeepSideSheetOpenBesideMenu (upval), GetSideSheetVisibilityFunction (upval), GetHasRoomForPeoplePageFunction (upval), DoesMenuPageCloseSideSheetFunction (upval), Source (upval), CorePackages (upval), InExperienceAppChatModalModule (upval), SideSheetSystemScrimPolicyModule (upval), ToggleSideSheetFunction (upval), LogSidesheetClosedFunction (upval), ReactRobloxModule (upval), ReactModule (upval), FoundationProvider (upval), FoundationModule (upval), UtilsModule (upval), SwitchTabHint (upval), IsSubjectToDesktopPoliciesFunction (upval), SettingsFullScreenTitleBarModule (upval), getCurrentPageName (copy), tryTranslate (upval), GetServerVersionBlocking (upval), GetPlaceVersionText (upval)
		local A: number = if UtilityModule:IsSmallTouchScreen() then 5 else 0
		Config1.ClippingShield = CreateFunction("Frame")({
			Name = "SettingsClippingShield",
			BorderSizePixel = 0,
			ClipsDescendants = true,
			BackgroundTransparency = 1,
			Visible = true,
			ZIndex = 2,
			Size = _UDim2_1,
			Position = _UDim2,
			Parent = RobloxGui
		})
		Config1.CanvasGroup = CreateFunction("CanvasGroup")({
			Name = "CanvasGroup",
			BackgroundTransparency = 1,
			GroupTransparency = 0,
			Visible = false,
			Size = UDim2.fromScale(1, 1),
			Parent = Config1.ClippingShield
		})
		Config1.Shield = CreateFunction("ImageButton")({
			Name = "SettingsShield",
			BorderSizePixel = 0,
			Visible = false,
			Active = true,
			ZIndex = 2,
			Size = UDim2.new(1, 0, 1, 0),
			Position = ShieldInactivePosition,
			BackgroundTransparency = SettingsShieldTransparency,
			BackgroundColor3 = SettingsShield,
			Parent = Config1.ClippingShield
		})
		Config1.VRShield = CreateFunction("Frame")({
			Name = "VRBackground",
			BorderSizePixel = 0,
			Visible = false,
			Parent = Config1.Shield,
			BackgroundColor3 = SettingsShield,
			BackgroundTransparency = SettingsShieldTransparency,
			Position = UDim2.new(0, -4, 0, 24),
			Size = UDim2.new(1, 8, 1, -40)
		})
		local CoreScriptVersionEnabledEngineFeature = game:GetEngineFeature("CoreScriptVersionEnabled")
		
		if CoreScriptVersionEnabledEngineFeature then
			Config1.VersionContainer = CreateFunction("ScrollingFrame")({
				Name = "VersionContainer",
				BorderSizePixel = 0,
				AutoLocalize = false,
				ScrollBarThickness = 0,
				ZIndex = 5,
				Visible = false,
				Parent = Config1.Shield,
				CanvasSize = UDim2.new(0, 0, 0, YOffset),
				BackgroundColor3 = SettingsShield,
				BackgroundTransparency = SettingsShieldTransparency,
				Position = UDim2.new(0, 0, 1, 0),
				Size = UDim2.new(1, 0, 0, YOffset),
				AnchorPoint = Vector2.new(0, 1),
				ScrollingDirection = Enum.ScrollingDirection.X
			})
		else
			Config1.VersionContainer = CreateFunction("Frame")({
				Name = "VersionContainer",
				BorderSizePixel = 0,
				AutoLocalize = false,
				ZIndex = 5,
				Visible = false,
				Parent = Config1.Shield,
				BackgroundColor3 = SettingsShield,
				BackgroundTransparency = SettingsShieldTransparency,
				Position = UDim2.new(0, 0, 1, 0),
				Size = UDim2.new(1, 0, 0, YOffset),
				AnchorPoint = Vector2.new(0, 1)
			})
		end
		local Object = CreateFunction("UIListLayout")({
			Name = "VersionContainer",
			Parent = Config1.VersionContainer,
			Padding = UDim.new(0, 6),
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder
		})
		
		local function addSizeToLabel(Label) --[[ Line: 928 | Recovered 8 calls inlined by the compiler ]]
			-- upvalues: CoreScriptVersionEnabledEngineFeature (copy), YOffset (upval)
			local _UDim2 = UDim2.new(0.2, -6, 1, 0)
			Label.Size = CoreScriptVersionEnabledEngineFeature and UDim2.new(0, Label.TextBounds.X + 6, 0, YOffset) or _UDim2
		end
		
		if FFlagInfo.GetFFlagDisplayServerChannel() then
			Config1.ServerChannelLabel = CreateFunction("TextLabel")({
				Name = "ServerChannelLabel",
				LayoutOrder = 3,
				BackgroundTransparency = 1,
				Text = "Server Channel: ...",
				ZIndex = 5,
				Parent = Config1.VersionContainer,
				TextColor3 = Color3.new(1, 1, 1),
				TextSize = ThemeModule.textSize(if NoFFlagResponsiveUnitsDeprecateTenFoot then 28 elseif UtilityModule:IsSmallTouchScreen() then 14 else 20),
				Font = ThemeModule.font(Enum.Font.SourceSans, "SettingsHub"),
				TextXAlignment = Enum.TextXAlignment.Center,
				TextYAlignment = Enum.TextYAlignment.Center
			})
			spawn(function()
				-- upvalues: FFlagLocalizeVersionLabels (upval), RobloxTranslatorModule (upval), Config1 (upval), GetServerChannelBlocking (upval), CoreScriptVersionEnabledEngineFeature (copy), YOffset (upval), addSizeToLabel (copy), tryTranslate (upval)
				local InGameHelpMenuLabelServerChannel = "Server Channel: "
				
				if FFlagLocalizeVersionLabels then
					InGameHelpMenuLabelServerChannel = tryTranslate("InGame.HelpMenu.Label.ServerChannel", "Server Channel: ")
				end
				Config1.ServerChannelLabel.Text = InGameHelpMenuLabelServerChannel .. GetServerChannelBlocking()
				local ServerChannelLabel = Config1.ServerChannelLabel
				addSizeToLabel(ServerChannelLabel)
				Config1.ServerChannelLabel.TextScaled = not (CoreScriptVersionEnabledEngineFeature or Config1.ServerChannelLabel.TextFits)
			end)
		end
		Config1.ServerVersionLabel = CreateFunction("TextLabel")({
			Name = "ServerVersionLabel",
			LayoutOrder = 2,
			BackgroundTransparency = 1,
			Text = "Server Version: ...",
			ZIndex = 5,
			Parent = Config1.VersionContainer,
			TextColor3 = Color3.new(1, 1, 1),
			TextSize = ThemeModule.textSize(if NoFFlagResponsiveUnitsDeprecateTenFoot then 28 elseif UtilityModule:IsSmallTouchScreen() then 14 else 20),
			Font = ThemeModule.font(Enum.Font.SourceSans, "SettingsHub"),
			TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Center
		})
		spawn(function()
			-- upvalues: FFlagLocalizeVersionLabels (upval), RobloxTranslatorModule (upval), Config1 (upval), ServerResult (upval), GetServerVersion (upval), CoreScriptVersionEnabledEngineFeature (copy), YOffset (upval), addSizeToLabel (copy), tryTranslate (upval), GetServerVersionBlocking (upval)
			local InGameHelpMenuLabelServerVersion = "Server Version: "
			
			if FFlagLocalizeVersionLabels then
				InGameHelpMenuLabelServerVersion = tryTranslate("InGame.HelpMenu.Label.ServerVersion", "Server Version: ")
			end
			local ServerVersionLabel = Config1.ServerVersionLabel
			local InGameHelpMenuLabelServerVersion1: string = InGameHelpMenuLabelServerVersion
			local ServerVersionBlocking = GetServerVersionBlocking()
			ServerVersionLabel.Text = InGameHelpMenuLabelServerVersion1 .. ServerVersionBlocking
			local ServerVersionLabel1 = Config1.ServerVersionLabel
			addSizeToLabel(ServerVersionLabel1)
			Config1.ServerVersionLabel.TextScaled = not (CoreScriptVersionEnabledEngineFeature or Config1.ServerVersionLabel.TextFits)
		end)
		local InGameHelpMenuLabelClientVersion = "Client Version: "
		
		if FFlagLocalizeVersionLabels then
			InGameHelpMenuLabelClientVersion = tryTranslate("InGame.HelpMenu.Label.ClientVersion", "Client Version: ")
		end
		local RobloxVersion = RunService:GetRobloxVersion()
		local Success, Result = pcall(function()
			-- upvalues: RunService (upval)
			return RunService.ClientGitHash
		end)
		
		if Success then
			RobloxVersion = string.format("%s (%.6s)", RobloxVersion, Result)
		end
		Config1.ClientVersionLabel = CreateFunction("TextLabel")({
			Name = "ClientVersionLabel",
			LayoutOrder = 1,
			BackgroundTransparency = 1,
			ZIndex = 5,
			Parent = Config1.VersionContainer,
			TextColor3 = Color3.new(1, 1, 1),
			TextSize = ThemeModule.textSize(if NoFFlagResponsiveUnitsDeprecateTenFoot then 28 elseif UtilityModule:IsSmallTouchScreen() then 14 else 20),
			Text = InGameHelpMenuLabelClientVersion .. RobloxVersion,
			Font = ThemeModule.font(Enum.Font.SourceSans, "SettingsHub"),
			TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Center
		})
		local ClientVersionLabel = Config1.ClientVersionLabel
		addSizeToLabel(ClientVersionLabel)
		Config1.ClientVersionLabel.TextScaled = not (CoreScriptVersionEnabledEngineFeature or Config1.ClientVersionLabel.TextFits)
		Config1.PlaceVersionLabel = CreateFunction("TextLabel")({
			Name = "PlaceVersionLabel",
			BackgroundTransparency = 1,
			LayoutOrder = 3,
			Text = "Place Version: ...",
			ZIndex = 5,
			Parent = Config1.VersionContainer,
			TextColor3 = Color3.new(1, 1, 1),
			TextSize = ThemeModule.textSize(if NoFFlagResponsiveUnitsDeprecateTenFoot then 28 elseif UtilityModule:IsSmallTouchScreen() then 14 else 20),
			Font = ThemeModule.font(Enum.Font.SourceSans, "SettingsHub"),
			TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Center
		})
		
		local function setPlaceVersionText()
			-- upvalues: FFlagLocalizeVersionLabels (upval), RobloxTranslatorModule (upval), Config1 (upval), FFlagInfo (upval), HttpRbxApiService (upval), HttpService (upval), CoreScriptVersionEnabledEngineFeature (copy), YOffset (upval), addSizeToLabel (copy), tryTranslate (upval), GetPlaceVersionText (upval)
			local InGameHelpMenuLabelPlaceVersion = "Place Version: "
			
			if FFlagLocalizeVersionLabels then
				InGameHelpMenuLabelPlaceVersion = tryTranslate("InGame.HelpMenu.Label.PlaceVersion", "Place Version: ")
			end
			local PlaceVersionLabel = Config1.PlaceVersionLabel
			local InGameHelpMenuLabelPlaceVersion1: string = InGameHelpMenuLabelPlaceVersion
			local PlaceVersionText = GetPlaceVersionText()
			PlaceVersionLabel.Text = InGameHelpMenuLabelPlaceVersion1 .. PlaceVersionText
			local PlaceVersionLabel1 = Config1.PlaceVersionLabel
			addSizeToLabel(PlaceVersionLabel1)
			Config1.PlaceVersionLabel.TextScaled = not (CoreScriptVersionEnabledEngineFeature or Config1.PlaceVersionLabel.TextFits)
		end
		
		game:GetPropertyChangedSignal("PlaceVersion"):Connect(setPlaceVersionText)
		spawn(setPlaceVersionText)
		
		if not CachedPolicyServiceModule:IsSubjectToChinaPolicies() then
			Config1.EnvironmentLabel = CreateFunction("TextLabel")({
				Name = "EnvironmentLabel",
				BackgroundTransparency = 1,
				LayoutOrder = 4,
				ZIndex = 5,
				Parent = Config1.VersionContainer,
				AnchorPoint = Vector2.new(0.5, 0),
				TextColor3 = Color3.new(1, 1, 1),
				TextSize = ThemeModule.textSize(if NoFFlagResponsiveUnitsDeprecateTenFoot then 28 elseif UtilityModule:IsSmallTouchScreen() then 14 else 20),
				Text = BaseUrl,
				Font = ThemeModule.font(Enum.Font.SourceSans, "SettingsHub"),
				TextXAlignment = Enum.TextXAlignment.Center,
				TextYAlignment = Enum.TextYAlignment.Center,
				Visible = Inverted
			})
			local EnvironmentLabel = Config1.EnvironmentLabel
			addSizeToLabel(EnvironmentLabel)
			Config1.EnvironmentLabel.TextScaled = not (CoreScriptVersionEnabledEngineFeature or Config1.EnvironmentLabel.TextFits)
		end
		if game:GetEngineFeature("GetPlaySessionIdEnabled") then
			local PlaySessionId = game:GetPlaySessionId()
			
			if PlaySessionId ~= "" then
				local InGameHelpMenuLabelPlaySessionId = if RobloxTranslatorModule then RobloxTranslatorModule:FormatByKey("InGame.HelpMenu.Label.PlaySessionId", { RBX_STR = PlaySessionId }) else "PlaySessionId: " .. PlaySessionId
				Config1.PlaySessionIdLabel = CreateFunction("TextLabel")({
					Name = "PlaySessionIdLabel",
					BackgroundTransparency = 1,
					LayoutOrder = 5,
					ZIndex = 5,
					Parent = Config1.VersionContainer,
					TextColor3 = Color3.new(1, 1, 1),
					TextSize = ThemeModule.textSize(if NoFFlagResponsiveUnitsDeprecateTenFoot then 28 elseif UtilityModule:IsSmallTouchScreen() then 14 else 20),
					Text = InGameHelpMenuLabelPlaySessionId,
					Font = ThemeModule.font(Enum.Font.SourceSans, "SettingsHub"),
					TextXAlignment = Enum.TextXAlignment.Center,
					TextYAlignment = Enum.TextYAlignment.Center
				})
				local PlaySessionIdLabel = Config1.PlaySessionIdLabel
				addSizeToLabel(PlaySessionIdLabel)
				Config1.PlaySessionIdLabel.TextScaled = not Config1.PlaySessionIdLabel.TextFits
			end
		end
		local function getOverridesPlayerScripts()
			-- upvalues: FFlagInfo (upval), StarterPlayer (upval), FFlagLocalizeVersionLabels (upval), RobloxTranslatorModule (upval)
			if FFlagInfo.EngineFeaturePlayerScriptStatusProperty then
				return ({
					[0] = "Unknown",
					[1] = "v3 Custom",
					[2] = "v3 Default",
					[3] = "v1 Custom",
					[4] = "v2 Default",
					[5] = "v2 Custom"
				})[StarterPlayer.PlayerModuleStatus]
			end
			local StarterPlayerScripts = StarterPlayer:WaitForChild("StarterPlayerScripts", if FFlagInfo.FFlagRemoveLoadingTimeout then math.huge else nil)
			local PlayerScriptsLoader = StarterPlayerScripts:FindFirstChild("PlayerScriptsLoader")
			local PlayerModule = StarterPlayerScripts:FindFirstChild("PlayerModule")
			
			if not PlayerModule or not PlayerScriptsLoader or PlayerModule.Archivable then
				local CameraScript = StarterPlayerScripts:FindFirstChild("CameraScript")
				local ControlScript = StarterPlayerScripts:FindFirstChild("ControlScript")
				
				if CameraScript or ControlScript then
					if not FFlagLocalizeVersionLabels then
						return "Custom Old"
					elseif RobloxTranslatorModule then
						local Success2, Result2 = pcall(RobloxTranslatorModule.FormatByKey, RobloxTranslatorModule, "InGame.CommonUI.Label.CustomOld")
						
						return if Success2 then Result2 else "Custom Old"
					else
						return "Custom Old"
					end
				elseif not FFlagLocalizeVersionLabels then
					return "Custom"
				elseif RobloxTranslatorModule then
					local Success3, Result3 = pcall(RobloxTranslatorModule.FormatByKey, RobloxTranslatorModule, "InGame.CommonUI.Label.Custom")
					
					return if Success3 then Result3 else "Custom"
				else
					return "Custom"
				end
			elseif PlayerScriptsLoader.Archivable then
				if not FFlagLocalizeVersionLabels then
					return "Possibly Custom"
				elseif RobloxTranslatorModule then
					local Success, Result = pcall(RobloxTranslatorModule.FormatByKey, RobloxTranslatorModule, "InGame.CommonUI.Label.PossiblyCustom")
					
					return if Success then Result else "Possibly Custom"
				else
					return "Possibly Custom"
				end
			elseif not FFlagLocalizeVersionLabels then
				return "Default"
			elseif RobloxTranslatorModule then
				local Success1, Result1 = pcall(RobloxTranslatorModule.FormatByKey, RobloxTranslatorModule, "InGame.CommonUI.Label.Default")
				
				return if Success1 then Result1 else "Default"
			else
				return "Default"
			end
		end
		
		Config1.OverridesPlayerScriptsLabel = CreateFunction("TextLabel")({
			Name = "OverridesPlayerScriptsLabel",
			BackgroundTransparency = 1,
			LayoutOrder = 5,
			Text = "PlayerScripts: ",
			ZIndex = 5,
			Visible = false,
			Parent = Config1.VersionContainer,
			AnchorPoint = Vector2.new(0.5, 0),
			TextColor3 = Color3.new(1, 1, 1),
			TextSize = ThemeModule.textSize(if NoFFlagResponsiveUnitsDeprecateTenFoot then 28 elseif UtilityModule:IsSmallTouchScreen() then 14 else 20),
			Font = ThemeModule.font(Enum.Font.SourceSans, "SettingsHub"),
			TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Center
		})
		spawn(function()
			-- upvalues: RobloxGui (upval), Players (upval), FFlagInfo (upval), StarterPlayer (upval), FFlagLocalizeVersionLabels (upval), RobloxTranslatorModule (upval), getOverridesPlayerScripts (copy), RbxAnalyticsService (upval), ConstantsModule (upval), Config1 (upval), Inverted (upval), CoreScriptVersionEnabledEngineFeature (copy), YOffset (upval), addSizeToLabel (copy), tryTranslate (upval)
			local PlayerPermissionsModule = require(RobloxGui.Modules.PlayerPermissionsModule)
			
			if not Players.LocalPlayer then
				Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
			end
			if FFlagInfo.FFlagWaitPlayerModuleStatus and StarterPlayer.PlayerModuleStatus == 0 then
				StarterPlayer:GetPropertyChangedSignal("PlayerModuleStatus"):Wait()
			end
			local InGameHelpMenuLabelPlayerScripts = "PlayerScripts: "
			
			if FFlagLocalizeVersionLabels then
				InGameHelpMenuLabelPlayerScripts = tryTranslate("InGame.HelpMenu.Label.PlayerScripts", "PlayerScripts: ")
			end
			local OverridesPlayerScripts = getOverridesPlayerScripts()
			RbxAnalyticsService:setRBXEventStream(ConstantsModule.AnalyticsTargetName, "player_scripts_status", "player_scripts_status_action", {
				defaultPlayerScripts = if FFlagInfo.EngineFeaturePlayerScriptStatusProperty then OverridesPlayerScripts == "v3 Default" else OverridesPlayerScripts == "Default",
				placeID = tostring(game.PlaceId),
				rawValue = if FFlagInfo.GetFFlagNewEventIngestPlayerScriptsDimensions() then OverridesPlayerScripts else nil,
				context = if FFlagInfo.GetFFlagNewEventIngestPlayerScriptsDimensions() then "IGMv1" else nil
			})
			Config1.OverridesPlayerScriptsLabel.Text = InGameHelpMenuLabelPlayerScripts .. OverridesPlayerScripts
			Config1.OverridesPlayerScriptsLabel.Visible = Inverted or PlayerPermissionsModule.IsPlayerAdminAsync(Players.LocalPlayer)
			local OverridesPlayerScriptsLabel = Config1.OverridesPlayerScriptsLabel
			addSizeToLabel(OverridesPlayerScriptsLabel)
			Config1.OverridesPlayerScriptsLabel.TextScaled = not (CoreScriptVersionEnabledEngineFeature or Config1.OverridesPlayerScriptsLabel.TextFits)
		end)
		
		if CoreScriptVersionEnabledEngineFeature then
			local InGameHelpMenuLabelClientCoreScriptVersion = "Client CoreScript Version: "
			
			if FFlagLocalizeVersionLabels then
				InGameHelpMenuLabelClientCoreScriptVersion = tryTranslate("InGame.HelpMenu.Label.ClientCoreScriptVersion", "Client CoreScript Version: ")
			end
			local TextLabel = CreateFunction("TextLabel")
			local TextSizeFunction = ThemeModule.textSize
			local B: number = if NoFFlagResponsiveUnitsDeprecateTenFoot then 28 elseif UtilityModule:IsSmallTouchScreen() then 14 else 20
			Config1.CoreScriptVersionLabel = TextLabel({
				Name = "CoreScriptVersionLabel",
				LayoutOrder = 6,
				BackgroundTransparency = 1,
				ZIndex = 5,
				Parent = Config1.VersionContainer,
				TextColor3 = Color3.new(1, 1, 1),
				TextSize = TextSizeFunction(B),
				Text = InGameHelpMenuLabelClientCoreScriptVersion .. RunService:GetCoreScriptVersion(),
				Font = ThemeModule.font(Enum.Font.SourceSans, "SettingsHub"),
				TextXAlignment = Enum.TextXAlignment.Center,
				TextYAlignment = Enum.TextYAlignment.Center
			})
			local CoreScriptVersionLabel = Config1.CoreScriptVersionLabel
			addSizeToLabel(CoreScriptVersionLabel)
			local VersionContainer = Config1.VersionContainer
			Object:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
				-- upvalues: VersionContainer (copy), Object (copy), YOffset (upval)
				VersionContainer.CanvasSize = UDim2.new(0, Object.AbsoluteContentSize.X, 0, YOffset)
			end)
		end
		Config1.Modal = CreateFunction("TextButton")({
			Name = "Modal",
			BackgroundTransparency = 1,
			Modal = true,
			Text = "",
			Selectable = false,
			Position = UDim2.new(0, 0, 1, -1),
			Size = UDim2.new(1, 0, 1, 0),
			Parent = Config1.Shield
		})
		
		if FFlagInfo.FFlagSettingsHubIndependentBackgroundVisibility then
			Config1.DarkenBackground = CreateFunction("ImageButton")({
				Name = "DarkenBackground",
				BackgroundTransparency = 1,
				AutoButtonColor = false,
				Visible = false,
				ZIndex = Config1.Shield.ZIndex - 1,
				BackgroundColor3 = if FFlagInfo.isInExperienceUIVREnabled then Config1.SettingsUIDelegate:getDarkBackgroundTheme().Color else ThemeModule.color("DarkenBackground"),
				Size = UDim2.new(1, 0, 1, 0),
				Parent = Config1.ClippingShield
			})
		else
			Config1.DarkenBackground = CreateFunction("Frame")({
				Name = "DarkenBackground",
				BackgroundTransparency = 1,
				ZIndex = Config1.Shield.ZIndex - 1,
				BackgroundColor3 = ThemeModule.color("DarkenBackground"),
				Size = UDim2.new(1, 0, 1, 0),
				Parent = Config1.ClippingShield
			})
		end
		local MenuContainerPositionResult = ThemeModule.MenuContainerPosition(Config1.SettingsUIDelegate)
		Config1.MenuContainer = CreateFunction("ImageButton")({
			Name = "MenuContainer",
			ZIndex = Config1.Shield.ZIndex,
			BackgroundTransparency = ThemeModule.transparency("MenuContainer", 1),
			BackgroundColor3 = ThemeModule.color("MenuContainer"),
			Position = MenuContainerPositionResult.Position,
			Size = MenuContainerPositionResult.Size,
			AnchorPoint = MenuContainerPositionResult.AnchorPoint,
			AutomaticSize = MenuContainerPositionResult.AutomaticSize,
			Parent = Config1.Shield
		})
		Config1.ReactPage.Parent = Config1.MenuContainer
		Config1.Page = CreateFunction("Frame")({
			Name = "Page",
			BackgroundTransparency = 1,
			AutomaticSize = Enum.AutomaticSize.XY,
			Parent = Config1.MenuContainer
		})
		Config1.Page.SelectionGroup = true
		Config1.Page.SelectionBehaviorUp = Enum.SelectionBehavior.Stop
		Config1.Page.SelectionBehaviorDown = Enum.SelectionBehavior.Stop
		Config1.Page.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop
		Config1.Page.SelectionBehaviorRight = Enum.SelectionBehavior.Stop
		local Page = Config1.Page
		Config1.MenuContainerPadding = CreateFunction("UIPadding")({ Parent = Page })
		
		if not NoFFlagResponsiveUnitsDeprecateTenFoot then
			local _ = GuiService:GetGuiInset().Y
			Config1.MenuContainerPadding.PaddingTop = UDim.new(0, 0)
		end
		local HubPaddingResult = ThemeModule.HubPadding()
		Config1.MenuContainer.AutoButtonColor = false
		Config1.MenuContainerPadding.PaddingLeft = HubPaddingResult.PaddingLeft
		Config1.MenuContainerPadding.PaddingRight = HubPaddingResult.PaddingRight
		Config1.MenuContainerPadding.PaddingBottom = HubPaddingResult.PaddingBottom
		Config1.MenuContainerPadding.PaddingTop = HubPaddingResult.PaddingTop
		CreateFunction("UICorner")({
			CornerRadius = ThemeModule.MenuContainerCornerRadius,
			Parent = Config1.MenuContainer
		})
		GetCamMicPermissionsModule(function(p2)
			-- upvalues: Config1 (upval)
			Config1.hasMicPermissions = p2.hasMicPermissions
			Config1.isFetchingMicPermissions = false
		end, nil, true)
		Config1.SettingsShowSignal:connect(function(p2)
			-- upvalues: Default (upval), FFlagInfo (upval), Config1 (upval)
			if p2 then
				if Default:IsSeamlessVoice() and not Default.voiceUIVisible then
					if FFlagInfo.FFlagVoiceRewarmTelemetry then
						local ConnectDisconnectButtonAnalyticsData, ConnectDisconnectButtonAnalyticsData2, ConnectDisconnectButtonAnalyticsData3, ConnectDisconnectButtonAnalyticsData4 = Default:GetConnectDisconnectButtonAnalyticsData(true)
						Default.Analytics:reportJoinVoiceButtonEventWithVoiceSessionId("shown", ConnectDisconnectButtonAnalyticsData, ConnectDisconnectButtonAnalyticsData2, ConnectDisconnectButtonAnalyticsData3, ConnectDisconnectButtonAnalyticsData4, Default.joinVoiceButtonContext)
					else
						Default.Analytics:reportJoinVoiceButtonEventWithVoiceSessionId("shown", Default:GetConnectDisconnectButtonAnalyticsData(true))
					end
				elseif Default:IsSeamlessVoice() and Default.voiceUIVisible then
					Default.Analytics:reportLeaveVoiceButtonEvent("shown", Default:GetConnectDisconnectButtonAnalyticsData(true))
				end
				if Default:UserVoiceEnabled() and Config1.isFetchingMicPermissions then return end
				if not Default:UserOnlyEligibleForVoice() and (not Default:UserVoiceEnabled() or Config1.hasMicPermissions) then return end
			end
		end)
		Config1.MenuListLayout = CreateFunction("UIListLayout")({
			Name = "MenuListLayout",
			FillDirection = Enum.FillDirection.Vertical,
			VerticalAlignment = Enum.VerticalAlignment.Top,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Parent = Page
		})
		Config1.HubBar = CreateFunction("ImageLabel")({
			Name = "HubBar",
			BorderSizePixel = 0,
			LayoutOrder = 0,
			BackgroundColor3 = ThemeModule.color("HubBarContainer"),
			BackgroundTransparency = ThemeModule.transparency("HubBarContainerTransparency"),
			ZIndex = Config1.Shield.ZIndex + 1,
			AnchorPoint = Vector2.new(0.5, 0),
			Parent = Page
		})
		
		if not IsSideSheetEnabledModule then
			CreateFunction("Frame")({
				BorderSizePixel = 0,
				BackgroundColor3 = ThemeModule.color("Divider"),
				BackgroundTransparency = ThemeModule.transparency("Divider"),
				Size = UDim2.new(1, 0, 0, 1),
				Position = UDim2.new(0, 0, 1, 0),
				AnchorPoint = Vector2.new(0, 1),
				Parent = Config1.HubBar
			})
		end
		if IsSideSheetEnabledModule then
			Config1.PageTitleHeader = CreateFunction("Frame")({
				Name = "PageTitleHeader",
				BackgroundTransparency = 1,
				LayoutOrder = 0,
				Size = UDim2.new(1, 0, 1, 0),
				Parent = Config1.HubBar,
				ZIndex = Config1.Shield.ZIndex + 1
			})
			CreateFunction("UIPadding")({
				PaddingLeft = UDim.new(0, 12),
				PaddingRight = UDim.new(0, 12),
				Parent = Config1.PageTitleHeader
			})
			Config1.PageTitleLabel = CreateFunction("TextLabel")({
				Name = "Title",
				BackgroundTransparency = 1,
				Text = "",
				Size = UDim2.new(1, -36, 0, 0),
				Position = UDim2.new(0, 0, 0.5, 0),
				AnchorPoint = Vector2.new(0, 0.5),
				AutomaticSize = Enum.AutomaticSize.Y,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = Color3.new(1, 1, 1),
				Font = ThemeModule.font(Enum.Font.SourceSansBold, "Confirmation"),
				FontSize = ThemeModule.fontSize(Enum.FontSize.Size36, "Confirmation"),
				Parent = Config1.PageTitleHeader
			})
		end
		Config1.HubBarListLayout = CreateFunction("UIListLayout")({
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Parent = Config1.HubBar
		})
		local IsSideSheetEnabledModule1 = FFlagInfo.FFlagMoveTraversalButtonToSideSheet and IsSideSheetEnabledModule
		
		if not FFlagInfo.FFlagAddTraversalBackButton then
			if FFlagInfo.EngineFeatureTeleportHistoryButtons then
				Config1.BackBarRef = RoactModule.createRef()
				Config1.FrontBarRef = RoactModule.createRef()
				Config1.BackBar = RoactModule.createElement(RoactAppExperimentModule.Provider, { value = IXPService }, {
					AppStyleProvider = RoactModule.createElement(AppStyleProvider, { style = { themeName = Dark } }, {
						ButtonsFrame = RoactModule.createElement("Frame", {
							BackgroundTransparency = 1,
							LayoutOrder = -1,
							AutomaticSize = Enum.AutomaticSize.Y,
							Size = UDim2.new(1, 0, 0, 0)
						}, {
							BackButton = if IsSideSheetEnabledModule1 then nil else RoactModule.createElement(MenuBackButtonModule, {
								LayoutOrder = 1,
								BackBarRef = Config1.BackBarRef,
								HubBar = Config1.HubBar
							}),
							FrontButton = RoactModule.createElement(MenuFrontButtonModule, {
								LayoutOrder = 2,
								FrontBarRef = Config1.FrontBarRef,
								HubBar = Config1.HubBar
							})
						})
					})
				})
				RoactModule.mount(Config1.BackBar, Page, "BackBar")
			elseif not IsSideSheetEnabledModule1 then
				Config1.BackBarRef = RoactModule.createRef()
				Config1.BackBar = RoactModule.createElement(RoactAppExperimentModule.Provider, { value = IXPService }, {
					AppStyleProvider = RoactModule.createElement(AppStyleProvider, { style = { themeName = Dark } }, {
						BackButton = RoactModule.createElement(MenuBackButtonModule, { BackBarRef = Config1.BackBarRef, HubBar = Config1.HubBar })
					})
				})
				RoactModule.mount(Config1.BackBar, Page, "BackBar")
			end
		end
		if UtilityModule:IsSmallTouchScreen() then
			Config1.HubBar.Size = UDim2.new(0, RobloxGui.AbsoluteSize.X - 100, 0, 50)
			Config1.HubBar.Position = UDim2.new(0.5, 0, 0, 6)
		elseif NoFFlagResponsiveUnitsDeprecateTenFoot then
			Config1.HubBar.Size = UDim2.new(0, 1200, 0, 100)
			Config1.HubBar.Position = UDim2.new(0.5, 0, 0.1, 0)
		else
			Config1.HubBar.Size = UDim2.new(0, InGameMenu.HubBarWidth, 0, InGameMenu.HubBarHeight)
			Config1.HubBar.Position = UDim2.new(0.5, 0, 0.1, 0)
		end
		Config1.VoiceRecordingIndicatorFrame = CreateFunction("Frame")({
			BackgroundTransparency = 1,
			Size = if FFlagInfo.ChromeEnabled then UDim2.new(1, 0, 0, 100) else UDim2.fromOffset(0, 100),
			Position = UDim2.new(0, 0, 0, 0),
			Parent = Config1.HubBar
		})
		Config1.VoiceRecordingText = CreateFunction("TextLabel")({
			Text = "",
			Visible = false,
			TextSize = 12,
			BackgroundTransparency = 1,
			Parent = Config1.VoiceRecordingIndicatorFrame,
			Position = UDim2.new(0, 60, 0, 0),
			Font = AppFonts.default:getMedium(),
			Size = UDim2.fromScale(1, 1),
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Center,
			TextColor3 = Color3.fromRGB(255, 255, 255)
		})
		
		if UtilityModule:IsSmallTouchScreen() then
			Config1.VoiceRecordingText.Size = UDim2.fromScale(1, 1)
			Config1.VoiceRecordingText.AnchorPoint = Vector2.new(0, 0)
			
			if FFlagInfo.ChromeEnabled then
				Config1.VoiceRecordingText.TextXAlignment = Enum.TextXAlignment.Right
				Config1.VoiceRecordingText.Position = UDim2.new(0, 0, 0, -60)
			else
				Config1.VoiceRecordingText.Position = UDim2.new(0, 60, 0, -60)
			end
		elseif NoFFlagResponsiveUnitsDeprecateTenFoot then
			Config1.VoiceRecordingText.AnchorPoint = Vector2.new(0, 1)
			
			if FFlagInfo.ChromeEnabled then
				Config1.VoiceRecordingText.TextXAlignment = Enum.TextXAlignment.Right
				Config1.VoiceRecordingText.Size = UDim2.new(1, 0, 0, 100)
				Config1.VoiceRecordingText.Position = UDim2.new(0, 0, 0.1, 0)
			else
				Config1.VoiceRecordingText.Size = UDim2.new(0, 1200, 0, 100)
				Config1.VoiceRecordingText.Position = UDim2.new(0.5, 0, 0.1, 0)
			end
		else
			Config1.VoiceRecordingText.AnchorPoint = Vector2.new(0, 1)
			
			if FFlagInfo.ChromeEnabled then
				Config1.VoiceRecordingText.TextXAlignment = Enum.TextXAlignment.Right
				Config1.VoiceRecordingText.Size = UDim2.new(1, 0, 0, 60)
				Config1.VoiceRecordingText.Position = UDim2.new(0, 0, 0.1, 0)
			else
				Config1.VoiceRecordingText.Size = UDim2.new(0, InGameMenu.HubBarWidth, 0, InGameMenu.HubBarHeight)
				Config1.VoiceRecordingText.Position = UDim2.new(0.5, 0, 0.1, 0)
			end
		end
		Config1.voiceRecordingIndicatorTextMotor = OtterModule.createSingleMotor(0)
		Config1.voiceRecordingIndicatorTextMotor:onStep(function(TextTransparency)
			-- upvalues: Config1 (upval)
			Config1.VoiceRecordingText.TextTransparency = TextTransparency
		end)
		spawn(function()
			-- upvalues: RunService (upval), Config1 (upval), OtterModule (upval), Config (upval)
			RunService:BindToRenderStep("VoiceRecordingIndicator", 1, function()
				-- upvalues: Config1 (upval), OtterModule (upval), Config (upval)
				if Config1.isMuted ~= nil and Config1.lastVoiceRecordingIndicatorTextUpdated ~= nil and tick() - Config1.lastVoiceRecordingIndicatorTextUpdated >= 5 and Config1.isMuted then
					Config1.voiceRecordingIndicatorTextMotor:setGoal(OtterModule.spring(1, Config))
					Config1.voiceRecordingIndicatorTextMotor:start()
				end
			end)
		end)
		Config1.PageViewClipper = CreateFunction("Frame")({
			Name = "PageViewClipper",
			BackgroundTransparency = 1,
			ClipsDescendants = true,
			LayoutOrder = 1,
			SelectionGroup = true,
			Size = UDim2.new(Config1.HubBar.Size.X.Scale, Config1.HubBar.Size.X.Offset, 1, -Config1.HubBar.Size.Y.Offset - Config1.HubBar.Position.Y.Offset - A),
			Position = UDim2.new(Config1.HubBar.Position.X.Scale, Config1.HubBar.Position.X.Offset, Config1.HubBar.Position.Y.Scale, Config1.HubBar.Position.Y.Offset + Config1.HubBar.Size.Y.Offset + 1),
			AnchorPoint = Vector2.new(0.5, 0),
			Parent = Page,
			SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
			SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
			SelectionBehaviorDown = Enum.SelectionBehavior.Escape,
			SelectionBehaviorUp = Enum.SelectionBehavior.Escape
		})
		
		if FFlagInfo.FFlagEnableConsoleExpControls and FFlagInfo.ChromeEnabled then
			Config1.PageViewPadding = CreateFunction("UIPadding")({ Parent = Config1.PageViewClipper })
			local ServiceModule = require(RobloxGui.Modules.Chrome.Service)
			ServiceModule:onShortcutBarChanged():connect(function()
				-- upvalues: UtilityModule (upval), ServiceModule (copy), Config1 (upval), ThemeModule (upval)
				if UtilityModule:IsSmallTouchScreen() and ServiceModule:getCurrentShortcutBar():get() ~= nil then
					Config1.PageViewPadding.PaddingBottom = UDim.new(0, ThemeModule.ExtraPageBottomPaddingMobile)
				else
					Config1.PageViewPadding.PaddingBottom = UDim.new(0, 0)
				end
			end)
		end
		Config1.PageView = CreateFunction("ScrollingFrame")({
			Name = "PageView",
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Selectable = false,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 2),
			Size = UDim2.new(1, 0, 1, -20),
			CanvasSize = UDim2.new(1, 0, 1, 0),
			ZIndex = Config1.Shield.ZIndex,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			ScrollBarThickness = ThemeModule.DefaultScrollBarThickness,
			Parent = Config1.PageViewClipper
		})
		Config1.PageView.VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar
		Config1.PageViewInnerFrame = CreateFunction("Frame")({
			Name = "PageViewInnerFrame",
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Selectable = false,
			LayoutOrder = 1,
			Position = UDim2.new(0, 0, 0, 0),
			Size = UDim2.new(1, 0, 1, 0),
			ZIndex = Config1.Shield.ZIndex,
			Parent = Config1.PageView
		})
		CreateFunction("UIPadding")({
			PaddingTop = UDim.new(0, 5),
			Parent = Config1.PageViewInnerFrame
		})
		Config1.InnerCanvasGroupShow = CreateFunction("CanvasGroup")({
			Name = "InnerCanvasGroupShow",
			BackgroundTransparency = 1,
			GroupTransparency = 0,
			Visible = false,
			Size = UDim2.fromScale(1, 1),
			Parent = Config1.PageViewInnerFrame
		})
		Config1.InnerCanvasGroupHide = CreateFunction("CanvasGroup")({
			Name = "InnerCanvasGroupHide",
			BackgroundTransparency = 1,
			GroupTransparency = 0,
			Visible = false,
			Size = UDim2.fromScale(1, 1),
			Parent = Config1.PageViewInnerFrame
		})
		
		if UserInputService.MouseEnabled then
			Config1.PageViewClipper.Size = UDim2.new(Config1.HubBar.Size.X.Scale, Config1.HubBar.Size.X.Offset, 0.5, -(Config1.HubBar.Position.Y.Offset - Config1.HubBar.Size.Y.Offset))
		end
		Config1.BottomButtonFrame = CreateFunction("Frame")({
			Name = "BottomButtonFrame",
			BackgroundTransparency = 1,
			LayoutOrder = 2,
			Selectable = false,
			SelectionGroup = true,
			Size = Config1.HubBar.Size,
			Position = UDim2.new(0.5, -Config1.HubBar.Size.X.Offset / 2, 1 - Config1.HubBar.Position.Y.Scale - Config1.HubBar.Size.Y.Scale, -Config1.HubBar.Position.Y.Offset - Config1.HubBar.Size.Y.Offset),
			ZIndex = Config1.Shield.ZIndex + 1,
			Parent = Page,
			SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
			SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
			SelectionBehaviorDown = Enum.SelectionBehavior.Stop
		})
		
		local function v255(Source)
			-- upvalues: FFlagInfo (upval), Callback1 (upval), Config1 (upval), RbxAnalyticsService (upval), ConstantsModule (upval), GuiService (upval)
			if FFlagInfo.FFlagAddUILessMode then
				Callback1(false, nil, nil, nil, Source)
			else
				Callback1(false)
			end
			if FFlagInfo.FFlagAddUILessMode and FFlagInfo.FIntAddUILessModeVariant ~= 0 and Config1.uiLessStore.getUILessModeEnabled(false) then
				Config1.uiLessStore.setUIVisible(false)
			end
			RbxAnalyticsService:SetRBXEventStream(ConstantsModule.AnalyticsTargetName, ConstantsModule.AnalyticsResumeGameName, ConstantsModule.AnalyticsMenuActionName, {
				source = Source,
				playsessionid = Config1.playSessionId,
				universeid = tostring(game.GameId)
			})
			GuiService.SelectedCoreObject = nil
		end
		
		if IsSideSheetEnabledModule then
			Config1.PageTitleCloseButton = UtilityModule:MakeStyledImageButton("PageTitleClose", "rbxasset://textures/ui/InspectMenu/x.png", UDim2.new(0, 40, 0, 40), UDim2.new(0, 16, 0, 16), function()
				-- upvalues: v255 (copy), ConstantsModule (upval)
				v255(ConstantsModule.AnalyticsResumeXButtonSource)
			end, nil, Config1, "DefaultButton")
			Config1.PageTitleCloseButton.AnchorPoint = Vector2.new(1, 0.5)
			Config1.PageTitleCloseButton.Position = UDim2.new(1, 0, 0.5, 0)
			local Border = Config1.PageTitleCloseButton:FindFirstChild("Border")
			
			if Border then
				Border.Parent = nil
			end
			Config1.PageTitleCloseButton.Parent = Config1.PageTitleHeader
		end
		if UtilityModule:IsSmallTouchScreen() then
			Config1.BottomButtonFrame.Size = UDim2.new(1, 0, 0, 80)
		end
		Config1.MenuListLayout = CreateFunction("UIListLayout")({
			Padding = UDim.new(0, 12),
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Parent = Config1.BottomButtonFrame
		})
		
		local function recordShieldCloseSourceBesideSideSheet()
			-- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), Config1 (upval), GetSideSheetVisibilityFunction (upval), GetHasRoomForPeoplePageFunction (upval), DoesMenuPageCloseSideSheetFunction (upval), Source (upval), getCurrentPageName (upval)
			if not FFlagKeepSideSheetOpenBesideMenu or not Config1.Visible or not GetSideSheetVisibilityFunction() or not GetHasRoomForPeoplePageFunction() then return end
			if not DoesMenuPageCloseSideSheetFunction(getCurrentPageName()) then
				Config1._sideSheetCloseSource = Source.Shield
			end
		end
		
		if FFlagInfo.FFlagEnableSystemScrimInSettingsHub then
			local SystemScrimSignalStoreResult = require(CorePackages.Workspace.Packages.SystemScrim).SystemScrimSignalStore(false)
			
			local function v258() --[[ Line: 1765 | Recovered 2 calls inlined by the compiler ]]
				-- upvalues: FFlagInfo (upval), InExperienceAppChatModalModule (upval), Config1 (upval)
				return FFlagInfo.FFlagSettingsHubIndependentBackgroundVisibility and (InExperienceAppChatModalModule:getVisible() and Config1.DarkenBackground.Visible)
			end
			
			SystemScrimSignalStoreResult.backgroundScrimActivated.Event:Connect(function()
				-- upvalues: FFlagInfo (upval), SideSheetSystemScrimPolicyModule (upval), Config1 (upval), InExperienceAppChatModalModule (upval), ToggleSideSheetFunction (upval), LogSidesheetClosedFunction (upval), Source (upval), FFlagKeepSideSheetOpenBesideMenu (upval), GetSideSheetVisibilityFunction (upval), GetHasRoomForPeoplePageFunction (upval), DoesMenuPageCloseSideSheetFunction (upval), ConstantsModule (upval), v258 (copy), getCurrentPageName (upval)
				if FFlagInfo.FFlagSideSheetScrimCoversSafeZone then
					local ScrimTapAction = SideSheetSystemScrimPolicyModule.getScrimTapAction(Config1.Visible, Config1._isDarkenBackgroundHeldForSideSheet == true, v258())
					
					if ScrimTapAction == "CloseSideSheet" then
						ToggleSideSheetFunction(false)
						LogSidesheetClosedFunction(Source.Shield)
						
						return
					end
					if ScrimTapAction == "CloseStandaloneChat" then
						InExperienceAppChatModalModule.default:setVisible(false)
						
						return
					end
					if ScrimTapAction == "Ignore" then return end
				end
				if FFlagKeepSideSheetOpenBesideMenu and Config1.Visible and GetSideSheetVisibilityFunction() and GetHasRoomForPeoplePageFunction() then
					if not DoesMenuPageCloseSideSheetFunction(getCurrentPageName()) then
						Config1._sideSheetCloseSource = Source.Shield
					end
				end
				Config1:GetExperienceControlStore().onResume(ConstantsModule.AnalyticsResumeShieldSource)
			end)
			
			if FFlagInfo.FFlagSideSheetScrimCoversSafeZone then
				SystemScrimSignalStoreResult.setTransparency(1)
				SystemScrimSignalStoreResult.setAutoDismiss(false)
				
				function Config1._updateSystemScrimVisibility()
					-- upvalues: SystemScrimSignalStoreResult (copy), SideSheetSystemScrimPolicyModule (upval), Config1 (upval), FFlagInfo (upval), InExperienceAppChatModalModule (upval), v258 (copy)
					SystemScrimSignalStoreResult.setVisibility(SideSheetSystemScrimPolicyModule.shouldShowSystemScrim(Config1.Shield.Visible, Config1._isDarkenBackgroundHeldForSideSheet == true, v258()))
				end
				
				Config1.Shield:GetPropertyChangedSignal("Visible"):Connect(Config1._updateSystemScrimVisibility)
				Config1.DarkenBackground:GetPropertyChangedSignal("Visible"):Connect(Config1._updateSystemScrimVisibility)
				InExperienceAppChatModalModule.default.visibilitySignal.Event:Connect(Config1._updateSystemScrimVisibility)
				Config1._updateSystemScrimVisibility()
			else
				Config1.Shield:GetPropertyChangedSignal("Visible"):Connect(function()
					-- upvalues: SystemScrimSignalStoreResult (copy), Config1 (upval)
					SystemScrimSignalStoreResult.setTransparency(1)
					SystemScrimSignalStoreResult.setAutoDismiss(true)
					SystemScrimSignalStoreResult.setVisibility(Config1.Shield.Visible)
				end)
			end
		end
		Config1.Shield.Activated:Connect(function()
			-- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), Config1 (upval), GetSideSheetVisibilityFunction (upval), GetHasRoomForPeoplePageFunction (upval), DoesMenuPageCloseSideSheetFunction (upval), Source (upval), ConstantsModule (upval), getCurrentPageName (upval)
			if FFlagKeepSideSheetOpenBesideMenu and Config1.Visible and GetSideSheetVisibilityFunction() and GetHasRoomForPeoplePageFunction() then
				if not DoesMenuPageCloseSideSheetFunction(getCurrentPageName()) then
					Config1._sideSheetCloseSource = Source.Shield
				end
			end
			Config1:GetExperienceControlStore().onResume(ConstantsModule.AnalyticsResumeShieldSource)
		end)
		
		if FFlagInfo.FFlagSettingsHubIndependentBackgroundVisibility then
			Config1.DarkenBackground.Activated:Connect(function()
				-- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), Config1 (upval), Source (upval), ConstantsModule (upval), ToggleSideSheetFunction (upval), LogSidesheetClosedFunction (upval), InExperienceAppChatModalModule (upval)
				if not FFlagKeepSideSheetOpenBesideMenu or not Config1._isDarkenBackgroundHeldForSideSheet then
					Config1:GetExperienceControlStore().onResume(ConstantsModule.AnalyticsResumeShieldSource)
					InExperienceAppChatModalModule.default:setVisible(false)
					
					return
				end
				if Config1.Visible then
					Config1._sideSheetCloseSource = Source.Shield
					Config1:GetExperienceControlStore().onResume(ConstantsModule.AnalyticsResumeShieldSource)
				else
					ToggleSideSheetFunction(false)
					LogSidesheetClosedFunction(Source.Shield)
				end
			end)
		end
		if FFlagInfo.FFlagAddSwitchTabHintsToIEM then
			local function MountSwitchTabHint(p2)
				-- upvalues: CreateFunction (upval), ReactRobloxModule (upval), ReactModule (upval), FoundationProvider (upval), FoundationModule (upval), UtilsModule (upval), SwitchTabHint (upval)
				local v1 = CreateFunction("Frame")({
					Name = "SwitchTabHintContainer",
					BackgroundTransparency = 1,
					Size = UDim2.fromScale(0, 1),
					AutomaticSize = Enum.AutomaticSize.X,
					LayoutOrder = p2.layoutOrder,
					Parent = p2.parent
				})
				ReactRobloxModule.createRoot(v1):render(ReactModule.createElement(ReactModule.Fragment, nil, ReactModule.createElement("UIListLayout", {
					Name = "SwitchTabHintCenterAlign",
					FillDirection = Enum.FillDirection.Vertical,
					HorizontalAlignment = Enum.HorizontalAlignment.Center,
					VerticalAlignment = Enum.VerticalAlignment.Center
				}), ReactModule.createElement(FoundationProvider, {
					colorMode = FoundationModule.Enums.ColorMode.Dark,
					device = UtilsModule.getDeviceType()
				}, {
					["SwitchTabHint" .. p2.keycode.Name] = ReactModule.createElement(SwitchTabHint, { keycode = p2.keycode })
				})))
			end
			
			Config1.TabHeaderContainer = CreateFunction("Frame")({
				Name = "TabHeaderContainer",
				BackgroundTransparency = 1,
				Size = UDim2.fromScale(1, 1),
				Parent = Config1.HubBar,
				Visible = not IsSideSheetEnabledModule
			})
			Config1.TabHeaderContainerListLayout = CreateFunction("UIListLayout")({
				FillDirection = Enum.FillDirection.Horizontal,
				HorizontalFlex = Enum.UIFlexAlignment.Fill,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Parent = Config1.TabHeaderContainer
			})
			MountSwitchTabHint({
				layoutOrder = -999,
				keycode = Enum.KeyCode.ButtonL1,
				parent = Config1.TabHeaderContainer
			})
			MountSwitchTabHint({
				layoutOrder = 999,
				keycode = Enum.KeyCode.ButtonR1,
				parent = Config1.TabHeaderContainer
			})
		end
		Config1.HubBarContainer = CreateFunction("ImageLabel")({
			Name = "HubBarContainer",
			BorderSizePixel = 0,
			ZIndex = Config1.Shield.ZIndex + 2,
			BackgroundColor3 = ThemeModule.color("HubBarContainer"),
			BackgroundTransparency = ThemeModule.transparency("HubBarContainerTransparency"),
			Size = UDim2.new(1, 0, 1, 0),
			Position = UDim2.new(0, 0, 0, 0),
			Parent = if FFlagInfo.FFlagAddSwitchTabHintsToIEM then Config1.TabHeaderContainer else Config1.HubBar,
			Selectable = not FFlagInfo.FFlagIEMTabFocusNav and nil,
			SelectionGroup = if FFlagInfo.FFlagIEMTabFocusNav then true else nil,
			SelectionBehaviorUp = if FFlagInfo.FFlagIEMTabFocusNav then Enum.SelectionBehavior.Stop else nil,
			SelectionBehaviorLeft = if FFlagInfo.FFlagIEMTabFocusNav then Enum.SelectionBehavior.Stop else nil,
			SelectionBehaviorRight = if FFlagInfo.FFlagIEMTabFocusNav then Enum.SelectionBehavior.Stop else nil
		})
		Config1.HubBar.ImageTransparency = 1
		Config1.HubBarListLayout.Parent = Config1.HubBarContainer
		
		if IsSubjectToDesktopPoliciesFunction() then
			Config1.FullScreenTitleBar = SettingsFullScreenTitleBarModule.mount({}, Config1.Shield, "FullScreenTitleBar")
		end
		local function cameraViewportChanged() --[[ Line: 1937 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: ThemeModule (upval), UtilityModule (upval)
			ThemeModule.viewportResized()
			UtilityModule:FireOnResized()
		end
		
		local Connection = nil
		
		local function onWorkspaceChanged(Property)
			-- upvalues: ThemeModule (upval), UtilityModule (upval), Connection (ref), cameraViewportChanged (copy)
			if Property == "CurrentCamera" then
				cameraViewportChanged()
				
				if Connection then
					Connection:disconnect()
				end
				Connection = workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(cameraViewportChanged)
			end
		end
		
		cameraViewportChanged()
		
		if Connection then
			Connection:disconnect()
		end
		Connection = workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(cameraViewportChanged)
		workspace.Changed:Connect(onWorkspaceChanged)
	end
	
	local function isSideSheetPairedWithPeoplePage() --[[ Line: 1960 | Recovered 26 calls inlined by the compiler ]]
		-- upvalues: FFlagSideSheetOpenPeoplePage (upval), GetDidSideSheetOpenWithPeoplePageFunction (upval)
		return FFlagSideSheetOpenPeoplePage and GetDidSideSheetOpenWithPeoplePageFunction()
	end
	
	local function shouldUseSideSheetPeoplePageLayout() --[[ Line: 1964 | Recovered 16 calls inlined by the compiler ]]
		-- upvalues: FFlagSideSheetOpenPeoplePage (upval), GetDidSideSheetOpenWithPeoplePageFunction (upval), GetSideSheetVisibilityFunction (upval), GetIsPeoplePageOpenFunction (upval), isSideSheetPairedWithPeoplePage (copy)
		return isSideSheetPairedWithPeoplePage() and (GetSideSheetVisibilityFunction() and GetIsPeoplePageOpenFunction())
	end
	
	local function shouldInsetMenuForSideSheet(): boolean
		-- upvalues: FFlagSideSheetOpenPeoplePage (upval), GetDidSideSheetOpenWithPeoplePageFunction (upval), GetSideSheetVisibilityFunction (upval), GetIsPeoplePageOpenFunction (upval), FFlagKeepSideSheetOpenBesideMenu (upval), IsSideSheetEnabledModule (upval), Config1 (copy), GetHasRoomForPeoplePageFunction (upval), DoesMenuPageCloseSideSheetFunction (upval), getCurrentPageName (copy), isSideSheetPairedWithPeoplePage (copy), shouldUseSideSheetPeoplePageLayout (copy)
		if shouldUseSideSheetPeoplePageLayout() then
			return true
		elseif not FFlagKeepSideSheetOpenBesideMenu or not IsSideSheetEnabledModule then
			return false
		elseif GetSideSheetVisibilityFunction() and Config1.Visible and GetHasRoomForPeoplePageFunction() then
			return not DoesMenuPageCloseSideSheetFunction(getCurrentPageName())
		else
			return false
		end
	end
	
	local function shouldShowSettingsHubModal(): boolean --[[ Line: 1985 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), Config1 (copy), shouldInsetMenuForSideSheet (copy), FFlagSideSheetOpenPeoplePage (upval), GetDidSideSheetOpenWithPeoplePageFunction (upval), GetSideSheetVisibilityFunction (upval), GetIsPeoplePageOpenFunction (upval)
		return if FFlagKeepSideSheetOpenBesideMenu then Config1.Visible and not shouldInsetMenuForSideSheet() else Config1.Visible and not (if FFlagSideSheetOpenPeoplePage then GetDidSideSheetOpenWithPeoplePageFunction() and (GetSideSheetVisibilityFunction() and GetIsPeoplePageOpenFunction()) else FFlagSideSheetOpenPeoplePage and (GetSideSheetVisibilityFunction() and GetIsPeoplePageOpenFunction()))
	end
	
	local function publishIsMenuShownBesideSideSheet() --[[ Line: 1994 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: SetIsMenuShownBesideSideSheetFunction (upval), shouldInsetMenuForSideSheet (copy), FFlagSideSheetOpenPeoplePage (upval), GetDidSideSheetOpenWithPeoplePageFunction (upval), GetSideSheetVisibilityFunction (upval), GetIsPeoplePageOpenFunction (upval)
		SetIsMenuShownBesideSideSheetFunction(shouldInsetMenuForSideSheet() and not (if FFlagSideSheetOpenPeoplePage then GetDidSideSheetOpenWithPeoplePageFunction() and (GetSideSheetVisibilityFunction() and GetIsPeoplePageOpenFunction()) else FFlagSideSheetOpenPeoplePage and (GetSideSheetVisibilityFunction() and GetIsPeoplePageOpenFunction())))
	end
	
	local function getShieldOpenTweenTime(p2)
		-- upvalues: FFlagSideSheetOpenPeoplePage (upval), GetDidSideSheetOpenWithPeoplePageFunction (upval), GetSideSheetVisibilityFunction (upval), GetSideSheetAnimationDurationFunction (upval), isSideSheetPairedWithPeoplePage (copy)
		if isSideSheetPairedWithPeoplePage() and GetSideSheetVisibilityFunction() then
			return GetSideSheetAnimationDurationFunction()
		else
			return p2
		end
	end
	
	local function shouldCloseShieldWithSideSheet(p2) --[[ Line: 2014 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: FFlagSideSheetOpenPeoplePage (upval), GetDidSideSheetOpenWithPeoplePageFunction (upval), GetSideSheetVisibilityFunction (upval), GetIsPeoplePageOpenFunction (upval), isSideSheetPairedWithPeoplePage (copy), shouldUseSideSheetPeoplePageLayout (copy)
		return if p2 == nil then shouldUseSideSheetPeoplePageLayout() else p2
	end
	
	local function getShieldCloseTweenTime(p2, p3)
		-- upvalues: FFlagSideSheetOpenPeoplePage (upval), GetDidSideSheetOpenWithPeoplePageFunction (upval), GetSideSheetVisibilityFunction (upval), GetIsPeoplePageOpenFunction (upval), GetSideSheetAnimationDurationFunction (upval), isSideSheetPairedWithPeoplePage (copy), shouldUseSideSheetPeoplePageLayout (copy), shouldCloseShieldWithSideSheet (copy)
		if shouldCloseShieldWithSideSheet(p3) then
			return GetSideSheetAnimationDurationFunction()
		else
			return p2
		end
	end
	
	local function getSideSheetMenuInset() --[[ Line: 2031 | Recovered 9 calls inlined by the compiler ]]
		-- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), shouldInsetMenuForSideSheet (copy), FFlagSideSheetOpenPeoplePage (upval), GetDidSideSheetOpenWithPeoplePageFunction (upval), GetSideSheetVisibilityFunction (upval), GetIsPeoplePageOpenFunction (upval), GetSideSheetDrawerWidthFunction (upval), IsNotFIntSideSheetLoadBehaviorMatch (upval), NominalSideSheetWidth (upval), isSideSheetPairedWithPeoplePage (copy), shouldUseSideSheetPeoplePageLayout (copy)
		if if FFlagKeepSideSheetOpenBesideMenu then shouldInsetMenuForSideSheet() else shouldUseSideSheetPeoplePageLayout() then
			local SideSheetDrawerWidth: number = GetSideSheetDrawerWidthFunction()
			
			return if IsNotFIntSideSheetLoadBehaviorMatch and SideSheetDrawerWidth <= 0 then NominalSideSheetWidth else SideSheetDrawerWidth
		else
			return 0
		end
	end
	
	local function constrainMenuWidthForSideSheet(XDelta: number): number --[[ Line: 2046 | Recovered 4 calls inlined by the compiler ]]
		-- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), shouldInsetMenuForSideSheet (copy), FFlagSideSheetOpenPeoplePage (upval), GetDidSideSheetOpenWithPeoplePageFunction (upval), GetSideSheetVisibilityFunction (upval), GetIsPeoplePageOpenFunction (upval), GetSideSheetDrawerWidthFunction (upval), IsNotFIntSideSheetLoadBehaviorMatch (upval), NominalSideSheetWidth (upval), ThemeModule (upval), GetSideSheetMenuPageWidthFunction (upval), RobloxGui (upval), isSideSheetPairedWithPeoplePage (copy), shouldUseSideSheetPeoplePageLayout (copy), getSideSheetMenuInset (copy)
		local SideSheetMenuInset = getSideSheetMenuInset()
		if SideSheetMenuInset <= 0 then
			return XDelta
		else
			local HubPaddingResult = ThemeModule.HubPadding()
			
			return (math.max(150, (math.min(XDelta, (GetSideSheetMenuPageWidthFunction(RobloxGui.AbsoluteSize.X, SideSheetMenuInset, HubPaddingResult.PaddingLeft.Offset + HubPaddingResult.PaddingRight.Offset))))))
		end
	end
	
	local function getSideSheetMenuReservedHeight(Offset, NewOffset) --[[ Line: 2066 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: ThemeModule (upval)
		local HubPaddingResult = ThemeModule.HubPadding()
		
		return Offset + HubPaddingResult.PaddingTop.Offset + HubPaddingResult.PaddingBottom.Offset + NewOffset
	end
	
	local function applySideSheetLayoutToMenuContainer(Vector, p2)
		-- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), shouldInsetMenuForSideSheet (copy), FFlagSideSheetOpenPeoplePage (upval), GetDidSideSheetOpenWithPeoplePageFunction (upval), GetSideSheetVisibilityFunction (upval), GetIsPeoplePageOpenFunction (upval), GetSideSheetDrawerWidthFunction (upval), IsNotFIntSideSheetLoadBehaviorMatch (upval), NominalSideSheetWidth (upval), isSideSheetPairedWithPeoplePage (copy), shouldUseSideSheetPeoplePageLayout (copy), getSideSheetMenuInset (copy)
		local SideSheetMenuInset = getSideSheetMenuInset()
		if SideSheetMenuInset <= 0 then
			return Vector, p2
		else
			return UDim2.new(Vector.X.Scale, Vector.X.Offset + SideSheetMenuInset / 2, 0.5, 0), Vector2.new(p2.X, 0.5)
		end
	end
	
	local function applySharedMenuContainer(Frame: Frame)
		-- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), shouldInsetMenuForSideSheet (copy), GetBesideSideSheetWindowAreaFunction (upval), Config1 (copy), FFlagSideSheetOpenPeoplePage (upval), GetDidSideSheetOpenWithPeoplePageFunction (upval), GetSideSheetVisibilityFunction (upval), GetIsPeoplePageOpenFunction (upval), GetSideSheetDrawerWidthFunction (upval), IsNotFIntSideSheetLoadBehaviorMatch (upval), NominalSideSheetWidth (upval), GuiService (upval), isSideSheetPairedWithPeoplePage (copy), shouldUseSideSheetPeoplePageLayout (copy), getSideSheetMenuInset (copy)
		local ShouldInsetMenuForSideSheet = FFlagKeepSideSheetOpenBesideMenu and shouldInsetMenuForSideSheet()
		local BesideSideSheetWindowArea = if ShouldInsetMenuForSideSheet then GetBesideSideSheetWindowAreaFunction() else nil
		
		if BesideSideSheetWindowArea ~= nil then
			local AbsolutePositionDelta = Config1.ClippingShield.AbsolutePosition - GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets).Min
			Config1.MenuContainer.AutomaticSize = Enum.AutomaticSize.None
			
			return UDim2.fromOffset(BesideSideSheetWindowArea.position.X - AbsolutePositionDelta.X, BesideSideSheetWindowArea.position.Y - AbsolutePositionDelta.Y), Vector2.zero, UDim2.fromOffset(BesideSideSheetWindowArea.size.X, BesideSideSheetWindowArea.size.Y)
		end
		if FFlagKeepSideSheetOpenBesideMenu then
			Config1.MenuContainer.AutomaticSize = Frame.AutomaticSize
		end
		local Position = Frame.Position
		local AnchorPoint = Frame.AnchorPoint
		local SideSheetMenuInset = getSideSheetMenuInset()
		local AnchorPoint1 = nil
		local Position1 = nil
		if SideSheetMenuInset <= 0 then
			Position1 = Position
			AnchorPoint1 = AnchorPoint
		else
			Position1 = UDim2.new(Position.X.Scale, Position.X.Offset + SideSheetMenuInset / 2, 0.5, 0)
			AnchorPoint1 = Vector2.new(AnchorPoint.X, 0.5)
		end
		return Position1, AnchorPoint1, Frame.Size
	end
	
	local function onScreenSizeChanged(p2)
		-- upvalues: FFlagClosePeoplePageWhenNoRoomBesideSideSheet (upval), FFlagSideSheetOpenPeoplePage (upval), GetDidSideSheetOpenWithPeoplePageFunction (upval), GetSideSheetVisibilityFunction (upval), GetIsPeoplePageOpenFunction (upval), ClosePeoplePageWhenNoRoomBesideSideSheetFunction (upval), RobloxGui (upval), FFlagKeepSideSheetOpenBesideMenu (upval), Config1 (copy), GetHasRoomForPeoplePageFunction (upval), DoesMenuPageCloseSideSheetFunction (upval), SetIsMenuShownBesideSideSheetFunction (upval), ToggleSideSheetFunction (upval), LogSidesheetClosedFunction (upval), Source (upval), FFlagInfo (upval), UtilityModule (upval), ThemeModule (upval), mountMenuButtons (copy), InGameMenu (upval), NoFFlagResponsiveUnitsDeprecateTenFoot (upval), VRService (upval), applySharedMenuContainer (copy), shouldInsetMenuForSideSheet (copy), GetSideSheetDrawerWidthFunction (upval), IsNotFIntSideSheetLoadBehaviorMatch (upval), NominalSideSheetWidth (upval), GetSideSheetMenuPageWidthFunction (upval), IsSideSheetEnabledModule (upval), GetBesideSideSheetWindowAreaFunction (upval), RunService (upval), setBottomBarSelection (copy), removeBottomBarBindings (copy), GetSideSheetMenuPageHeightFunction (upval), setBottomBarBindings (copy), getCurrentPageName (copy), getSideSheetMenuReservedHeight (copy), isSideSheetPairedWithPeoplePage (copy), shouldUseSideSheetPeoplePageLayout (copy), getSideSheetMenuInset (copy), constrainMenuWidthForSideSheet (copy)
		if FFlagClosePeoplePageWhenNoRoomBesideSideSheet and (shouldUseSideSheetPeoplePageLayout() and ClosePeoplePageWhenNoRoomBesideSideSheetFunction(RobloxGui.AbsoluteSize.X)) then return end
		if FFlagKeepSideSheetOpenBesideMenu and p2 and GetSideSheetVisibilityFunction() and Config1.Visible and not GetHasRoomForPeoplePageFunction(false, RobloxGui.AbsoluteSize.X) then
			if not DoesMenuPageCloseSideSheetFunction(getCurrentPageName()) and (not FFlagSideSheetOpenPeoplePage or not GetDidSideSheetOpenWithPeoplePageFunction() or (not GetSideSheetVisibilityFunction() or not GetIsPeoplePageOpenFunction())) then
				SetIsMenuShownBesideSideSheetFunction(false)
				ToggleSideSheetFunction(false)
				LogSidesheetClosedFunction(Source.NoRoom)
				
				return
			end
		end
		local function getBackBarVisible() --[[ Line: 2140 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: FFlagInfo (upval), Config1 (upval)
			return (not FFlagInfo.FFlagMoveTraversalButtonToSideSheet or Config1.BackBarRef) and Config1.BackBarRef:getValue() and Config1.BackBarRef:getValue().Visible
		end
		
		local function getFrontBarVisible() --[[ Line: 2147 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: Config1 (upval)
			return if Config1.FrontBarRef:getValue() then Config1.FrontBarRef:getValue().Visible else false
		end
		
		if Config1.Visible then
			if (UtilityModule:IsPortrait() or UtilityModule:IsSmallTouchScreen()) and not ThemeModule.AlwaysShowBottomBar() then
				if Config1.BottomButtonFrameRoot and Config1.BottomButtonFrameRoot then
					Config1.BottomButtonFrameRoot:unmount()
					Config1.BottomButtonFrameRoot = nil
				end
				if Config1.PlayersPage then
					Config1.PlayersPage:CreateMenuButtonsContainer()
				end
			else
				if not Config1.BottomButtonFrameRoot then
					mountMenuButtons()
				end
				if Config1.PlayersPage then
					Config1.PlayersPage:UnmountMenuButtonsContainer()
				end
			end
		end
		local MenuContainerPositionResult = ThemeModule.MenuContainerPosition(Config1.SettingsUIDelegate)
		local PageMaxHeight = InGameMenu.PageMaxHeight
		local FullScreenSize = if FFlagInfo.isInExperienceUIVREnabled then Config1.SettingsUIDelegate:getFullScreenSize() else RobloxGui.AbsoluteSize.y
		local YOffset = 0.050000000000000044 * FullScreenSize
		local IsPortrait = UtilityModule:IsPortrait()
		
		if NoFFlagResponsiveUnitsDeprecateTenFoot then
			PageMaxHeight = 800
			YOffset = 0.07 * FullScreenSize
		elseif UtilityModule:IsSmallTouchScreen() then
			YOffset = math.min(10, 0.010000000000000009 * FullScreenSize)
		elseif FFlagInfo.isInExperienceUIVREnabled and VRService.VREnabled then
			YOffset = 0
		end
		local ApplySharedMenuContainerResult = nil
		local ApplySharedMenuContainerResult2 = nil
		local ApplySharedMenuContainerResult3 = nil
		if FFlagKeepSideSheetOpenBesideMenu then
			ApplySharedMenuContainerResult, ApplySharedMenuContainerResult2, ApplySharedMenuContainerResult3 = applySharedMenuContainer(MenuContainerPositionResult)
		else
			local Position = MenuContainerPositionResult.Position
			local AnchorPoint = MenuContainerPositionResult.AnchorPoint
			local SideSheetMenuInset = getSideSheetMenuInset()
			local AnchorPoint1 = nil
			local Position1 = nil
			if SideSheetMenuInset <= 0 then
				Position1 = Position
				AnchorPoint1 = AnchorPoint
			else
				Position1 = UDim2.new(Position.X.Scale, Position.X.Offset + SideSheetMenuInset / 2, 0.5, 0)
				AnchorPoint1 = Vector2.new(AnchorPoint.X, 0.5)
			end
			ApplySharedMenuContainerResult = Position1
			ApplySharedMenuContainerResult2 = AnchorPoint1
			ApplySharedMenuContainerResult3 = MenuContainerPositionResult.Size
		end
		Config1.MenuContainer.Size = ApplySharedMenuContainerResult3
		Config1.MenuContainer.Position = ApplySharedMenuContainerResult
		Config1.MenuContainer.AnchorPoint = ApplySharedMenuContainerResult2
		local _ = YOffset * 2 + Config1.HubBar.Size.Y.Offset * 2
		local NewOffset = 0
		
		if not FFlagInfo.FFlagAddTraversalBackButton then
			if getBackBarVisible() and Config1.BackBarRef:getValue() then
				NewOffset = Config1.BackBarRef:getValue().Size.Y.Offset
			end
			if FFlagInfo.EngineFeatureTeleportHistoryButtons and (getFrontBarVisible() and Config1.FrontBarRef:getValue()) then
				NewOffset += Config1.FrontBarRef:getValue().Size.Y.Offset
			end
		end
		if IsPortrait then
			Config1.HubBar.Position = UDim2.new(0.5, 0, 0, 10)
			local HubBar2 = Config1.HubBar
			local NewFunction1 = UDim2.new
			local C = 0
			local XDelta = RobloxGui.AbsoluteSize.X - 40
			local ConstrainMenuWidthForSideSheetResult2: number = constrainMenuWidthForSideSheet(XDelta)
			HubBar2.Size = NewFunction1(C, ConstrainMenuWidthForSideSheetResult2, 0, 54)
		elseif NoFFlagResponsiveUnitsDeprecateTenFoot then
			Config1.HubBar.Size = UDim2.new(0, 1200, 0, 100)
		elseif UtilityModule:IsSmallTouchScreen() then
			local HubBar3 = Config1.HubBar
			local NewFunction = UDim2.new
			local D = 0
			local XDelta = RobloxGui.AbsoluteSize.X - 60
			local ConstrainMenuWidthForSideSheetResult3: number = constrainMenuWidthForSideSheet(XDelta)
			HubBar3.Size = NewFunction(D, ConstrainMenuWidthForSideSheetResult3, 0, 52)
		elseif FFlagInfo.isInExperienceUIVREnabled then
			local HubBar = Config1.HubBar
			local NewFunction2 = UDim2.new
			local A = 0
			local HubBarSize: number = Config1.SettingsUIDelegate:getHubBarSize()
			local ConstrainMenuWidthForSideSheetResult: number = constrainMenuWidthForSideSheet(HubBarSize)
			HubBar.Size = NewFunction2(A, ConstrainMenuWidthForSideSheetResult, 0, 60)
		else
			local HubBar1 = Config1.HubBar
			local NewFunction3 = UDim2.new
			local B = 0
			local HubBarWidth: number = InGameMenu.HubBarWidth
			local ConstrainMenuWidthForSideSheetResult1: number = constrainMenuWidthForSideSheet(HubBarWidth)
			HubBar1.Size = NewFunction3(B, ConstrainMenuWidthForSideSheetResult1, 0, InGameMenu.HubBarHeight)
		end
		local Offset = if IsSideSheetEnabledModule or not ThemeModule.AlwaysShowBottomBar() then Config1.HubBar.Size.Y.Offset else Config1.HubBar.Size.Y.Offset + Config1.BottomButtonFrame.Size.Y.Offset
		local NewYOffset = YOffset * 2 + (if FFlagInfo.FFlagFixDisableTopPaddingError and Config1.Pages.CurrentPage == nil then Offset elseif Config1.Pages.CurrentPage.DisableTopPadding then 0 else Offset)
		
		if not FFlagInfo.FFlagAddTraversalBackButton then
			local Visible = (not FFlagInfo.FFlagMoveTraversalButtonToSideSheet or Config1.BackBarRef) and (if Config1.BackBarRef:getValue() then Config1.BackBarRef:getValue().Visible else false)
			NewOffset = if Visible and Config1.BackBarRef:getValue() then Config1.BackBarRef:getValue().Size.Y.Offset else 0
			
			if FFlagInfo.EngineFeatureTeleportHistoryButtons and (getFrontBarVisible() and Config1.FrontBarRef:getValue()) then
				NewOffset += Config1.FrontBarRef:getValue().Size.Y.Offset
			end
		end
		local BesideSideSheetWindowArea = if FFlagKeepSideSheetOpenBesideMenu and shouldInsetMenuForSideSheet() then GetBesideSideSheetWindowAreaFunction() else nil
		
		if BesideSideSheetWindowArea then
			local MenuContainerPadding = Config1.MenuContainerPadding
			Config1.HubBar.Size = UDim2.new(0, math.max(0, BesideSideSheetWindowArea.size.X - MenuContainerPadding.PaddingLeft.Offset - MenuContainerPadding.PaddingRight.Offset), 0, Config1.HubBar.Size.Y.Offset)
			Offset = Config1.HubBar.Size.Y.Offset
		end
		RunService.Heartbeat:wait()
		local CurrentPage = nil
		CurrentPage = Config1.Pages.CurrentPage
		
		if (not UtilityModule:IsPortrait() and not UtilityModule:IsSmallTouchScreen() or ThemeModule.AlwaysShowBottomBar()) and (CurrentPage ~= nil and CurrentPage.ShouldShowBottomBar == true) then
			setBottomBarBindings()
			setBottomBarSelection(Config1.Pages.CurrentPage)
		else
			removeBottomBarBindings()
		end
		if FFlagInfo.isInExperienceUIVREnabled then
			NewYOffset += Config1.SettingsUIDelegate:getMenuContainerExtraSpace()
		end
		local FullScreenSizeDelta = FullScreenSize - NewYOffset - NewOffset
		
		if if FFlagKeepSideSheetOpenBesideMenu then shouldInsetMenuForSideSheet() else shouldUseSideSheetPeoplePageLayout() then
			local Y = Config1.Shield.AbsoluteSize.Y
			FullScreenSizeDelta = GetSideSheetMenuPageHeightFunction(Y, getSideSheetMenuReservedHeight(Offset, NewOffset))
		end
		if FFlagSideSheetOpenPeoplePage or FFlagKeepSideSheetOpenBesideMenu then
			local ShouldInsetMenuForSideSheet = if FFlagKeepSideSheetOpenBesideMenu then shouldInsetMenuForSideSheet() elseif FFlagSideSheetOpenPeoplePage then GetDidSideSheetOpenWithPeoplePageFunction() and (GetSideSheetVisibilityFunction() and GetIsPeoplePageOpenFunction()) else FFlagSideSheetOpenPeoplePage and (GetSideSheetVisibilityFunction() and GetIsPeoplePageOpenFunction())
			Config1.PageView.VerticalScrollBarInset = if ShouldInsetMenuForSideSheet then Enum.ScrollBarInset.Always else Enum.ScrollBarInset.ScrollBar
		end
		local YOffset1 = nil
		if IsPortrait then
			YOffset1 = FullScreenSizeDelta
		elseif PageMaxHeight < FullScreenSizeDelta then
			YOffset1 = PageMaxHeight
			Config1.HubBar.Position = UDim2.new(Config1.HubBar.Position.X.Scale, Config1.HubBar.Position.X.Offset, 0.5, -PageMaxHeight / 2 - Config1.HubBar.Size.Y.Offset)
			
			if Config1.BottomButtonFrame then
				Config1.BottomButtonFrame.Position = UDim2.new(Config1.BottomButtonFrame.Position.X.Scale, Config1.BottomButtonFrame.Position.X.Offset, 0.5, PageMaxHeight / 2)
			end
		elseif FullScreenSizeDelta < 150 then
			YOffset1 = 150
			Config1.HubBar.Position = UDim2.new(Config1.HubBar.Position.X.Scale, Config1.HubBar.Position.X.Offset, 0.5, -75 - Config1.HubBar.Size.Y.Offset)
			
			if Config1.BottomButtonFrame then
				Config1.BottomButtonFrame.Position = UDim2.new(Config1.BottomButtonFrame.Position.X.Scale, Config1.BottomButtonFrame.Position.X.Offset, 0.5, 75)
			end
		else
			YOffset1 = FullScreenSizeDelta
			Config1.HubBar.Position = UDim2.new(Config1.HubBar.Position.X.Scale, Config1.HubBar.Position.X.Offset, 0, YOffset)
			
			if Config1.BottomButtonFrame then
				Config1.BottomButtonFrame.Position = UDim2.new(Config1.BottomButtonFrame.Position.X.Scale, Config1.BottomButtonFrame.Position.X.Offset, 1, -(YOffset + Offset))
			end
		end
		if BesideSideSheetWindowArea then
			local MenuContainerPadding = Config1.MenuContainerPadding
			YOffset1 = math.max(150, BesideSideSheetWindowArea.size.Y - Offset - MenuContainerPadding.PaddingTop.Offset - MenuContainerPadding.PaddingBottom.Offset - NewOffset)
		end
		local _UDim2 = UDim2.fromOffset(Config1.HubBar.AbsoluteSize.X, YOffset1)
		
		if Config1.BottomButtonFrame then
			Config1.BottomButtonFrame.Size = UDim2.new(0, Config1.HubBar.Size.X.Offset, 0, Config1.HubBar.Size.Y.Offset)
		end
		local HubPaddingResult = ThemeModule.HubPadding()
		Config1.ReactPage.Size = UDim2.new(0, Config1.HubBar.AbsoluteSize.X + (HubPaddingResult.PaddingLeft.Offset + HubPaddingResult.PaddingRight.Offset), 0, YOffset1 + Offset + (HubPaddingResult.PaddingTop.Offset + HubPaddingResult.PaddingBottom.Offset))
		
		if BesideSideSheetWindowArea then
			Config1.ReactPage.Size = UDim2.fromOffset(BesideSideSheetWindowArea.size.X, BesideSideSheetWindowArea.size.Y)
		end
		Config1.PageViewClipper.Size = _UDim2
		
		if IsPortrait then
			Config1.PageViewClipper.Position = UDim2.new(0.5, 0, 0, Config1.HubBar.Position.Y.Offset + Config1.HubBar.AbsoluteSize.Y)
		else
			Config1.PageViewClipper.Position = UDim2.new(Config1.PageViewClipper.Position.X.Scale, Config1.PageViewClipper.Position.X.Offset, 0.5, -YOffset1 / 2)
		end
	end
	
	if FFlagSideSheetOpenPeoplePage or FFlagKeepSideSheetOpenBesideMenu then
		local function scheduleSideSheetPeoplePageLayoutRefresh()
			-- upvalues: Config1 (copy), DoesMenuPageCloseSideSheetFunction (upval), GetSideSheetVisibilityFunction (upval), FFlagSideSheetOpenPeoplePage (upval), GetDidSideSheetOpenWithPeoplePageFunction (upval), GetIsPeoplePageOpenFunction (upval), FFlagKeepSideSheetOpenBesideMenu (upval), GetIsMenuShownBesideSideSheetFunction (upval), shouldInsetMenuForSideSheet (copy), SetIsMenuShownBesideSideSheetFunction (upval), onScreenSizeChanged (copy), getCurrentPageName (copy), publishIsMenuShownBesideSideSheet (copy), isSideSheetPairedWithPeoplePage (copy), shouldShowSettingsHubModal (copy)
			if not DoesMenuPageCloseSideSheetFunction(getCurrentPageName()) and not GetSideSheetVisibilityFunction() and (isSideSheetPairedWithPeoplePage() and GetIsPeoplePageOpenFunction() or FFlagKeepSideSheetOpenBesideMenu and GetIsMenuShownBesideSideSheetFunction(false)) then return end
			local ShouldInsetMenuForSideSheet = if FFlagKeepSideSheetOpenBesideMenu then shouldInsetMenuForSideSheet() elseif FFlagSideSheetOpenPeoplePage then GetDidSideSheetOpenWithPeoplePageFunction() and (GetSideSheetVisibilityFunction() and GetIsPeoplePageOpenFunction()) else FFlagSideSheetOpenPeoplePage and (GetSideSheetVisibilityFunction() and GetIsPeoplePageOpenFunction())
			local Escape = if ShouldInsetMenuForSideSheet then Enum.SelectionBehavior.Escape else Enum.SelectionBehavior.Stop
			
			if Config1.Modal then
				Config1.Modal.Visible = shouldShowSettingsHubModal()
			end
			if FFlagKeepSideSheetOpenBesideMenu then
				publishIsMenuShownBesideSideSheet()
			end
			if Config1.Page then
				Config1.Page.SelectionBehaviorLeft = Escape
			end
			if Config1.PageViewClipper then
				Config1.PageViewClipper.SelectionBehaviorLeft = Escape
			end
			if not Config1._sideSheetLayoutRefreshScheduled then
				Config1._sideSheetLayoutRefreshScheduled = true
				task.defer(function()
					-- upvalues: Config1 (upval), onScreenSizeChanged (upval)
					Config1._sideSheetLayoutRefreshScheduled = false
					
					if Config1.Visible and Config1.MenuContainer then
						onScreenSizeChanged()
					end
				end)
			end
		end
		
		Config1._scheduleSideSheetLayoutRefresh = scheduleSideSheetPeoplePageLayoutRefresh
		Config1._sideSheetLayoutEffectDispose = SignalsModule.createEffect(function(p2)
			-- upvalues: GetSideSheetVisibilityFunction (upval), GetSideSheetDrawerWidthFunction (upval), GetIsPeoplePageOpenFunction (upval), GetDidSideSheetOpenWithPeoplePageFunction (upval), scheduleSideSheetPeoplePageLayoutRefresh (copy)
			GetSideSheetVisibilityFunction(p2)
			GetSideSheetDrawerWidthFunction(p2)
			GetIsPeoplePageOpenFunction(p2)
			GetDidSideSheetOpenWithPeoplePageFunction(p2)
			scheduleSideSheetPeoplePageLayoutRefresh()
		end)
	end
	local function onPreferredTransparencyChanged() --[[ Line: 2475 | Recovered 5 calls inlined by the compiler ]]
		-- upvalues: Config1 (copy), ThemeModule (upval), GuiService (upval)
		Config1.MenuContainer.BackgroundTransparency = ThemeModule.transparency("MenuContainer", 1) * GuiService.PreferredTransparency
	end
	
	local function toggleQuickProfilerFromHotkey(p2, UserInputState, _)
		-- upvalues: UserInputService (upval), GameSettings (upval)
		if not UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) and not UserInputService:IsKeyDown(Enum.KeyCode.RightControl) then return end
		if p2 == "Show Quick Profiler" and UserInputState and UserInputState == Enum.UserInputState.Begin then
			GameSettings.PerformanceStatsVisible = not GameSettings.PerformanceStatsVisible
		end
	end
	
	local function toggleDevConsole(p2, UserInputState, _)
		-- upvalues: DevConsoleMasterModule (upval)
		if p2 == "Open Dev Console" and UserInputState and UserInputState == Enum.UserInputState.Begin then
			DevConsoleMasterModule:ToggleVisibility()
		end
	end
	
	local Flag2 = IsEnabled
	local Map = {
		[Enum.UserInputType.Gamepad1] = true,
		[Enum.UserInputType.Gamepad2] = true,
		[Enum.UserInputType.Gamepad3] = true,
		[Enum.UserInputType.Gamepad4] = true,
		[Enum.KeyCode.Left] = true,
		[Enum.KeyCode.Right] = true,
		[Enum.KeyCode.Up] = true,
		[Enum.KeyCode.Down] = true,
		[Enum.KeyCode.Tab] = true,
		[Enum.UserInputType.Touch] = false,
		[Enum.UserInputType.MouseButton1] = false,
		[Enum.UserInputType.MouseButton2] = false
	}
	UserInputService.InputBegan:connect(function(Input)
		-- upvalues: Map (copy), Flag2 (ref)
		if Input.UserInputType and Map[Input.UserInputType] ~= nil then
			Flag2 = Map[Input.UserInputType]
			
			return
		end
		if Input.KeyCode and Map[Input.KeyCode] then
			Flag2 = Map[Input.KeyCode]
		end
	end)
	UserInputService.InputChanged:connect(function(Input)
		-- upvalues: Flag2 (ref)
		if Input.KeyCode == Enum.KeyCode.Thumbstick1 or Input.KeyCode == Enum.KeyCode.Thumbstick2 then
			if Input.Position.magnitude >= 0.25 then
				Flag2 = true
			end
		elseif Input.UserInputType == Enum.UserInputType.Touch or Input.UserInputType == Enum.UserInputType.MouseMovement then
			Flag2 = false
		end
	end)
	local Callback = nil
	
	local function v191(A: number, Enabled)
		-- upvalues: FFlagInfo (upval), Config1 (copy), Callback (ref)
		if FFlagInfo.FFlagInExperienceReportClosingBugfix and not Config1.HubBar.Visible then return end
		local CallbackResult: number = Callback(Config1.Pages.CurrentPage)
		
		if CallbackResult < 0 then return end
		local NewCallbackResult = CallbackResult + A
		
		if Enabled then
			if #Config1.TabHeaders < NewCallbackResult then
				NewCallbackResult = 1
			elseif NewCallbackResult < 1 then
				NewCallbackResult = #Config1.TabHeaders
			end
		end
		local TabHeader = Config1.TabHeaders[NewCallbackResult]
		
		if TabHeader then
			for i, _ in pairs(Config1.Pages.PageTable) do
				if i:GetTabHeader() == TabHeader then
					Config1:SwitchToPage(i, true, A)
					break
				end
			end
		end
	end
	
	local function FunctionToBind(_, UserInputState, Input)
		-- upvalues: v191 (copy)
		if UserInputState == Enum.UserInputState.Begin then
			v191(if Input.KeyCode == Enum.KeyCode.ButtonR1 then 1 elseif Input.KeyCode == Enum.KeyCode.ButtonL1 then -1 else 0, true)
		end
	end
	
	local function v193(Input)
		-- upvalues: UserInputService (upval), v191 (copy)
		if Input.KeyCode == Enum.KeyCode.Tab then
			v191(if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift) then -1 else 1, true)
		end
	end
	
	local function FunctionToBind1(_, UserInputState, Input)
		-- upvalues: Config1 (copy)
		if UserInputState == Enum.UserInputState.Begin then
			Config1:ScrollPixels(if Input.KeyCode == Enum.KeyCode.PageUp then -100 elseif Input.KeyCode == Enum.KeyCode.PageDown then 100 else 0)
		end
	end
	
	if FFlagInfo.isInExperienceUIVREnabled or FFlagInfo.FFlagEnableSettingsHubUIDelegateRollout then
		Config1.SettingsUIDelegate = require(RobloxGui.Modules.Settings.SettingsUIDelegate).new(Config1)
	end
	createGui()
	
	if SettingsHubRaceConditionFix then
		setupVoiceListeners()
	end
	Callback = function(CurrentPage)
		-- upvalues: Config1 (copy)
		local TabHeader = CurrentPage:GetTabHeader()
		
		if not TabHeader then
			return -1
		end
		for i, TabHeader1 in pairs(Config1.TabHeaders) do
			if TabHeader1 == TabHeader then
				return i
			end
		end
		return -1
	end
	
	local _ = nil
	
	local function v180(ZIndex, Gui)
		-- upvalues: v180 (ref)
		if Gui:IsA("GuiObject") then
			Gui.ZIndex = ZIndex
			local Children = Gui:GetChildren()
			
			for i = 1, #Children do
				v180(ZIndex, Children[i])
			end
		end
	end
	
	local function AddHeader(Gui, p2)
		-- upvalues: Config1 (copy), v180 (ref)
		if not Gui then return end
		table.insert(Config1.TabHeaders, Gui)
		p2.TabPosition = #Config1.TabHeaders
		local XScale = 1 / #Config1.TabHeaders
		
		for i = 1, #Config1.TabHeaders do
			Config1.TabHeaders[i].Size = UDim2.new(XScale, 0, 1, 0)
		end
		v180(3, Gui)
		Gui.Parent = Config1.HubBarContainer
	end
	
	local function RemoveHeader(TabHeader)
		-- upvalues: Config1 (copy)
		local v1: number? = nil
		
		for i = 1, #Config1.TabHeaders do
			if Config1.TabHeaders[i] ~= TabHeader then
				continue
			end
			v1 = i
			table.remove(Config1.TabHeaders, i)
			break
		end
		if v1 then
			for i = v1, #Config1.TabHeaders do
				local TabHeader1 = Config1.TabHeaders[i]
				TabHeader1.Position = UDim2.new(TabHeader1.Position.X.Scale, TabHeader1.Position.X.Offset - TabHeader.AbsoluteSize.X, TabHeader1.Position.Y.Scale, TabHeader1.Position.Y.Offset)
			end
		end
		TabHeader.Parent = nil
	end
	
	function Config1:AddPage(CapturesPage)
		-- upvalues: Config1 (copy), AddHeader (copy), setBottomBarSelection (copy), FFlagInfo (upval), setTabHeaderSelection (copy), updateTabHeaderWrapping (copy)
		Config1.Pages.PageTable[CapturesPage] = true
		AddHeader(CapturesPage:GetTabHeader(), CapturesPage)
		CapturesPage.Page.Position = UDim2.new(CapturesPage.TabPosition - 1, 0, 0, 0)
		CapturesPage.LastSelectableObjectsUpdated:connect(function()
			-- upvalues: setBottomBarSelection (upval), CapturesPage (copy)
			setBottomBarSelection(CapturesPage)
		end)
		
		if FFlagInfo.FFlagIEMTabFocusNav then
			setTabHeaderSelection(CapturesPage)
			updateTabHeaderWrapping()
			CapturesPage.FirstSelectableObjectsUpdated:connect(function()
				-- upvalues: CapturesPage (copy), FFlagInfo (upval)
				if not FFlagInfo.FFlagIEMTabFocusNav then return end
				local TabHeader = CapturesPage:GetTabHeader()
				
				if not TabHeader then return end
				for _, FirstSelectableObject in CapturesPage.FirstSelectableObjects do
					FirstSelectableObject.NextSelectionUp = TabHeader
					TabHeader.NextSelectionDown = FirstSelectableObject
				end
			end)
		end
	end
	
	function Config1:RemovePage(p3)
		-- upvalues: Config1 (copy), RemoveHeader (copy), FFlagInfo (upval)
		Config1.Pages.PageTable[p3] = nil
		RemoveHeader(p3:GetTabHeader())
		p3.LastSelectableObjectsUpdated:disconnect()
		
		if FFlagInfo.FFlagIEMTabFocusNav then
			p3.FirstSelectableObjectsUpdated:disconnect()
			
			if not FFlagInfo.FFlagIEMTabFocusNav then return end
			for _, TabHeader in Config1.TabHeaders do
				TabHeader.NextSelectionLeft = nil
				TabHeader.NextSelectionRight = nil
			end
			local CountTabHeaders = #Config1.TabHeaders
			
			if CountTabHeaders < 2 then return end
			Config1.TabHeaders[1].NextSelectionLeft = Config1.TabHeaders[CountTabHeaders]
			Config1.TabHeaders[CountTabHeaders].NextSelectionRight = Config1.TabHeaders[1]
		end
	end
	
	function Config1:HideBar()
		-- upvalues: Config1 (copy), removeBottomBarBindings (copy)
		Config1.HubBar.Visible = false
		Config1.PageViewClipper.Visible = false
		
		if Config1.BottomButtonFrame then
			removeBottomBarBindings()
		end
	end
	
	function Config1:ShowBar()
		-- upvalues: Config1 (copy), UtilityModule (upval), ThemeModule (upval), setBottomBarSelection (copy), setBottomBarBindings (copy)
		Config1.HubBar.Visible = true
		Config1.PageViewClipper.Visible = true
		
		if Config1.BottomButtonFrame then
			local CurrentPage = nil
			CurrentPage = Config1.Pages.CurrentPage
			
			if (not UtilityModule:IsPortrait() and not UtilityModule:IsSmallTouchScreen() or ThemeModule.AlwaysShowBottomBar()) and (CurrentPage ~= nil and CurrentPage.ShouldShowBottomBar == true) then
				setBottomBarBindings()
				setBottomBarSelection(Config1.Pages.CurrentPage)
			end
		end
	end
	
	function Config1:ScrollPixels(p4)
		-- upvalues: Config1 (copy)
		Config1.PageView.CanvasPosition = Vector2.new(0, (math.max(0, (math.min(Config1.PageView.CanvasPosition.Y + p4, Config1.PageView.CanvasSize.Y.Offset - Config1.PageViewClipper.AbsoluteSize.y)))))
	end
	
	function Config1:ScrollToFrame(Frame: Frame, p4)
		-- upvalues: Flag2 (ref), Config1 (copy), ConstantsModule (upval)
		if Flag2 or p4 then
			local YDelta = Frame.AbsolutePosition.y - Config1.Pages.CurrentPage.Page.AbsolutePosition.y
			local NewYDelta = YDelta + Frame.AbsoluteSize.y
			
			if YDelta < Config1.PageView.CanvasPosition.y then
				Config1.PageView.CanvasPosition = Vector2.new(0, YDelta)
				
				return
			end
			if Config1.Pages.CurrentPage.Page.Name == ConstantsModule.PeoplePageKey and Config1.PageView.AbsoluteSize.Y - ConstantsModule.PeoplePageScrollBuffer < NewYDelta - Config1.PageView.CanvasPosition.y then
				Config1.PageView.CanvasPosition = Vector2.new(0, NewYDelta - Config1.PageView.AbsoluteSize.Y + ConstantsModule.PeoplePageScrollBuffer)
				
				return
			end
			if Config1.PageViewClipper.Size.Y.Offset < NewYDelta - Config1.PageView.CanvasPosition.y then
				Config1.PageView.CanvasPosition = Vector2.new(0, NewYDelta - Config1.PageViewClipper.Size.Y.Offset)
			end
		end
	end
	
	function Config1:GetFirstPageWithTabHeader()
		-- upvalues: Config1 (copy)
		local v2 = nil
		
		for i, _ in pairs(Config1.Pages.PageTable) do
			if i:GetTabHeader() ~= nil and i.TabPosition == 1 then
				v2 = i
				break
			end
		end
		if v2 == nil then
			error("No page with tab header found")
			
			return nil
		else
			return v2
		end
	end
	
	function Config1:InitInPage(CurrentPage)
		-- upvalues: Config1 (copy), UtilityModule (upval), ThemeModule (upval), setBottomBarSelection (copy), IsSideSheetEnabledModule (upval), FFlagKeepSideSheetOpenBesideMenu (upval), ChangedConnection (ref), setBottomBarBindings (copy), shouldShowBottomBar (copy), shouldShowHubBar (copy), updatePageTitleHeader (copy)
		local TabPosition = CurrentPage.TabPosition
		
		for i, _ in pairs(Config1.Pages.PageTable) do
			if i ~= CurrentPage then
				i:Hide(-1, TabPosition, true, nil, Config1.PageViewInnerFrame)
			end
		end
		if UtilityModule:IsSmallTouchScreen() and Config1.BottomButtonFrame then
			if shouldShowBottomBar(CurrentPage) then
				setBottomBarBindings()
				setBottomBarSelection(CurrentPage)
			else
				Config1.BottomButtonFrame.Visible = false
			end
			Config1.HubBar.Visible = shouldShowHubBar(CurrentPage)
		end
		local IsIsPageClipped = CurrentPage.IsPageClipped == true
		Config1.PageViewClipper.ClipsDescendants = IsIsPageClipped
		Config1.PageView.ClipsDescendants = IsIsPageClipped
		Config1.PageViewInnerFrame.ClipsDescendants = IsIsPageClipped
		Config1.Pages.CurrentPage = CurrentPage
		Config1.Pages.CurrentPage.Active = true
		Config1.CurrentPageSignal:fire(Config1.Pages.CurrentPage and Config1.Pages.CurrentPage.Page.Name or nil)
		
		if FFlagKeepSideSheetOpenBesideMenu and Config1._scheduleSideSheetLayoutRefresh then
			Config1._scheduleSideSheetLayoutRefresh()
		end
		if IsSideSheetEnabledModule then
			local CurrentPage1 = Config1.Pages.CurrentPage
			updatePageTitleHeader(CurrentPage1)
		end
		Config1.PageView.CanvasSize = UDim2.new(0, 0, 0, Config1.Pages.CurrentPage:GetSize().Y)
		ChangedConnection = Config1.Pages.CurrentPage.Page.Changed:connect(function(p4)
			-- upvalues: Config1 (upval)
			if p4 == "AbsoluteSize" then
				Config1.PageView.CanvasSize = UDim2.new(0, 0, 0, Config1.Pages.CurrentPage:GetSize().Y)
			end
		end)
	end
	
	function Config1:SwitchToPage(CurrentPage, p4, p5: number, p6: boolean, _, p7)
		-- upvalues: Config1 (copy), FFlagInfo (upval), FixReportButtonCutOff (upval), UtilityModule (upval), ThemeModule (upval), IsSideSheetEnabledModule (upval), FFlagKeepSideSheetOpenBesideMenu (upval), applySharedMenuContainer (copy), shouldInsetMenuForSideSheet (copy), FFlagSideSheetOpenPeoplePage (upval), GetDidSideSheetOpenWithPeoplePageFunction (upval), GetSideSheetVisibilityFunction (upval), GetIsPeoplePageOpenFunction (upval), GetSideSheetDrawerWidthFunction (upval), IsNotFIntSideSheetLoadBehaviorMatch (upval), NominalSideSheetWidth (upval), ChangedConnection (ref), Connection (ref), setBottomBarSelection (copy), onScreenSizeChanged (copy), CryoModule (upval), IXPServiceWrapper (upval), RbxAnalyticsService (upval), ConstantsModule (upval), FlagsModule (upval), ExperienceMenuSessionManagerInstance (upval), ReactPageSignalModule (upval), setBottomBarBindings (copy), shouldShowHubBar (copy), shouldShowBottomBar (copy), isSideSheetPairedWithPeoplePage (copy), updatePageTitleHeader (copy), shouldUseSideSheetPeoplePageLayout (copy), getSideSheetMenuInset (copy)
		if Config1.Pages.PageTable[CurrentPage] == nil then return end
		if FFlagInfo.FFlagPreventHiddenSwitchPage and Config1:GetVisibility() == false then return end
		if FixReportButtonCutOff then
			if CurrentPage.Page.Name == "ReportAbuseMenuNewContainerPage" then
				Config1.PageViewInnerFrame.UIPadding.PaddingTop = UDim.new(0, 0)
			else
				Config1.PageViewInnerFrame.UIPadding.PaddingTop = UDim.new(0, 5)
			end
		end
		local _UDim = UDim.new(0, 0)
		local _UDim1 = UDim.new(0, 0)
		local Inverted = not (UtilityModule:IsPortrait() or UtilityModule:IsSmallTouchScreen()) or ThemeModule.AlwaysShowBottomBar()
		
		if not UtilityModule:IsSmallTouchScreen() then
			Inverted = true
		end
		if Config1.HubBar then
			if not shouldShowHubBar(CurrentPage) and not CurrentPage.DisableTopPadding then
				_UDim = UDim.new(0, Config1.HubBar.AbsoluteSize.Y)
			end
		end
		if not IsSideSheetEnabledModule and Config1.BottomButtonFrame and Inverted then
			local CurrentPage1 = CurrentPage or Config1.Pages.CurrentPage
			
			if (UtilityModule:IsPortrait() or UtilityModule:IsSmallTouchScreen()) and not ThemeModule.AlwaysShowBottomBar() or (CurrentPage1 == nil or CurrentPage1.ShouldShowBottomBar ~= true) then
				_UDim1 = UDim.new(0, Config1.BottomButtonFrame.AbsoluteSize.Y)
			end
		end
		local HubPaddingResult = ThemeModule.HubPadding()
		Config1.MenuContainerPadding.PaddingLeft = HubPaddingResult.PaddingLeft
		Config1.MenuContainerPadding.PaddingRight = HubPaddingResult.PaddingRight
		Config1.MenuContainerPadding.PaddingBottom = HubPaddingResult.PaddingBottom + _UDim1
		Config1.MenuContainerPadding.PaddingTop = HubPaddingResult.PaddingTop + _UDim
		local MenuContainerPositionResult = ThemeModule.MenuContainerPosition(Config1.SettingsUIDelegate)
		local ApplySharedMenuContainerResult = nil
		local ApplySharedMenuContainerResult2 = nil
		local ApplySharedMenuContainerResult3 = nil
		
		if FFlagKeepSideSheetOpenBesideMenu then
			ApplySharedMenuContainerResult, ApplySharedMenuContainerResult2, ApplySharedMenuContainerResult3 = applySharedMenuContainer(MenuContainerPositionResult)
		else
			local Position = MenuContainerPositionResult.Position
			local AnchorPoint = MenuContainerPositionResult.AnchorPoint
			local SideSheetMenuInset = getSideSheetMenuInset()
			local AnchorPoint1 = nil
			local Position1 = nil
			if SideSheetMenuInset <= 0 then
				Position1 = Position
				AnchorPoint1 = AnchorPoint
			else
				Position1 = UDim2.new(Position.X.Scale, Position.X.Offset + SideSheetMenuInset / 2, 0.5, 0)
				AnchorPoint1 = Vector2.new(AnchorPoint.X, 0.5)
			end
			ApplySharedMenuContainerResult = Position1
			ApplySharedMenuContainerResult2 = AnchorPoint1
			ApplySharedMenuContainerResult3 = MenuContainerPositionResult.Size
		end
		Config1.MenuContainer.Position = ApplySharedMenuContainerResult
		Config1.MenuContainer.Size = ApplySharedMenuContainerResult3
		Config1.MenuContainer.AnchorPoint = ApplySharedMenuContainerResult2
		
		if p5 == nil and Config1.Pages.CurrentPage and Config1.Pages.CurrentPage.TabHeader and CurrentPage and CurrentPage.TabHeader then
			p5 = if Config1.Pages.CurrentPage.TabHeader.AbsolutePosition.x < CurrentPage.TabHeader.AbsolutePosition.x then 1 else -1
		end
		if p5 == nil then
			p5 = 1
		end
		if FFlagKeepSideSheetOpenBesideMenu and IsSideSheetEnabledModule and shouldInsetMenuForSideSheet() then
			p6 = true
		end
		if Config1.Pages.CurrentPage and ChangedConnection ~= nil then
			ChangedConnection:disconnect()
			Config1.Pages.CurrentPage.Active = false
		end
		if FFlagInfo.FFlagFixDisabledScrollOnIos and Connection ~= nil then
			Connection:Disconnect()
			Connection = nil
		end
		local TabPosition = CurrentPage.TabPosition
		
		for CurrentPage4, _ in pairs(Config1.Pages.PageTable) do
			if CurrentPage4 ~= CurrentPage then
				CurrentPage4:Hide(-p5, TabPosition, p6, nil, Config1.PageViewInnerFrame, CurrentPage4 == Config1.Pages.CurrentPage)
			end
		end
		if Config1.BottomButtonFrame then
			if shouldShowBottomBar(CurrentPage) then
				setBottomBarBindings()
				setBottomBarSelection(CurrentPage)
			else
				Config1.BottomButtonFrame.Visible = false
			end
			Config1.HubBar.Visible = shouldShowHubBar(CurrentPage)
		end
		if FFlagInfo.FFlagIEMTabFocusNav and FFlagInfo.FFlagIEMTabFocusNav then
			local TabHeader = CurrentPage:GetTabHeader()
			
			if TabHeader then
				for _, FirstSelectableObject in CurrentPage.FirstSelectableObjects do
					FirstSelectableObject.NextSelectionUp = TabHeader
					TabHeader.NextSelectionDown = FirstSelectableObject
				end
			end
		end
		local IsIsPageClipped = CurrentPage.IsPageClipped == true
		Config1.PageViewClipper.ClipsDescendants = IsIsPageClipped
		Config1.PageView.ClipsDescendants = IsIsPageClipped
		Config1.PageViewInnerFrame.ClipsDescendants = IsIsPageClipped
		Config1.Pages.CurrentPage = CurrentPage
		Config1.Pages.CurrentPage:Display(Config1.PageViewInnerFrame, p6)
		Config1.Pages.CurrentPage.Active = true
		Config1.CurrentPageSignal:fire(Config1.Pages.CurrentPage and Config1.Pages.CurrentPage.Page.Name or nil)
		
		if FFlagKeepSideSheetOpenBesideMenu and Config1._scheduleSideSheetLayoutRefresh then
			Config1._scheduleSideSheetLayoutRefresh()
		end
		if IsSideSheetEnabledModule then
			local CurrentPage2 = Config1.Pages.CurrentPage
			updatePageTitleHeader(CurrentPage2)
		end
		local CurrentPage3 = nil
		CurrentPage3 = Config1.Pages.CurrentPage
		
		if CurrentPage3 ~= nil and CurrentPage3.ShouldDisableDefaultScroll == true then
			Config1.PageView.ScrollBarThickness = 0
			Config1.PageView.ScrollingEnabled = false
			Config1.PageView.CanvasPosition = Vector2.new(0, 0)
			Config1.PageView.CanvasSize = UDim2.new(1, 0, 1, 0)
			
			if FFlagInfo.FFlagFixDisabledScrollOnIos then
				Connection = Config1.PageView:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
					-- upvalues: Config1 (upval)
					if Config1.PageView.CanvasPosition.Magnitude > 0 then
						Config1.PageView.CanvasPosition = Vector2.new(0, 0)
					end
				end)
			end
		else
			Config1.PageView.ScrollBarThickness = ThemeModule.DefaultScrollBarThickness
			Config1.PageView.ScrollingEnabled = true
			Config1.PageView.CanvasSize = UDim2.new(0, 0, 0, Config1.Pages.CurrentPage:GetSize().Y)
		end
		ChangedConnection = Config1.Pages.CurrentPage.Page.Changed:connect(function(p8)
			-- upvalues: Config1 (upval)
			if p8 == "AbsoluteSize" then
				local CurrentPage = nil
				CurrentPage = Config1.Pages.CurrentPage
				
				if CurrentPage == nil or CurrentPage.ShouldDisableDefaultScroll ~= true then
					Config1.PageView.CanvasSize = UDim2.new(0, 0, 0, Config1.Pages.CurrentPage:GetSize().Y)
				end
			end
		end)
		
		if Config1.MenuStack[#Config1.MenuStack] ~= Config1.Pages.CurrentPage and not p4 then
			Config1.MenuStack[#Config1.MenuStack + 1] = Config1.Pages.CurrentPage
		end
		if CurrentPage.DisableTopPadding then
			onScreenSizeChanged()
		end
		local JoinResult = { universeid = tostring(game.GameId) }
		
		if FFlagInfo.GetFFlagReportAbuseMenuEntrypointAnalytics() and p7 then
			JoinResult = CryoModule.Dictionary.join(JoinResult, p7)
		end
		if FFlagInfo.FFlagRespawnChromeShortcutTelemetry and JoinResult.used_shortcut == nil then
			JoinResult.used_shortcut = false
		end
		if JoinResult.playsessionid == nil then
			JoinResult.playsessionid = Config1.playSessionId
		end
		if CurrentPage then
			if FFlagInfo.FFlagHelpPageIXPExposure and Config1.HelpPage == CurrentPage and not Config1.HelpPageIXPFetched then
				IXPServiceWrapper:LogUserLayerExposure(FFlagInfo.FStringHelpPageIXPLayer)
				Config1.HelpPageIXPFetched = true
			end
			if Config1.GameSettingsPage == CurrentPage then
				RbxAnalyticsService:SetRBXEventStream(ConstantsModule.AnalyticsTargetName, "open_GameSettings_tab", ConstantsModule.AnalyticsMenuActionName, JoinResult)
				
				if FlagsModule.FFlagIEMSettingsLogExposureIXPFlags and not Config1.GameSettingsPageReorderIXPFetched then
					IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FFlagInfo.GetFStringInExperienceMenuIXPLayer())
					Config1.GameSettingsPageReorderIXPFetched = true
				end
			else
				RbxAnalyticsService:SetRBXEventStream(ConstantsModule.AnalyticsTargetName, "open_" .. CurrentPage.Page.Name .. "_tab", ConstantsModule.AnalyticsMenuActionName, JoinResult)
			end
			ExperienceMenuSessionManagerInstance:MenuSwitchToPage(CurrentPage.Page)
		else
			RbxAnalyticsService:SetRBXEventStream(ConstantsModule.AnalyticsTargetName, "open_unknown_tab", ConstantsModule.AnalyticsMenuActionName, JoinResult)
			ExperienceMenuSessionManagerInstance:CloseOpenedMenuTab()
		end
		if FFlagInfo.FFlagAddTraversalHistory and FFlagInfo.FFlagIntegrateTraversalHistoryInSideSheet then
			ReactPageSignalModule(false).setCurrentReactPage(nil)
		end
	end
	
	function Config1:SetActive(Active)
		-- upvalues: Config1 (copy)
		Config1.Active = Active
		
		if Config1.Pages.CurrentPage then
			Config1.Pages.CurrentPage.Active = Active
		end
	end
	
	function clearMenuStack()
		-- upvalues: Config1 (copy)
		while Config1.MenuStack and #Config1.MenuStack > 0 do
			Config1:PopMenu()
		end
	end
	
	function setOverrideMouseIconBehavior()
		-- upvalues: Config1 (copy), UserInputService (upval), VRService (upval), MouseIconOverrideService (upval), SettingsHubCursorOverride (upval)
		if not Config1.Visible then return end
		if UserInputService:GetLastInputType() == Enum.UserInputType.Gamepad1 or VRService.VREnabled then
			MouseIconOverrideService.push(SettingsHubCursorOverride, Enum.OverrideMouseIconBehavior.ForceHide)
		else
			MouseIconOverrideService.push(SettingsHubCursorOverride, Enum.OverrideMouseIconBehavior.ForceShow)
		end
	end
	
	function checkLeaveGameUpsell()
		-- upvalues: FFlagInfo (upval), Config1 (copy), ConstantsModule1 (upval), Default (upval), CheckLeaveGameUpsellCooldown (upval)
		if not FFlagInfo.GetFFlagEnableLeaveGameUpsellEntrypoint() then return end
		if not Config1.sessionStartTime then
			Config1.sessionStartTime = os.time()
		end
		if not Config1.sessionStartTime then return end
		if not Config1.checkedUpsell and Config1.leaveGameUpsellProp == ConstantsModule1.PHONE_UPSELL_VALUE_PROP.None then
			Config1.checkedUpsell = true
			Config1.leaveGameUpsellProp = Default:FetchPhoneVerificationUpsell(ConstantsModule1.EXIT_CONFIRMATION_PHONE_UPSELL_IXP_LAYER, Config1.sessionStartTime, true)
			Config1.LeaveGameUpsellPage:SetUpsellProp(Config1.leaveGameUpsellProp)
			task.delay(CheckLeaveGameUpsellCooldown, function()
				-- upvalues: Config1 (upval)
				Config1.checkedUpsell = false
			end)
			
			return
		end
		if Config1.checkedUpsell then
			local PhoneVerificationUpsell = Default:FetchPhoneVerificationUpsell(ConstantsModule1.EXIT_CONFIRMATION_PHONE_UPSELL_IXP_LAYER, Config1.sessionStartTime, false)
			
			if Config1.leaveGameUpsellProp ~= PhoneVerificationUpsell then
				Config1.leaveGameUpsellProp = PhoneVerificationUpsell
				Config1.LeaveGameUpsellPage:SetUpsellProp(Config1.leaveGameUpsellProp)
			end
		end
	end
	
	local function getDarkenBackgroundGoalTransparency() --[[ Line: 3076 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: FFlagInfo (upval), Config1 (copy), ThemeModule (upval)
		return if FFlagInfo.isInExperienceUIVREnabled then Config1.SettingsUIDelegate:getDarkBackgroundTheme().Transparency else ThemeModule.transparency("DarkenBackground")
	end
	
	local function fadeDarkenBackgroundWithSideSheet(Enabled)
		-- upvalues: Config1 (copy), TweenService (upval), GetSideSheetAnimationDurationFunction (upval), FFlagInfo (upval), ThemeModule (upval), getDarkenBackgroundGoalTransparency (copy)
		local DarkenBackground = Config1.DarkenBackground
		
		if not DarkenBackground then return end
		if Config1.DarkenBackgroundTween then
			Config1.DarkenBackgroundTween:Cancel()
		end
		Config1._isFadingOutSideSheetDarkenBackground = not Enabled
		
		if Enabled then
			if not DarkenBackground.Visible then
				DarkenBackground.BackgroundTransparency = 1
			end
			DarkenBackground.Visible = true
		end
		local Tween = TweenService:Create(DarkenBackground, TweenInfo.new(GetSideSheetAnimationDurationFunction(), Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
			BackgroundTransparency = if Enabled then getDarkenBackgroundGoalTransparency() else 1
		})
		Config1.DarkenBackgroundTween = Tween
		Tween.Completed:Connect(function(PlaybackState)
			-- upvalues: Config1 (upval), Tween (copy), Enabled (copy), FFlagInfo (upval), DarkenBackground (copy)
			if PlaybackState == Enum.PlaybackState.Completed and Config1.DarkenBackgroundTween == Tween then
				Config1.DarkenBackgroundTween = nil
				Config1._isFadingOutSideSheetDarkenBackground = false
				
				if not Enabled and FFlagInfo.FFlagSettingsHubIndependentBackgroundVisibility then
					DarkenBackground.Visible = false
				end
			end
		end)
		Tween:Play()
	end
	
	local Callback2 = if FFlagInfo.FFlagSettingsHubIndependentBackgroundVisibility then function(Visible, p8, p9)
		-- upvalues: Config1 (copy), FFlagKeepSideSheetOpenBesideMenu (upval), InExperienceAppChatModalModule (upval), ConstantsModule (upval), FFlagSideSheetOpenPeoplePage (upval), GetDidSideSheetOpenWithPeoplePageFunction (upval), GetSideSheetVisibilityFunction (upval), GetIsPeoplePageOpenFunction (upval), GetSideSheetAnimationDurationFunction (upval), FFlagInfo (upval), ThemeModule (upval), TweenService (upval), getDarkenBackgroundGoalTransparency (copy), isSideSheetPairedWithPeoplePage (copy)
		if not Config1.DarkenBackground then return end
		if FFlagKeepSideSheetOpenBesideMenu then
			if Config1._isDarkenBackgroundHeldForSideSheet then return end
			if not Visible and Config1._isFadingOutSideSheetDarkenBackground then return end
			Config1._isFadingOutSideSheetDarkenBackground = false
		end
		if not Visible and Config1.DarkenBackground.Visible and (InExperienceAppChatModalModule:getVisible() or Config1.Visible) then return end
		local BackgroundTransparency = 1
		local Quart = Enum.EasingStyle.Quart
		local ShieldCloseAnimationTweenTime = if ConstantsModule then ConstantsModule.ShieldCloseAnimationTweenTime else 0.4
		local IsPeoplePageOpen = if p9 == nil then if FFlagSideSheetOpenPeoplePage then GetDidSideSheetOpenWithPeoplePageFunction() and (GetSideSheetVisibilityFunction() and GetIsPeoplePageOpenFunction()) else FFlagSideSheetOpenPeoplePage and (GetSideSheetVisibilityFunction() and GetIsPeoplePageOpenFunction()) else p9
		local SideSheetAnimationDuration = if IsPeoplePageOpen then GetSideSheetAnimationDurationFunction() else ShieldCloseAnimationTweenTime
		
		if Visible then
			BackgroundTransparency = getDarkenBackgroundGoalTransparency()
			Quart = Enum.EasingStyle.Quad
			local ShieldOpenAnimationTweenTime = if ConstantsModule then ConstantsModule.ShieldOpenAnimationTweenTime else 0.5
			local IsSideSheetPairedWithPeoplePage = isSideSheetPairedWithPeoplePage()
			SideSheetAnimationDuration = if IsSideSheetPairedWithPeoplePage and GetSideSheetVisibilityFunction() then GetSideSheetAnimationDurationFunction() else ShieldOpenAnimationTweenTime
		end
		if p8 then
			if Config1.DarkenBackgroundTween then
				Config1.DarkenBackgroundTween:Cancel()
				Config1.DarkenBackgroundTween = nil
			end
			Config1.DarkenBackground.BackgroundTransparency = BackgroundTransparency
		else
			local _TweenInfo = TweenInfo.new(SideSheetAnimationDuration, Quart, Enum.EasingDirection.Out)
			
			if Config1.DarkenBackgroundTween then
				Config1.DarkenBackgroundTween:Cancel()
			end
			Config1.DarkenBackgroundTween = TweenService:Create(Config1.DarkenBackground, _TweenInfo, { BackgroundTransparency = BackgroundTransparency })
			Config1.DarkenBackgroundTween:Play()
		end
		Config1.DarkenBackground.Visible = Visible
	end else nil
	
	Callback1 = function(Visible, p8, CurrentPage, _, Source1)
		-- upvalues: FFlagSideSheetOpenPeoplePage (upval), GetDidSideSheetOpenWithPeoplePageFunction (upval), GetSideSheetVisibilityFunction (upval), GetIsPeoplePageOpenFunction (upval), FFlagKeepSideSheetOpenBesideMenu (upval), shouldInsetMenuForSideSheet (copy), Config1 (copy), ToggleSideSheetFunction (upval), LogSidesheetClosedFunction (upval), Source (upval), FFlagInfo (upval), PerfUtilsModule (upval), SetIsMenuShownBesideSideSheetFunction (upval), RobloxGui (upval), Callback2 (ref), onScreenSizeChanged (copy), UtilityModule (upval), mountMenuButtons (copy), GuiService (upval), ThemeModule (upval), ExperienceMenuSessionManagerInstance (upval), ConstantsModule (upval), GetSideSheetAnimationDurationFunction (upval), GameSettings (upval), TweenService (upval), ContextActionService (upval), IsSideSheetEnabledModule (upval), FunctionToBind (copy), FunctionToBind1 (copy), setBottomBarSelection (copy), UserInputService (upval), v193 (copy), LastInputTypeChangedConnection (upval), VRService (upval), MouseIconOverrideService (upval), SettingsHubCursorOverride (upval), removeBottomBarBindings (copy), ChatSelectorModule (upval), FFlagEnableNewBackpack (upval), Features (upval), InExperienceAppChatModalModule (upval), Flag (upval), ShieldInactivePosition (upval), RbxAnalyticsService (upval), setBottomBarBindings (copy), unmountMenuButtons (copy), publishIsMenuShownBesideSideSheet (copy), onPreferredTransparencyChanged (copy), isSideSheetPairedWithPeoplePage (copy), shouldShowSettingsHubModal (copy), shouldUseSideSheetPeoplePageLayout (copy), shouldCloseShieldWithSideSheet (copy)
		local IsPeoplePageOpen = if FFlagSideSheetOpenPeoplePage then GetDidSideSheetOpenWithPeoplePageFunction() and (GetSideSheetVisibilityFunction() and GetIsPeoplePageOpenFunction()) else FFlagSideSheetOpenPeoplePage and (GetSideSheetVisibilityFunction() and GetIsPeoplePageOpenFunction())
		local ShouldInsetMenuForSideSheet = FFlagKeepSideSheetOpenBesideMenu and shouldInsetMenuForSideSheet()
		local IsKeepSideSheetOpenForMenuReplacement = false
		local IsAnimateCloseWithSideSheet = false
		
		if FFlagKeepSideSheetOpenBesideMenu then
			IsKeepSideSheetOpenForMenuReplacement = Config1._keepSideSheetOpenForMenuReplacement == true
			Config1._keepSideSheetOpenForMenuReplacement = false
			IsAnimateCloseWithSideSheet = Config1._animateCloseWithSideSheet == true
			Config1._animateCloseWithSideSheet = false
		end
		local IsSideSheetPairedWithPeoplePage = not Visible and (Config1.Visible and (not IsKeepSideSheetOpenForMenuReplacement and (not IsAnimateCloseWithSideSheet and (isSideSheetPairedWithPeoplePage() or ShouldInsetMenuForSideSheet))))
		local SideSheetCloseSource = if FFlagKeepSideSheetOpenBesideMenu then Config1._sideSheetCloseSource else nil
		
		if FFlagKeepSideSheetOpenBesideMenu then
			Config1._sideSheetCloseSource = nil
		end
		if IsSideSheetPairedWithPeoplePage then
			local SideSheetVisibility = FFlagKeepSideSheetOpenBesideMenu and GetSideSheetVisibilityFunction()
			ToggleSideSheetFunction(false)
			
			if SideSheetVisibility then
				LogSidesheetClosedFunction(if SideSheetCloseSource == nil then Source.MenuClosed else SideSheetCloseSource)
			end
		end
		if FFlagKeepSideSheetOpenBesideMenu and (IsSideSheetPairedWithPeoplePage or IsAnimateCloseWithSideSheet) then
			IsPeoplePageOpen = true
		end
		local p9 = if FFlagInfo.isInExperienceUIVREnabled then p8 or not Config1.SettingsUIDelegate:isOpenCloseAnimationAllowed() else p8
		Config1.OpenStateChangedCount += 1
		local IsNotVisibleMatch = Visible ~= Config1.Visible
		Config1.Visible = Visible
		
		if FFlagInfo.FFlagEnableInGameMenuDurationLogger and IsNotVisibleMatch and not Visible then
			PerfUtilsModule.menuClose()
		end
		if Config1.ResizedConnection then
			Config1.ResizedConnection:disconnect()
			Config1.ResizedConnection = nil
		end
		if Config1.BackBarVisibleConnection then
			Config1.BackBarVisibleConnection:disconnect()
			Config1.BackBarVisibleConnection = nil
		end
		if FFlagInfo.EngineFeatureTeleportHistoryButtons and Config1.FrontBarVisibleConnection then
			Config1.FrontBarVisibleConnection:disconnect()
			Config1.FrontBarVisibleConnection = nil
		end
		if Config1.PreferredTransparencyChangedConnection then
			Config1.PreferredTransparencyChangedConnection:disconnect()
			Config1.PreferredTransparencyChangedConnection = nil
		end
		Config1.Modal.Visible = if FFlagSideSheetOpenPeoplePage or FFlagKeepSideSheetOpenBesideMenu then shouldShowSettingsHubModal() else Config1.Visible
		
		if FFlagKeepSideSheetOpenBesideMenu then
			publishIsMenuShownBesideSideSheet()
		end
		if Config1.TabConnection then
			Config1.TabConnection:disconnect()
			Config1.TabConnection = nil
		end
		local PlayerListManagerModule = require(RobloxGui.Modules.PlayerList.PlayerListManager)
		
		if FFlagInfo.FFlagSettingsHubIndependentBackgroundVisibility then
			Callback2(Config1.Visible, p9, IsPeoplePageOpen)
		end
		if Config1.Visible then
			Config1.ResizedConnection = RobloxGui.Changed:connect(function(p10)
				-- upvalues: onScreenSizeChanged (upval), FFlagKeepSideSheetOpenBesideMenu (upval)
				if p10 == "AbsoluteSize" then
					onScreenSizeChanged(if FFlagKeepSideSheetOpenBesideMenu then true else nil)
				end
			end)
			
			if UtilityModule:IsSmallTouchScreen() then
				if Config1.PlayersPage then
					Config1.PlayersPage:CreateMenuButtonsContainer()
				end
			else
				mountMenuButtons()
			end
			if not FFlagInfo.FFlagAddTraversalBackButton then
				if (not FFlagInfo.FFlagMoveTraversalButtonToSideSheet or Config1.BackBarRef) and Config1.BackBarRef:getValue() then
					Config1.BackBarVisibleConnection = Config1.BackBarRef:getValue():GetPropertyChangedSignal("Visible"):connect(function()
						-- upvalues: onScreenSizeChanged (upval)
						onScreenSizeChanged()
					end)
				end
				if FFlagInfo.EngineFeatureTeleportHistoryButtons and Config1.FrontBarRef:getValue() then
					Config1.FrontBarVisibleConnection = Config1.FrontBarRef:getValue():GetPropertyChangedSignal("Visible"):connect(function()
						-- upvalues: onScreenSizeChanged (upval)
						onScreenSizeChanged()
					end)
				end
			end
			onScreenSizeChanged()
			Config1.PreferredTransparencyChangedConnection = GuiService:GetPropertyChangedSignal("PreferredTransparency"):connect(function()
				-- upvalues: Config1 (upval), ThemeModule (upval), GuiService (upval), onPreferredTransparencyChanged (upval)
				onPreferredTransparencyChanged()
			end)
			onPreferredTransparencyChanged()
			Config1.SettingsShowSignal:fire(Config1.Visible)
			GuiService:SetMenuIsOpen(true, "SettingsHub")
			ExperienceMenuSessionManagerInstance:OpenExperienceMenu()
			Config1.Shield.Visible = Config1.Visible
			GuiService:CloseInspectMenu()
			
			if p9 or not Config1.Shield:IsDescendantOf(game) then
				Config1.Shield.Position = UDim2.new(0, 0, 0, 0)
				
				if not FFlagInfo.FFlagSettingsHubIndependentBackgroundVisibility and Config1.DarkenBackground then
					if Config1.DarkenBackgroundTween then
						Config1.DarkenBackgroundTween:Cancel()
						Config1.DarkenBackgroundTween = nil
					end
					Config1.DarkenBackground.BackgroundTransparency = ThemeModule.transparency("DarkenBackground")
				end
			else
				local ShieldOpenAnimationTweenTime = if ConstantsModule then ConstantsModule.ShieldOpenAnimationTweenTime else 0.5
				local IsSideSheetPairedWithPeoplePage1 = isSideSheetPairedWithPeoplePage()
				local SideSheetAnimationDuration = if IsSideSheetPairedWithPeoplePage1 and GetSideSheetVisibilityFunction() then GetSideSheetAnimationDurationFunction() else ShieldOpenAnimationTweenTime
				
				if GameSettings.ReducedMotion then
					if Config1.ReducedMotionOpenTween then
						Config1.ReducedMotionOpenTween:Cancel()
						Config1.ReducedMotionOpenTween = nil
					end
					if Config1.ReducedMotionCloseTween then
						Config1.ReducedMotionCloseTween:Cancel()
						Config1.ReducedMotionCloseTween = nil
					end
					Config1.Shield.Parent = Config1.CanvasGroup
					Config1.CanvasGroup.GroupTransparency = 1
					Config1.CanvasGroup.Visible = true
					Config1.Shield.Position = UDim2.new(0, 0, 0, 0)
					Config1.ReducedMotionOpenTween = TweenService:Create(Config1.CanvasGroup, TweenInfo.new(0.25), { GroupTransparency = 0 })
					Config1.ReducedMotionOpenTween:Play()
					Config1.ReducedMotionOpenTween.Completed:Connect(function(PlaybackState)
						-- upvalues: Config1 (upval)
						if PlaybackState == Enum.PlaybackState.Completed then
							Config1.Shield.Parent = Config1.ClippingShield
							Config1.ReducedMotionOpenTween = nil
						end
						Config1.CanvasGroup.Visible = false
					end)
					
					if FFlagInfo.FFlagEnableInGameMenuDurationLogger then
						PerfUtilsModule.menuOpenComplete()
					end
				else
					Config1.Shield:TweenPositionInternal(UDim2.new(0, 0, 0, 0), Enum.EasingDirection.InOut, Enum.EasingStyle.Quart, SideSheetAnimationDuration, true, function()
						-- upvalues: FFlagInfo (upval), PerfUtilsModule (upval)
						if FFlagInfo.FFlagEnableInGameMenuDurationLogger then
							PerfUtilsModule.menuOpenComplete()
						end
					end)
				end
				if not FFlagInfo.FFlagSettingsHubIndependentBackgroundVisibility and Config1.DarkenBackground then
					local _TweenInfo = TweenInfo.new(SideSheetAnimationDuration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
					
					if Config1.DarkenBackgroundTween then
						Config1.DarkenBackgroundTween:Cancel()
					end
					Config1.DarkenBackgroundTween = TweenService:Create(Config1.DarkenBackground, _TweenInfo, {
						BackgroundTransparency = ThemeModule.transparency("DarkenBackground")
					})
					Config1.DarkenBackgroundTween:Play()
				end
			end
			local function FunctionToBind2() end
			
			if FFlagInfo.isInExperienceUIVREnabled then
				FunctionToBind2 = function(p10, p11, p12)
					-- upvalues: Config1 (upval)
					return if Config1.SettingsUIDelegate:isInputEventNeededBySettings(p10, p11, p12) then Enum.ContextActionResult.Pass else nil
				end
			end
			ContextActionService:BindCoreAction("RbxSettingsHubStopCharacter", FunctionToBind2, false, Enum.PlayerActions.CharacterForward, Enum.PlayerActions.CharacterBackward, Enum.PlayerActions.CharacterLeft, Enum.PlayerActions.CharacterRight, Enum.PlayerActions.CharacterJump, Enum.KeyCode.LeftShift, Enum.KeyCode.RightShift, Enum.KeyCode.Tab, Enum.UserInputType.Gamepad1, Enum.UserInputType.Gamepad2, Enum.UserInputType.Gamepad3, Enum.UserInputType.Gamepad4)
			
			if not IsSideSheetEnabledModule then
				ContextActionService:BindCoreAction("RbxSettingsHubSwitchTab", FunctionToBind, false, Enum.KeyCode.ButtonR1, Enum.KeyCode.ButtonL1)
			end
			ContextActionService:BindCoreAction("RbxSettingsScrollHotkey", FunctionToBind1, false, Enum.KeyCode.PageUp, Enum.KeyCode.PageDown)
			local CurrentPage1 = nil
			CurrentPage1 = Config1.Pages.CurrentPage
			
			if (not UtilityModule:IsPortrait() and not UtilityModule:IsSmallTouchScreen() or ThemeModule.AlwaysShowBottomBar()) and (CurrentPage1 ~= nil and CurrentPage1.ShouldShowBottomBar == true) then
				setBottomBarBindings()
				setBottomBarSelection(Config1.Pages.CurrentPage)
			end
			if FFlagInfo.ChromeEnabled and FFlagInfo.FFlagEnableConsoleExpControls then
				require(RobloxGui.Modules.Chrome.Service):setShortcutBar(require(RobloxGui.Modules.Chrome.ChromeShared.Unibar.Constants).TILTMENU_SHORTCUTBAR_ID)
			end
			if not IsSideSheetEnabledModule then
				Config1.TabConnection = UserInputService.InputBegan:connect(v193)
			end
			setOverrideMouseIconBehavior()
			LastInputTypeChangedConnection = UserInputService.LastInputTypeChanged:connect(setOverrideMouseIconBehavior)
			
			if UserInputService.MouseEnabled and not VRService.VREnabled then
				MouseIconOverrideService.push(SettingsHubCursorOverride, Enum.OverrideMouseIconBehavior.ForceShow)
			end
			Config1:CloseReactPage()
			
			if CurrentPage then
				removeBottomBarBindings()
				Config1:SwitchToPage(CurrentPage, nil, 1, true)
			else
				Config1:SwitchToPage(Config1:GetFirstPageWithTabHeader(), nil, 1, true)
			end
			if not FFlagInfo.isInExperienceUIVREnabled or FFlagInfo.InExperienceUIVRIXP:isMovePanelToCenter() or not VRService.VREnabled then
				if PlayerListManagerModule:GetIsModal() then
					PlayerListManagerModule:SetVisibility(false)
				else
					PlayerListManagerModule:HideTemp("SettingsMenu", true)
				end
				if not FFlagInfo.isInExperienceUIVREnabled or not FFlagInfo.InExperienceUIVRIXP:isMovePanelToCenter() or not FFlagInfo.FFlagSpatialUIFixMenuPanelChatExclusive or not VRService.VREnabled then
					ChatSelectorModule:HideTemp("SettingsMenu", true)
				end
				if FFlagEnableNewBackpack then
					Features.setVisibility(Features.FeatureName.Backpack, false)
				else
					local BackpackScriptModule = require(RobloxGui.Modules.BackpackScript)
					
					if BackpackScriptModule.IsOpen then
						BackpackScriptModule:OpenClose()
					end
				end
			end
			if FFlagInfo.GetFFlagEnableAppChatInExperience() and InExperienceAppChatModalModule:getVisible() then
				Flag = true
				InExperienceAppChatModalModule.default:setVisible(false)
			end
			if not FFlagInfo.isInExperienceUIVREnabled then
				if FFlagEnableNewBackpack then
					Features.setVisibility(Features.FeatureName.Backpack, false)
				else
					local BackpackScriptModule = require(RobloxGui.Modules.BackpackScript)
					
					if BackpackScriptModule.IsOpen then
						BackpackScriptModule:OpenClose()
					end
				end
			end
			Config1.GameSettingsPage:OpenSettingsPage()
		else
			Config1.CurrentPageSignal:fire("")
			unmountMenuButtons()
			if Config1.PlayersPage then
				Config1.PlayersPage:UnmountMenuButtonsContainer()
			end
			if FFlagInfo.ChromeEnabled and FFlagInfo.FFlagEnableConsoleExpControls then
				require(RobloxGui.Modules.Chrome.Service):setShortcutBar(nil)
			end
			if FFlagInfo.GetFFlagEnableAppChatInExperience() and Flag then
				Flag = false
			end
			if FFlagInfo.isInExperienceUIVREnabled and FFlagInfo.InExperienceUIVRIXP:isMovePanelToCenter() then
				PlayerListManagerModule:HideTemp("SettingsMenu", false)
				
				if not FFlagInfo.FFlagSpatialUIFixMenuPanelChatExclusive or not VRService.VREnabled then
					ChatSelectorModule:HideTemp("SettingsMenu", false)
				end
			end
			if p9 then
				Config1.Shield.Position = ShieldInactivePosition
				Config1.Shield.Visible = Config1.Visible
				Config1.SettingsShowSignal:fire(Config1.Visible)
				GuiService:SetMenuIsOpen(false, "SettingsHub")
				ExperienceMenuSessionManagerInstance:CloseExperienceMenu()
				
				if FFlagInfo.FFlagEnableInGameMenuDurationLogger then
					PerfUtilsModule.menuCloseComplete()
				end
				if not FFlagInfo.FFlagSettingsHubIndependentBackgroundVisibility and Config1.DarkenBackground then
					if Config1.DarkenBackgroundTween then
						Config1.DarkenBackgroundTween:Cancel()
						Config1.DarkenBackgroundTween = nil
					end
					Config1.DarkenBackground.BackgroundTransparency = 1
				end
			else
				local ShieldCloseAnimationTweenTime = if ConstantsModule then ConstantsModule.ShieldCloseAnimationTweenTime else 0.4
				local IsPeoplePageOpen1 = if IsPeoplePageOpen == nil then if FFlagSideSheetOpenPeoplePage then GetDidSideSheetOpenWithPeoplePageFunction() and (GetSideSheetVisibilityFunction() and GetIsPeoplePageOpenFunction()) else FFlagSideSheetOpenPeoplePage and (GetSideSheetVisibilityFunction() and GetIsPeoplePageOpenFunction()) else IsPeoplePageOpen
				local SideSheetAnimationDuration = if IsPeoplePageOpen1 then GetSideSheetAnimationDurationFunction() else ShieldCloseAnimationTweenTime
				
				local function handleShieldClose()
					-- upvalues: FFlagInfo (upval), Config1 (upval), GuiService (upval), ExperienceMenuSessionManagerInstance (upval), PerfUtilsModule (upval)
					if not FFlagInfo.FFlagAddTraversalBackButton then
						Config1.SettingsShowSignal:fire(Config1.Visible)
					end
					if not Config1.Visible then
						GuiService:SetMenuIsOpen(false, "SettingsHub")
						ExperienceMenuSessionManagerInstance:CloseExperienceMenu()
					end
					if FFlagInfo.FFlagEnableInGameMenuDurationLogger then
						PerfUtilsModule.menuCloseComplete()
					end
				end
				
				if FFlagInfo.FFlagAddTraversalBackButton then
					Config1.SettingsShowSignal:fire(Config1.Visible)
				end
				if GameSettings.ReducedMotion then
					if Config1.ReducedMotionOpenTween then
						Config1.ReducedMotionOpenTween:Cancel()
						Config1.ReducedMotionOpenTween = nil
					end
					if Config1.ReducedMotionCloseTween then
						Config1.ReducedMotionCloseTween:Cancel()
						Config1.ReducedMotionCloseTween = nil
					end
					Config1.Shield.Parent = Config1.CanvasGroup
					Config1.CanvasGroup.Visible = true
					Config1.ReducedMotionCloseTween = TweenService:Create(Config1.CanvasGroup, TweenInfo.new(0.25), { GroupTransparency = 1 })
					Config1.ReducedMotionCloseTween:Play()
					Config1.ReducedMotionCloseTween.Completed:Connect(function(PlaybackState)
						-- upvalues: Config1 (upval), ShieldInactivePosition (upval)
						if PlaybackState == Enum.PlaybackState.Completed then
							Config1.Shield.Position = ShieldInactivePosition
							Config1.Shield.Visible = Config1.Visible
							Config1.Shield.Parent = Config1.ClippingShield
							Config1.ReducedMotionCloseTween = nil
						end
						Config1.CanvasGroup.Visible = false
					end)
					handleShieldClose()
				else
					if FFlagInfo.ChromeEnabled and FFlagInfo.FFlagEnableConsoleExpControls then
						require(RobloxGui.Modules.Chrome.Service):setShortcutBar(nil)
					end
					local Out = Enum.EasingDirection.In
					local Quart = Enum.EasingStyle.Quad
					
					if shouldCloseShieldWithSideSheet(IsPeoplePageOpen) then
						Out = Enum.EasingDirection.Out
						Quart = Enum.EasingStyle.Quart
					end
					Config1.Shield:TweenPositionInternal(ShieldInactivePosition, Out, Quart, SideSheetAnimationDuration, true, function()
						-- upvalues: Config1 (upval), handleShieldClose (copy)
						Config1.Shield.Visible = Config1.Visible
						handleShieldClose()
					end)
				end
				if not FFlagInfo.FFlagSettingsHubIndependentBackgroundVisibility and Config1.DarkenBackground then
					local _TweenInfo = TweenInfo.new(SideSheetAnimationDuration, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
					
					if Config1.DarkenBackgroundTween then
						Config1.DarkenBackgroundTween:Cancel()
					end
					Config1.DarkenBackgroundTween = TweenService:Create(Config1.DarkenBackground, _TweenInfo, { BackgroundTransparency = 1 })
					Config1.DarkenBackgroundTween:Play()
				end
			end
			if LastInputTypeChangedConnection then
				LastInputTypeChangedConnection:disconnect()
			end
			if FFlagInfo.isInExperienceUIVREnabled then
				if not FFlagInfo.InExperienceUIVRIXP:isMovePanelToCenter() and not VRService.VREnabled then
					PlayerListManagerModule:HideTemp("SettingsMenu", false)
					ChatSelectorModule:HideTemp("SettingsMenu", false)
				end
			else
				PlayerListManagerModule:HideTemp("SettingsMenu", false)
				ChatSelectorModule:HideTemp("SettingsMenu", false)
			end
			if not VRService.VREnabled then
				MouseIconOverrideService.pop(SettingsHubCursorOverride)
			end
			Config1:CloseReactPage()
			clearMenuStack()
			
			if not IsSideSheetEnabledModule then
				ContextActionService:UnbindCoreAction("RbxSettingsHubSwitchTab")
			end
			ContextActionService:UnbindCoreAction("RbxSettingsHubStopCharacter")
			ContextActionService:UnbindCoreAction("RbxSettingsScrollHotkey")
			
			if Config1.removeMenuKeyBindings then
				Config1.removeMenuKeyBindings()
			end
			local OpenStateChangedCount = Config1.OpenStateChangedCount
			delay(0.4, function()
				-- upvalues: Config1 (upval), OpenStateChangedCount (copy)
				if Config1.OpenStateChangedCount == OpenStateChangedCount and Config1.BottomButtonFrame then
					Config1.BottomButtonFrame.Visible = false
				end
			end)
			GuiService.SelectedCoreObject = nil
			Config1.GameSettingsPage:CloseSettingsPage()
		end
		local Data = {
			source = Source1,
			playsessionid = Config1.playSessionId,
			universeid = tostring(game.GameId)
		}
		
		if IsNotVisibleMatch then
			if Visible then
				RbxAnalyticsService:SetRBXEventStream(ConstantsModule.AnalyticsTargetName, ConstantsModule.AnalyticsMenuOpenName, ConstantsModule.AnalyticsMenuActionName, Data)
				
				if FFlagInfo.GetFFlagEnableLeaveGameUpsellEntrypoint() then
					task.spawn(checkLeaveGameUpsell)
				end
			else
				RbxAnalyticsService:SetRBXEventStream(ConstantsModule.AnalyticsTargetName, ConstantsModule.AnalyticsMenuCloseName, ConstantsModule.AnalyticsMenuActionName, Data)
			end
		end
	end
	
	function Config1:SetVisibility(Visible, p8, ExitModalPage, p9, Source)
		-- upvalues: Config1 (copy), Callback1 (ref)
		if Config1.Visible ~= Visible then
			Callback1(Visible, p8, ExitModalPage, p9, Source)
		end
	end
	
	function Config1:SetBackgroundVisibility(Visible, p8)
		-- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), Config1 (copy), Callback2 (ref)
		local IsFadingOutSideSheetDarkenBackground = FFlagKeepSideSheetOpenBesideMenu and (Visible and Config1._isFadingOutSideSheetDarkenBackground)
		
		if Config1.DarkenBackground.Visible ~= Visible or IsFadingOutSideSheetDarkenBackground then
			Callback2(Visible, p8)
		end
	end
	
	function Config1:GetVisibility()
		-- upvalues: Config1 (copy)
		return Config1.Visible
	end
	
	function Config1:ToggleVisibility(p8, Source)
		-- upvalues: Callback1 (ref), Config1 (copy)
		Callback1(not Config1.Visible, nil, nil, p8, Source)
	end
	
	function Config1:ReplaceWithWindowBesideSideSheet()
		-- upvalues: Config1 (copy), Callback1 (ref)
		Config1._keepSideSheetOpenForMenuReplacement = true
		Callback1(false, true)
	end
	
	function Config1:CloseForSideSheet()
		-- upvalues: Config1 (copy), Callback1 (ref)
		Config1._animateCloseWithSideSheet = true
		Callback1(false)
	end
	
	if FFlagKeepSideSheetOpenBesideMenu then
		Config1._sideSheetDimEffectDispose = SignalsModule.createEffect(function(p8)
			-- upvalues: GetSideSheetVisibilityFunction (upval), GetHasRoomForPeoplePageFunction (upval), Config1 (copy), fadeDarkenBackgroundWithSideSheet (copy), DoesMenuStayOpenAloneOnSideSheetReleaseFunction (upval), RobloxGui (upval), InExperienceAppChatModalModule (upval), GetWindowShownBesideSideSheetFunction (upval), IntegrationIds (upval), FFlagInfo (upval), getCurrentPageName (copy)
			if GetSideSheetVisibilityFunction(p8) and GetHasRoomForPeoplePageFunction(p8) then
				if not Config1._isDarkenBackgroundHeldForSideSheet then
					Config1._isDarkenBackgroundHeldForSideSheet = true
					Config1._isFadingOutSideSheetDarkenBackground = false
					
					if Config1.DarkenBackground and Config1.DarkenBackground:IsA("GuiButton") then
						Config1.DarkenBackground.Modal = true
					end
					fadeDarkenBackgroundWithSideSheet(true)
				end
			elseif Config1._isDarkenBackgroundHeldForSideSheet then
				Config1._isDarkenBackgroundHeldForSideSheet = false
				
				if Config1.DarkenBackground and Config1.DarkenBackground:IsA("GuiButton") then
					Config1.DarkenBackground.Modal = false
				end
				local DoesMenuStayOpenAloneOnSideSheetReleaseResult = DoesMenuStayOpenAloneOnSideSheetReleaseFunction(Config1.Visible, getCurrentPageName(), RobloxGui.AbsoluteSize.X)
				local IsNotWindowShownBesideSideSheetMatch: boolean = InExperienceAppChatModalModule:getVisible() and GetWindowShownBesideSideSheetFunction(false) ~= IntegrationIds.ConnectDropdown
				
				if not DoesMenuStayOpenAloneOnSideSheetReleaseResult and not IsNotWindowShownBesideSideSheetMatch then
					fadeDarkenBackgroundWithSideSheet(false)
				end
			end
			if FFlagInfo.FFlagSideSheetScrimCoversSafeZone and Config1._updateSystemScrimVisibility then
				Config1._updateSystemScrimVisibility()
			end
		end)
	end
	function Config1:AddToMenuStack(CurrentPage)
		-- upvalues: Config1 (copy)
		if Config1.MenuStack[#Config1.MenuStack] ~= CurrentPage then
			Config1.MenuStack[#Config1.MenuStack + 1] = CurrentPage
		end
	end
	
	function Config1:InviteToGame()
		-- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), GetWindowShownBesideSideSheetFunction (upval), IntegrationIds (upval), Config1 (copy), shouldInsetMenuForSideSheet (copy), SetWindowShownBesideSideSheetFunction (upval), PlatformFriendsService (upval), UserInputService (upval), PlatformService (upval), SetDidSideSheetOpenWithPeoplePageFunction (upval), FFlagInfo (upval), GameInviteModalManager (upval), GameInviteConstants (upval), RobloxGui (upval), ShouldDismissPairedSideSheetAfterInviteFunction (upval), FFlagSideSheetOpenPeoplePage (upval), GetDidSideSheetOpenWithPeoplePageFunction (upval), ToggleSideSheetFunction (upval), isSideSheetPairedWithPeoplePage (copy)
		local IsWindowShownBesideSideSheetMatch: boolean = FFlagKeepSideSheetOpenBesideMenu and GetWindowShownBesideSideSheetFunction(false) == IntegrationIds.InviteFriends
		local ShouldInsetMenuForSideSheet = FFlagKeepSideSheetOpenBesideMenu and (not IsWindowShownBesideSideSheetMatch and (Config1.Visible and shouldInsetMenuForSideSheet()))
		local Flag = false
		
		local function releaseUnpositionableInviteClaim()
			-- upvalues: IsWindowShownBesideSideSheetMatch (copy), SetWindowShownBesideSideSheetFunction (upval)
			if IsWindowShownBesideSideSheetMatch then
				SetWindowShownBesideSideSheetFunction(nil)
			end
		end
		
		if game:GetEngineFeature("PlatformFriendsService") and PlatformFriendsService and PlatformFriendsService:IsInviteFriendsEnabled() then
			if FFlagKeepSideSheetOpenBesideMenu and IsWindowShownBesideSideSheetMatch then
				SetWindowShownBesideSideSheetFunction(nil)
			end
			PlatformFriendsService:ShowInviteFriendsUI()
		elseif UserInputService:GetPlatform() == Enum.Platform.XBoxOne then
			if FFlagKeepSideSheetOpenBesideMenu and IsWindowShownBesideSideSheetMatch then
				SetWindowShownBesideSideSheetFunction(nil)
			end
			if PlatformService then
				PlatformService:PopupGameInviteUI()
			end
		else
			if ShouldInsetMenuForSideSheet then
				Flag = true
				SetDidSideSheetOpenWithPeoplePageFunction(false)
				SetWindowShownBesideSideSheetFunction(IntegrationIds.InviteFriends)
				Config1:ReplaceWithWindowBesideSideSheet()
				Config1:SetVisibility(false)
			elseif not IsWindowShownBesideSideSheetMatch and (not FFlagInfo.FFlagAddInviteFriendsIntegration or Config1.Visible) then
				Config1:ToggleVisibility()
			end
			GameInviteModalManager:openModal({ trigger = GameInviteConstants.Triggers.GameMenu })
			
			if FFlagInfo.FFlagEnableConsoleExpControls and FFlagInfo.ChromeEnabled then
				require(RobloxGui.Modules.Chrome.Service):setShortcutBar(nil)
			end
		end
		if FFlagKeepSideSheetOpenBesideMenu then
			if ShouldDismissPairedSideSheetAfterInviteFunction(isSideSheetPairedWithPeoplePage(), IsWindowShownBesideSideSheetMatch, Flag) then
				ToggleSideSheetFunction(false)
			end
		elseif isSideSheetPairedWithPeoplePage() then
			ToggleSideSheetFunction(false)
		end
	end
	
	function Config1:PopMenu(_, p8, Keyboard)
		-- upvalues: Config1 (copy), PoppedMenu (copy), FFlagInfo (upval), RobloxGui (upval)
		if Config1.MenuStack and #Config1.MenuStack > 0 then
			local MenuStackEntry = Config1.MenuStack[#Config1.MenuStack]
			
			if type(MenuStackEntry) ~= "table" then
				PoppedMenu:Fire(MenuStackEntry)
			end
			table.remove(Config1.MenuStack, #Config1.MenuStack)
			Config1:SwitchToPage(Config1.MenuStack[#Config1.MenuStack], true, 1, p8)
			
			if #Config1.MenuStack == 0 then
				if FFlagInfo.FFlagAddUILessMode then
					Config1:SetVisibility(false, nil, nil, nil, Keyboard)
				else
					Config1:SetVisibility(false)
				end
				Config1.Pages.CurrentPage:Hide(0, 0, nil, nil, Config1.PageViewInnerFrame)
			elseif FFlagInfo.ChromeEnabled and FFlagInfo.FFlagEnableConsoleExpControls then
				require(RobloxGui.Modules.Chrome.Service):setShortcutBar(require(RobloxGui.Modules.Chrome.ChromeShared.Unibar.Constants).TILTMENU_SHORTCUTBAR_ID)
			end
		else
			Config1.MenuStack = {}
			PoppedMenu:Fire()
			
			if FFlagInfo.FFlagAddUILessMode then
				Config1:ToggleVisibility(nil, Keyboard)
				
				return
			end
			Config1:ToggleVisibility(Keyboard)
		end
	end
	
	function Config1:ShowShield()
		-- upvalues: FFlagInfo (upval), VRService (upval), UserInputService (upval), SettingsShieldTransparency (upval), Config1 (copy)
		local VREnabled = if FFlagInfo.FFlagVRFlatPresentationCoreScripts then VRService.VREnabled else UserInputService.VREnabled
		Config1.Shield.BackgroundTransparency = if VREnabled then 1 else SettingsShieldTransparency
	end
	
	function Config1:HideShield()
		-- upvalues: Config1 (copy)
		Config1.Shield.BackgroundTransparency = 1
	end
	
	function Config1:ShowReactPage()
		-- upvalues: Config1 (copy)
		if Config1.reactPage then
			Config1.reactPageAnalytics:openPage(Config1.reactPage.name)
		end
		Config1.ReactPage.Visible = true
		Config1.Page.Visible = false
	end
	
	function Config1:HideReactPage()
		-- upvalues: Config1 (copy)
		if Config1.reactPage then
			Config1.reactPageAnalytics:closePage(Config1.reactPage.name)
		end
		local Visible = Config1.ReactPage.Visible
		Config1.ReactPage.Visible = false
		Config1.Page.Visible = true
		
		if Config1.Pages.CurrentPage and Visible and Config1.Visible then
			Config1.Pages.CurrentPage:SelectARow(true)
		end
	end
	
	function Config1:MountReactPage()
		-- upvalues: ReactPageSignalModule (upval), Config1 (copy), ReactRobloxModule (upval)
		ReactPageSignalModule(false).setCurrentReactPage(nil)
		
		if Config1.reactPageRoot then
			Config1:UnmountReactPage()
		end
		Config1.reactPageRoot = ReactRobloxModule.createRoot(Config1.ReactPage)
	end
	
	function Config1:UnmountReactPage()
		-- upvalues: Config1 (copy)
		if Config1.reactPageRoot then
			Config1.reactPageRoot:unmount()
			Config1.reactPageRoot = nil
		end
	end
	
	function Config1:CloseReactPage()
		-- upvalues: Config1 (copy)
		Config1:HideReactPage()
		Config1:UnmountReactPage()
	end
	
	function Config1:SwitchToReactPage(ReactPage, p8, p9)
		-- upvalues: Config1 (copy)
		if p9 then
			Config1:UnmountReactPage()
		elseif ReactPage then
			Config1.reactPage = ReactPage
			
			if not Config1.reactPageRoot then
				Config1:MountReactPage()
			end
			Config1.reactPageRoot:render(ReactPage:createPage(p8))
		end
		Config1:ShowReactPage()
	end
	
	Config1.GameSettingsPageReorderIXPFetched = false
	local SettingsShowSignalConnection = nil
	local v3 = nil
	
	local function enableVR()
		-- upvalues: CorePackages (upval), Config1 (copy), SettingsShowSignalConnection (ref)
		local VRHub = require(CorePackages.Workspace.Packages.VrCommon).VRHub
		local Panel3D = require(CorePackages.Workspace.Packages.VrCommon).Panel3D
		local SettingsMenu = Panel3D.Get("SettingsMenu")
		SettingsMenu:ResizeStuds(4, 4, 250)
		SettingsMenu:SetType(Panel3D.Type.Standard)
		SettingsMenu:SetVisible(false)
		SettingsMenu:SetCanFade(false)
		Config1.ClippingShield.Parent = SettingsMenu:GetGUI()
		Config1.Shield.Parent.ClipsDescendants = false
		Config1.VRShield.Visible = true
		Config1:HideShield()
		SettingsShowSignalConnection = Config1.SettingsShowSignal:connect(function(p8)
			-- upvalues: SettingsMenu (copy), VRHub (copy)
			if p8 then
				SettingsMenu:SetVisible(true)
				VRHub:FireModuleOpened("SettingsMenu")
			else
				SettingsMenu:SetVisible(false)
				VRHub:FireModuleClosed("SettingsMenu")
			end
		end)
		VRHub.ModuleOpened.Event:connect(function(p8)
			-- upvalues: Config1 (upval)
			if p8 ~= "SettingsMenu" then
				Config1:SetVisibility(false)
			end
		end)
	end
	
	local function disableVR()
		-- upvalues: Config1 (copy), RobloxGui (upval), SettingsShowSignalConnection (ref), v3 (ref), CorePackages (upval)
		Config1.ClippingShield.Parent = RobloxGui
		Config1.Shield.Parent.ClipsDescendants = true
		Config1.VRShield.Visible = false
		Config1:ShowShield()
		
		if SettingsShowSignalConnection then
			SettingsShowSignalConnection:disconnect()
			SettingsShowSignalConnection = nil
		end
		if v3 then
			v3:disconnect()
			v3 = nil
		end
		require(CorePackages.Workspace.Packages.VrCommon).Panel3D.Get("SettingsMenu"):SetVisible(false)
	end
	
	local function refreshForSpatialUI() --[[ Line: 4016 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: onScreenSizeChanged (copy), Config1 (copy), ThemeModule (upval), GuiService (upval), onPreferredTransparencyChanged (copy)
		onScreenSizeChanged()
		onPreferredTransparencyChanged()
	end
	
	local function OnVREnabled(p8)
		-- upvalues: FFlagInfo (upval), VRService (upval), UserInputService (upval), Config1 (copy), onScreenSizeChanged (copy), ThemeModule (upval), GuiService (upval), enableVR (copy), disableVR (copy), onPreferredTransparencyChanged (copy), refreshForSpatialUI (copy)
		if p8 == "VREnabled" then
			if if FFlagInfo.FFlagVRFlatPresentationCoreScripts then VRService.VREnabled else UserInputService.VREnabled then
				if FFlagInfo.isInExperienceUIVREnabled then
					Config1.SettingsUIDelegate:enableVR()
					refreshForSpatialUI()
				else
					enableVR()
				end
			elseif FFlagInfo.isInExperienceUIVREnabled then
				Config1.SettingsUIDelegate:disableVR()
				refreshForSpatialUI()
			else
				disableVR()
			end
		end
	end
	
	if FFlagInfo.FFlagVRFlatPresentationCoreScripts then
		VRService:GetPropertyChangedSignal("VREnabled"):Connect(function()
			-- upvalues: OnVREnabled (copy)
			OnVREnabled("VREnabled")
		end)
	else
		UserInputService.Changed:connect(OnVREnabled)
	end
	OnVREnabled("VREnabled")
	Config1.ResetCharacterPage:SetHub(Config1)
	
	if InExperienceCapabilities.canNavigateHome then
		Config1.LeaveGamePage:SetHub(Config1)
	end
	if FFlagInfo.GetFFlagEnableLeaveGameUpsellEntrypoint() then
		Config1.LeaveGameUpsellPage:SetHub(Config1)
	end
	Config1.GameSettingsPage = require(RobloxGui.Modules.Settings.Pages.GameSettingsWrapper)
	Config1.GameSettingsPage:SetHub(Config1)
	Config1.ReportAbusePage = require(RobloxGui.Modules.Settings.Pages.ReportAbuseMenuContainerPage)
	Config1.ReportAbusePage:SetHub(Config1)
	Config1.ReportSentPage = require(RobloxGui.Modules.Settings.Pages.ReportSentPage)
	Config1.ReportSentPage:SetHub(Config1)
	Config1.ReportSentPageV2 = require(RobloxGui.Modules.Settings.Pages.ReportSentPageV2)
	Config1.ReportSentPageV2:SetHub(Config1)
	Config1.HelpPage = require(RobloxGui.Modules.Settings.Pages.HelpWrapper)
	Config1.HelpPage:SetHub(Config1)
	
	if FFlagInfo.FFlagHelpPageIXPExposure then
		Config1.HelpPageIXPFetched = false
	end
	if InExperienceCapabilities.canListPeopleInSameServer then
		Config1.PlayersPage = require(RobloxGui.Modules.Settings.Pages.PeopleWrapper)
		Config1.PlayersPage:SetHub(Config1)
	end
	if FFlagInfo.FFlagAddIEMProfilePage then
		Config1.PlayerProfilePage = require(RobloxGui.Modules.Settings.Pages.PlayerProfile)
	end
	if not FFlagInfo.isExitModalRemoved and IsSubjectToDesktopPoliciesFunction() then
		Config1.ExitModalPage = require(RobloxGui.Modules.Settings.Pages.ExitModal)
		Config1.ExitModalPage:SetHub(Config1)
	end
	if not FFlagInfo.FFlagRemoveLeaveGameToHomePage and (IsSubjectToDesktopPoliciesFunction() and InExperienceCapabilities.canNavigateHome) then
		Config1.LeaveGameToHomePage = require(RobloxGui.Modules.Settings.Pages.LeaveGameToHome)
		Config1.LeaveGameToHomePage:SetHub(Config1)
	end
	local ReadResult = CapturesPolicy.PolicyImplementation.read()
	local EligibleForCapturesFeatureResult = if ReadResult then CapturesPolicy.Mapper(ReadResult).eligibleForCapturesFeature() else false
	local FFlagFixSpatialUICaptures = FFlagInfo.isInExperienceUIVREnabled and FFlagInfo.FFlagFixSpatialUICaptures
	local CloudClientService = if FFlagInfo.FFlagUseUIOverlayForCloudPlay then GetCloudClientServiceFunction() else nil
	
	if CloudClientService and CloudClientService.IsCloudClient and (not FFlagFixSpatialUICaptures or not IsSpatialFunction()) then
		local CapturesPageWrapperModule = require(RobloxGui.Modules.Settings.Pages.CapturesPageWrapper)
		CapturesPageWrapperModule:ShowUnavailable(Config1, Config1.PageViewClipper)
		Config1.CapturesPage = CapturesPageWrapperModule
	elseif EligibleForCapturesFeatureResult and (not FFlagFixSpatialUICaptures or not IsSpatialFunction()) then
		local CapturesPageWrapperModule = require(RobloxGui.Modules.Settings.Pages.CapturesPageWrapper)
		Config1.CapturesApp = CapturesAppModule
		Config1.CapturesApp.mountMenuPage(CapturesPageWrapperModule.Page, function()
			-- upvalues: Config1 (copy)
			Config1:SetVisibility(false, true)
		end, FFlagInfo.ChromeEnabled)
		Config1.CapturesPage = CapturesPageWrapperModule
		Config1.CapturesPage:ConnectHubToApp(Config1, Config1.PageViewClipper, Config1.CapturesApp)
	end
	if FFlagInfo.FFlagIntegrateTraversalHistoryInSideSheet then
		Config1.TraversalHistoryPage = require(RobloxGui.Modules.Settings.Pages.TraversalHistoryWrapper)()
		Config1.TraversalHistoryPage:SetHub(Config1)
	end
	if Config1.PlayersPage then
		Config1:AddPage(Config1.PlayersPage)
	end
	Config1:AddPage(Config1.ResetCharacterPage)
	
	if Config1.LeaveGamePage then
		Config1:AddPage(Config1.LeaveGamePage)
	end
	if FFlagInfo.GetFFlagEnableLeaveGameUpsellEntrypoint() and Config1.LeaveGameUpsellPage then
		Config1:AddPage(Config1.LeaveGameUpsellPage)
	end
	Config1:AddPage(Config1.GameSettingsPage)
	
	if Config1.CapturesPage then
		Config1:AddPage(Config1.CapturesPage)
	end
	if Config1.ReportAbusePage then
		Config1:AddPage(Config1.ReportAbusePage)
	end
	if Config1.ReportSentPage then
		Config1:AddPage(Config1.ReportSentPage)
	end
	if Config1.ReportSentPageV2 then
		Config1:AddPage(Config1.ReportSentPageV2)
	end
	Config1:AddPage(Config1.HelpPage)
	
	if not FFlagInfo.isExitModalRemoved and Config1.ExitModalPage then
		Config1:AddPage(Config1.ExitModalPage)
	end
	if not FFlagInfo.FFlagRemoveLeaveGameToHomePage and Config1.LeaveGameToHomePage then
		Config1:AddPage(Config1.LeaveGameToHomePage)
	end
	if Config1.TraversalHistoryPage then
		Config1:AddPage(Config1.TraversalHistoryPage)
	end
	Config1:InitInPage(Config1:GetFirstPageWithTabHeader())
	
	if not FFlagInfo.isNewInGameMenuEnabled() and (not FFlagInfo.FFlagAddUILessMode or FFlagInfo.FIntAddUILessModeVariant == 0) then
		ContextActionService:BindCoreAction("RBXEscapeMainMenu", function(_, UserInputState, _)
			-- upvalues: FFlagInfo (upval), IsPioneerLaunchFunction (upval), GetSwitchServerStoreFunction (upval), IsSideSheetEnabledModule (upval), GetSideSheetVisibilityFunction (upval), FFlagSideSheetOpenPeoplePage (upval), GetDidSideSheetOpenWithPeoplePageFunction (upval), GetIsPeoplePageOpenFunction (upval), FFlagKeepSideSheetOpenBesideMenu (upval), shouldInsetMenuForSideSheet (copy), Config1 (copy), ToggleSideSheetFunction (upval), ConstantsModule (upval), isSideSheetPairedWithPeoplePage (copy)
			if UserInputState ~= Enum.UserInputState.Begin then return end
			if (FFlagInfo.FFlagShowSwitchServerButton or IsPioneerLaunchFunction()) and GetSwitchServerStoreFunction(false).isConfirmationOpen(false) then return end
			if IsSideSheetEnabledModule then
				if GetSideSheetVisibilityFunction() then
					if isSideSheetPairedWithPeoplePage() and GetIsPeoplePageOpenFunction() or FFlagKeepSideSheetOpenBesideMenu and shouldInsetMenuForSideSheet() then
						Config1:SetVisibility(false)
					else
						ToggleSideSheetFunction(false)
					end
				elseif not Config1.MenuStack or #Config1.MenuStack <= 0 then
					ToggleSideSheetFunction(true)
				else
					if FFlagInfo.FFlagAddUILessMode then
						Config1:PopMenu(false, true, ConstantsModule.AnalyticsMenuOpenTypes.Keyboard)
					else
						Config1:PopMenu(false, true)
					end
				end
			elseif FFlagInfo.FFlagAddUILessMode then
				Config1:PopMenu(false, true, ConstantsModule.AnalyticsMenuOpenTypes.Keyboard)
			else
				Config1:PopMenu(false, true)
			end
		end, false, Enum.KeyCode.Escape)
	end
	local IsViewer = require(CorePackages.Workspace.Packages.BuildExperiencePlaytestLaunch.teamCreateUtils).isViewer()
	GuiService.ShowLeaveConfirmation:connect(function()
		-- upvalues: IsViewer (copy), IsSideSheetEnabledModule (upval), GetSideSheetVisibilityFunction (upval), FFlagSideSheetOpenPeoplePage (upval), GetDidSideSheetOpenWithPeoplePageFunction (upval), GetIsPeoplePageOpenFunction (upval), FFlagKeepSideSheetOpenBesideMenu (upval), shouldInsetMenuForSideSheet (copy), Config1 (copy), ToggleSideSheetFunction (upval), ConstantsModule (upval), isSideSheetPairedWithPeoplePage (copy)
		if IsViewer then return end
		if IsSideSheetEnabledModule then
			if GetSideSheetVisibilityFunction() then
				if isSideSheetPairedWithPeoplePage() and GetIsPeoplePageOpenFunction() or FFlagKeepSideSheetOpenBesideMenu and shouldInsetMenuForSideSheet() then
					Config1:SetVisibility(false)
				else
					ToggleSideSheetFunction(false)
				end
			elseif #Config1.MenuStack > 0 then
				Config1:PopMenu(false, true)
			else
				ToggleSideSheetFunction(true)
			end
		elseif #Config1.MenuStack == 0 then
			Config1:SetVisibility(true, nil, nil, nil, ConstantsModule.AnalyticsMenuOpenTypes.GamepadLeaveGame)
			Config1:SwitchToPage(Config1:GetFirstPageWithTabHeader(), nil, 1)
		else
			Config1:PopMenu(false, true)
		end
	end)
	ContextActionService:BindCoreAction("Open Dev Console", toggleDevConsole, false, Enum.KeyCode.F9)
	ContextActionService:BindCoreAction("Show Quick Profiler", toggleQuickProfilerFromHotkey, false, Enum.KeyCode.F7)
	UserInputService.InputBegan:connect(function(Input)
		-- upvalues: Config1 (copy), GuiService (upval)
		if (Input.KeyCode == Enum.KeyCode.Left or Input.KeyCode == Enum.KeyCode.Right or Input.KeyCode == Enum.KeyCode.Up or Input.KeyCode == Enum.KeyCode.Down) and Config1.Visible and Config1.Active and Config1.Pages.CurrentPage and GuiService.SelectedCoreObject == nil then
			Config1.Pages.CurrentPage:SelectARow()
		end
	end)
	local Flag3 = false
	
	local function logExitModalIXPExposureOnce()
		-- upvalues: Flag3 (ref), IXPServiceWrapper (upval), FFlagInfo (upval)
		if not Flag3 then
			Flag3 = true
			IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FFlagInfo.GetFStringExitModalIXPLayer())
		end
	end
	
	if FFlagInfo.isExitModalRemoved and IsSubjectToDesktopPoliciesFunction() then
		game:GetService("GuiService").NativeClose:Connect(function()
			-- upvalues: FFlagInfo (upval), Flag3 (ref), IXPServiceWrapper (upval), LeaveGameModule (upval)
			if FFlagInfo.FFlagEnableExitModalExposure and not Flag3 then
				Flag3 = true
				IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FFlagInfo.GetFStringExitModalIXPLayer())
			end
			LeaveGameModule(false, { shouldNativeExit = true })
		end)
		
		if Config1.FullScreenTitleBar then
			Config1.FullScreenTitleBar = SettingsFullScreenTitleBarModule.update(Config1.FullScreenTitleBar, {
				onClose = function()
					-- upvalues: FFlagInfo (upval), Flag3 (ref), IXPServiceWrapper (upval), LeaveGameModule (upval)
					if FFlagInfo.FFlagEnableExitModalExposure and not Flag3 then
						Flag3 = true
						IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FFlagInfo.GetFStringExitModalIXPLayer())
					end
					LeaveGameModule(false, { shouldNativeExit = true })
				end
			})
		end
	elseif Config1.ExitModalPage then
		local function showExitModal()
			-- upvalues: FFlagInfo (upval), Flag3 (ref), IXPServiceWrapper (upval), Config1 (copy), removeBottomBarBindings (copy)
			if FFlagInfo.FFlagEnableExitModalExposure and not Flag3 then
				Flag3 = true
				IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FFlagInfo.GetFStringExitModalIXPLayer())
			end
			Config1.HubBar.Visible = false
			removeBottomBarBindings()
			
			if Config1:GetVisibility() then
				Config1:AddToMenuStack(Config1.Pages.CurrentPage)
				Config1:SwitchToPage(Config1.ExitModalPage, nil, 1, true)
			else
				Config1:SetVisibility(true, nil, Config1.ExitModalPage, false)
			end
		end
		
		local function handleNativeExit()
			-- upvalues: Config1 (copy), FFlagInfo (upval), PerfUtilsModule (upval), showExitModal (copy), unmountMenuButtons (copy)
			if not Config1:GetVisibility() or Config1.Pages.CurrentPage ~= Config1.ExitModalPage then
				showExitModal()
				
				return
			end
			if FFlagInfo.FFlagEnableInGameMenuDurationLogger then
				PerfUtilsModule.leavingGame()
			end
			unmountMenuButtons()
			if Config1.PlayersPage then
				Config1.PlayersPage:UnmountMenuButtonsContainer()
			end
			Config1.ExitModalPage.LeaveAppFunc(true)
		end
		
		game:GetService("GuiService").NativeClose:Connect(handleNativeExit)
		
		if Config1.FullScreenTitleBar then
			Config1.FullScreenTitleBar = SettingsFullScreenTitleBarModule.update(Config1.FullScreenTitleBar, { onClose = handleNativeExit })
		end
	end
	if FFlagInfo.GetFFlagEnableAppChatInExperience() then
		local EventConnection = nil
		Config1.SettingsShowSignal:connect(function(p8)
			-- upvalues: EventConnection (ref), InExperienceAppChatModalModule (upval), FFlagInfo (upval), IsAppChatShownBesideSideSheetModule (upval), Config1 (copy)
			if p8 then
				EventConnection = InExperienceAppChatModalModule.default.visibilitySignal.Event:Connect(function(p9)
					-- upvalues: FFlagInfo (upval), IsAppChatShownBesideSideSheetModule (upval), Config1 (upval)
					if FFlagInfo.FFlagAppChatLeaveMenuHandoffToSideSheet and IsAppChatShownBesideSideSheetModule() then return end
					if p9 and Config1.Visible then
						Config1:SetVisibility(false, true)
					end
				end)
				
				return
			end
			if EventConnection then
				EventConnection:Disconnect()
				EventConnection = nil
			end
		end)
	end
	Config1.InExperienceMenuReact = CreateFunction("Folder")({
		Name = "InExperienceMenuReact",
		Parent = Config1.ClippingShield
	})
	ReactRobloxModule.createRoot(Config1.InExperienceMenuReact):render(ReactModule.createElement(InExperienceMenuReactModule, nil, {
		InExperienceMenuReactPage = ReactModule.createElement(InExperienceMenuReactPageModule, {
			onMount = function()
				-- upvalues: Config1 (copy)
				Config1:SwitchToReactPage(nil, nil, true)
			end,
			onUnmount = function()
				-- upvalues: Config1 (copy), ReactPageSignalModule (upval)
				Config1:CloseReactPage()
				ReactPageSignalModule(false).setCurrentReactPage(nil)
			end,
			mountTo = Config1.ReactPage
		})
	}))
	
	return Config1
end

local Config1 = {
	ModuleName = "SettingsMenu",
	KeepVRTopbarOpen = true,
	VRIsExclusive = true,
	VRClosesNonExclusive = true,
	SetVisibility = nil
}
VRHub:RegisterModule(Config1)
VRHub.ModuleOpened.Event:connect(function(ModuleName)
	-- upvalues: Config1 (copy), VRHub (copy)
	if ModuleName ~= Config1.ModuleName and VRHub:GetModule(ModuleName).VRIsExclusive then
		Config1:SetVisibility(false)
	end
end)
local SettingsHub = CreateSettingsHub()

if FFlagSideSheetOpenPeoplePage or FFlagKeepSideSheetOpenBesideMenu then
	SetupPeoplePageOpenTrackingFunction(SettingsHub)
end
if FFlagSideSheetOpenPeoplePage then
	SetupInGameMenuPeoplePageActionsFunction(SettingsHub)
end
if FFlagKeepSideSheetOpenBesideMenu then
	SetupMenuBesideSideSheetFunction(SettingsHub)
end
function Config1:GetExperienceControlStore()
	-- upvalues: SettingsHub (copy)
	return SettingsHub:GetExperienceControlStore()
end

function Config1:SetVisibility(p8, p9, p10, p11, p12)
	-- upvalues: SettingsHub (copy)
	SettingsHub:SetVisibility(p8, p9, p10, p11, p12)
end

function Config1:SetBackgroundVisibility(p8, p9)
	-- upvalues: SettingsHub (copy)
	SettingsHub:SetBackgroundVisibility(p8, p9)
end

function Config1:ToggleVisibility(p8, p9)
	-- upvalues: SettingsHub (copy)
	SettingsHub:ToggleVisibility(p8, p9)
end

function Config1:SwitchToPage(p8, p9, p10, p11)
	-- upvalues: FFlagKeepSideSheetOpenBesideMenu (copy), SettingsHub (copy)
	if FFlagKeepSideSheetOpenBesideMenu then
		SettingsHub:SwitchToPage(p8, p9, if p10 == nil then 1 else p10, p11)
	else
		SettingsHub:SwitchToPage(p8, p9, 1)
	end
end

if FFlagInfo.FFlagAddUILessMode and FFlagInfo.FIntAddUILessModeVariant ~= 0 then
	function Config1:PopMenu(p8, p9, p10)
		-- upvalues: SettingsHub (copy)
		return SettingsHub:PopMenu(p8, p9, p10)
	end
end
function Config1:GetVisibility()
	-- upvalues: SettingsHub (copy)
	return SettingsHub.Visible
end

function Config1:ShowShield()
	-- upvalues: SettingsHub (copy)
	SettingsHub:ShowShield()
end

function Config1:HideShield()
	-- upvalues: SettingsHub (copy)
	SettingsHub:HideShield()
end

function Config1:GetRespawnBehaviour()
	-- upvalues: SettingsHub (copy)
	return SettingsHub:GetRespawnBehaviour()
end

function Config1:CloseReactPage()
	-- upvalues: SettingsHub (copy)
	SettingsHub:CloseReactPage()
end

function Config1:SwitchToReactPage(p8, p9, p10)
	-- upvalues: SettingsHub (copy)
	SettingsHub:SwitchToReactPage(p8, p9, p10)
end

if FFlagInfo.FFlagAddInviteFriendsIntegration then
	function Config1:InviteToGame()
		-- upvalues: SettingsHub (copy)
		SettingsHub:InviteToGame()
	end
end
Config1.RespawnBehaviourChangedEvent = SettingsHub.RespawnBehaviourChangedEvent
Config1.SettingsShowSignal = SettingsHub.SettingsShowSignal
Config1.CurrentPageSignal = SettingsHub.CurrentPageSignal
Config1.SettingsShowEvent = Instance.new("BindableEvent")
SettingsHub.SettingsShowSignal:connect(function(p8)
	-- upvalues: Config1 (copy)
	Config1.SettingsShowEvent:Fire(p8)
end)
Config1.Instance = SettingsHub

return Config1