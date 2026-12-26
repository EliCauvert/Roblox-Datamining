-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 145.6ms ]]

local CoreGui = game:GetService("CoreGui")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local GuiService = game:GetService("GuiService")
local CorePackages = game:GetService("CorePackages")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local ContextActionService = game:GetService("ContextActionService")
local Players = game:GetService("Players")
local VRService = game:GetService("VRService")
local SoundService = game:GetService("SoundService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local UserSettingsResult = UserSettings()
local GameSettings = UserSettingsResult.GameSettings
local VideoCaptureService = game:GetService("VideoCaptureService")
local UserGameSettings = UserSettingsResult:GetService("UserGameSettings")
local Url = require(CorePackages.Workspace.Packages.CoreScriptsCommon).Url
local TextChatService = game:GetService("TextChatService")
local SafetyService = game:GetService("SafetyService")
local ExperienceStateCaptureService = if game:GetEngineFeature("CaptureModeEnabled") then game:GetService("ExperienceStateCaptureService") else nil
local IsInExperienceUIVREnabled = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
local NewResult = nil
NewResult = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization.new(game:GetService("LocalizationService").RobloxLocaleId)
local GetCamMicPermissionsModule = require(RobloxGui.Modules.Settings.getCamMicPermissions)
local IsCamEnabledForUserAndPlaceModule = require(RobloxGui.Modules.Settings.isCamEnabledForUserAndPlace)
local RenderSettingsHeaderModule = require(RobloxGui.Modules.Settings.Components.renderSettingsHeader)
local RenderSettingsDividerModule = require(RobloxGui.Modules.Settings.Components.renderSettingsDivider)
local RenderMoreSettingsBannerModule = if require(RobloxGui.Modules.Settings.Flags.FFlagEnablePioneerIGMSettingsBanner) and require(CorePackages.Workspace.Packages.PioneerUtils).isPioneerLaunch() then require(RobloxGui.Modules.Settings.Components.renderMoreSettingsBanner) else nil
local AccountSectionInitializerModule = if require(RobloxGui.Modules.Settings.Flags.isPioneerIGMAccountSectionEnabled)() then require(RobloxGui.Modules.Settings.Pages.GameSettingsRowInitializers.AccountSectionInitializer) else nil
local Default = require(CorePackages.Workspace.Packages.PermissionsProtocol).PermissionsProtocol.default
local IsVoiceFocusedFunction = require(CorePackages.Workspace.Packages.CrossExperience).Utils.isVoiceFocused
local ObserveIsVoiceFocusedFunction = require(CorePackages.Workspace.Packages.CrossExperience).Utils.observeIsVoiceFocused
local CameraDevicePermissionGrantedSignalModule = require(CoreGui.RobloxGui.Modules.Settings.cameraDevicePermissionGrantedSignal)
local SharedFlagsModule = require(CorePackages.Workspace.Packages.SharedFlags)
local GetFFlagEnablePartyVoiceVolumeOnlyWhenInEligiblePartyFunction = SharedFlagsModule.GetFFlagEnablePartyVoiceVolumeOnlyWhenInEligibleParty
local GetFFlagEnableCrossExpVoiceFunction = SharedFlagsModule.GetFFlagEnableCrossExpVoice
local GetFFlagSelfViewCameraSettingsFunction = SharedFlagsModule.GetFFlagSelfViewCameraSettings
local GetFFlagAlwaysShowVRToggleModule = require(RobloxGui.Modules.Flags.GetFFlagAlwaysShowVRToggle)
local GetFIntDebounceDisconnectButtonDelayModule = require(RobloxGui.Modules.Flags.GetFIntDebounceDisconnectButtonDelay)
local GetFIntDebounceAIRephraseSettingDelayModule = require(RobloxGui.Modules.Flags.GetFIntDebounceAIRephraseSettingDelay)
local GetFIntDebounceChatSummariesSettingDelayModule = require(RobloxGui.Modules.Flags.GetFIntDebounceChatSummariesSettingDelay)
local TouchEnabled = UserInputService.TouchEnabled
local GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoiceFunction = SharedFlagsModule.GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice
local FFlagIEMTabFocusNav = SharedFlagsModule.FFlagIEMTabFocusNav
local ShowAntiHarassmentSettings = game:DefineFastFlag("ShowAntiHarassmentSettings", false)
local GetFFlagEnablePlayerNamesEnabledSettingModule = require(RobloxGui.Modules.Settings.Flags.GetFFlagEnablePlayerNamesEnabledSetting)
local FFlagUpdatePeopleNamesSettingCopyModule = require(RobloxGui.Modules.Settings.Flags.FFlagUpdatePeopleNamesSettingCopy)
local FFlagBadgeVisibilitySettingEnabled = SharedFlagsModule.FFlagBadgeVisibilitySettingEnabled
local HideVoiceChatSelectorForFaeAegis2 = game:DefineFastFlag("HideVoiceChatSelectorForFae_AEGIS2", false)
local CenterShiftLockOverride = game:DefineFastFlag("CenterShiftLockOverride", true)
local VoiceChatSelectorReconnectFocus2Aegis2 = game:DefineFastFlag("VoiceChatSelectorReconnectFocus2_AEGIS2", false)
local MicroProfilerReadOnlyInformationLabel = game:DefineFastFlag("MicroProfilerReadOnlyInformationLabel", false)
local FFlagEnableModerateChatRemoteEvent = SharedFlagsModule.FFlagEnableModerateChatRemoteEvent
local VoiceSelectorAvailableAfterFae = game:DefineFastFlag("VoiceSelectorAvailableAfterFae", false)
local InGameGraphicsFollowsSavedQuality = game:DefineFastFlag("InGameGraphicsFollowsSavedQuality", false)
local DifferentiateVoiceSelectorSystemAndUser = game:DefineFastFlag("DifferentiateVoiceSelectorSystemAndUser", false)
local DeferProgrammaticChange = game:DefineFastFlag("DeferProgrammaticChange", false)
local FFlagRenameVolumeToMainVolumeModule = require(RobloxGui.Modules.Flags.FFlagRenameVolumeToMainVolume)
local FFlagAIRephraseSettingEnabled = require(CorePackages.Workspace.Packages.SharedFlags).FFlagAIRephraseSettingEnabled
local FFlagChatSummariesSettingEnabled = SharedFlagsModule.FFlagChatSummariesSettingEnabled
local FFlagExpChatDictation = SharedFlagsModule.FFlagExpChatDictationVoiceTypingModeSetting and (SharedFlagsModule.FFlagExpChatDictation or SharedFlagsModule.FFlagExpChatContinuousDictation)
local FFlagVoiceRewarmTelemetry = SharedFlagsModule.FFlagVoiceRewarmTelemetry
local DebounceVoiceSelectorIndexChange = game:DefineFastFlag("DebounceVoiceSelectorIndexChange", false)
local VoiceSelectorIgnoreFailedStateDisconnect = game:DefineFastFlag("VoiceSelectorIgnoreFailedStateDisconnect", false)
local FFlagAddFromUserToIndexChangedModule = require(RobloxGui.Modules.Settings.Flags.FFlagAddFromUserToIndexChanged)
local FFlagAddFromUserToIndexChangedModule1 = game:DefineFastFlag("VoiceConnectSelectorUserIntent", false) and FFlagAddFromUserToIndexChangedModule
local VoiceConnectSelectorDebounce = game:DefineFastFlag("VoiceConnectSelectorDebounce", false)
local FFlagVoiceVolumeControlsEnableVoiceChatVolumeSliderModule = require(RobloxGui.Modules.Settings.Flags.FFlagVoiceVolumeControlsEnableVoiceChatVolumeSlider)
local FFlagFriendsCallingCallVolumeSliderModule = require(RobloxGui.Modules.Settings.Flags.FFlagFriendsCallingCallVolumeSlider)
local FriendsCallingService = nil
local Callback = nil
local FFlagFriendsCallingDebugTraceLuaModule = false
local Callback1 = nil
local FriendsCallingTelemetryEventModule = nil
local FriendsCallingTelemetryEventTypeModule = nil
local FriendsCallingTelemetrySurfaceModule = nil

if FFlagFriendsCallingCallVolumeSliderModule then
	FriendsCallingService = game:GetService("FriendsCallingService")
	Callback = require(CorePackages.Workspace.Packages.FriendsCalling.GetFriendsCallingStore)
	FFlagFriendsCallingDebugTraceLuaModule = require(CorePackages.Workspace.Packages.FriendsCalling.FFlagFriendsCallingDebugTraceLua)
	Callback1 = require(CorePackages.Workspace.Packages.FriendsCalling.logFriendsCallingTelemetry)
	FriendsCallingTelemetryEventModule = require(CorePackages.Workspace.Packages.FriendsCalling.FriendsCallingTelemetryEvent)
	FriendsCallingTelemetryEventTypeModule = require(CorePackages.Workspace.Packages.FriendsCalling.FriendsCallingTelemetryEventType)
	FriendsCallingTelemetrySurfaceModule = require(CorePackages.Workspace.Packages.FriendsCalling.FriendsCallingTelemetrySurface)
end
local VoiceVolumeControlsFixSliderVisibilityOnEligibleGames = game:DefineFastFlag("VoiceVolumeControlsFixSliderVisibilityOnEligibleGames", false)
local VoiceVolumeControlsDisableInteractionWhenNoMasterVolume = game:DefineFastFlag("VoiceVolumeControlsDisableInteractionWhenNoMasterVolume", false)
local FFlagVoiceVolumeControlsEnableVoiceVolumeImpressionsTelemetry = require(CorePackages.Workspace.Packages.VoiceChatCore).Flags.GetFFlagVoiceVolumeControlsEnableVoiceVolumeImpressionsTelemetry()
local FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToastModule = require(RobloxGui.Modules.VoiceChat.Flags.FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToast)
local VoiceVolumeControlsSuppressInExperienceUiForPartyVoice = game:DefineFastFlag("VoiceVolumeControlsSuppressInExperienceUiForPartyVoice", false)
local RobloxTranslatorModule = require(CorePackages.Workspace.Packages.RobloxTranslator)
local Default1 = require(CorePackages.Workspace.Packages.CrossExperienceVoice).IXPManager.default
local IsSpatialFunction = require(CorePackages.Workspace.Packages.AppCommonLib).isSpatial
local GameSettingsConstantsModule = require(RobloxGui.Modules.Settings.Resources.GameSettingsConstants)
local HasPartyVoiceVolume = Default1 and Default1.getHasPartyVoiceVolume()
local ConstantsModule = require(RobloxGui:WaitForChild("Modules"):WaitForChild("InGameMenu"):WaitForChild("Resources"):WaitForChild("Constants"))
local Map = {
	["Enum.SavedQualitySetting.Automatic"] = 0,
	["Enum.SavedQualitySetting.QualityLevel1"] = 1,
	["Enum.SavedQualitySetting.QualityLevel2"] = 2,
	["Enum.SavedQualitySetting.QualityLevel3"] = 3,
	["Enum.SavedQualitySetting.QualityLevel4"] = 4,
	["Enum.SavedQualitySetting.QualityLevel5"] = 5,
	["Enum.SavedQualitySetting.QualityLevel6"] = 6,
	["Enum.SavedQualitySetting.QualityLevel7"] = 7,
	["Enum.SavedQualitySetting.QualityLevel8"] = 8,
	["Enum.SavedQualitySetting.QualityLevel9"] = 9,
	["Enum.SavedQualitySetting.QualityLevel10"] = 10
}

local function voiceChatVolumeToSlider(VoiceChatVolume: number): number --[[ Line: 170 | Recovered 4 calls inlined by the compiler ]]
	return (math.floor(VoiceChatVolume * 5 + 0.5))
end

local function voiceChatVolumeFromSlider(A: number): number
	return A / 5
end

local Set = {
	DevComputerMovementMode = true,
	DevComputerCameraMode = true,
	DevEnableMouseLock = true
}
local Set1 = { DevTouchMovementMode = true, DevTouchCameraMode = true }
local Config = {
	DEFAULT_FOLLOW = "Default (Follow)",
	DEFAULT_CLASSIC = "Default (Classic)"
}
local Config1 = { Input = "Input", Output = "Output" }
local Config2 = {
	DEFAULT_THUMBSTICK = "Default (Dynamic Thumbstick)",
	DEFAULT_KEYBOARD = "Default (Keyboard)",
	TAP_TO_MOVE = "Tap to Move",
	CLICK_TO_MOVE = "Click to Move"
}
local FeatureSettingsHubTouchMovementModeClassicThumbstick = RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.TouchMovementMode.ClassicThumbstick")
local FeatureSettingsHubLanguageSelectionUnavailable = RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.LanguageSelection.Unavailable")
local CoreScriptsFeedbackEntryPointButtonText = RobloxTranslatorModule:FormatByKey("CoreScripts.Feedback.EntryPoint.ButtonText")
local Config3 = { On = 1, Off = 2 }

local function getDefaultCameraMode(): string
	-- upvalues: UserInputService (copy)
	return if UserInputService.PreferredInput == Enum.PreferredInput.Touch then "Default (Follow)" else "Default (Classic)"
end

local function getDefaultMovementMode()
	-- upvalues: UserInputService (copy), RobloxTranslatorModule (copy), ConstantsModule (copy)
	if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
		return RobloxTranslatorModule:FormatByKey(ConstantsModule.MovementModeDynamicThumbstickKey)
	else
		return "Default (Keyboard)"
	end
end

local function getDefaultSelectToMove(): string
	-- upvalues: UserInputService (copy)
	return if UserInputService.PreferredInput == Enum.PreferredInput.Touch then "Tap to Move" else "Click to Move"
end

local Config4 = { Disconnected = 1, Connected = 2 }
local SettingsMenuLayoutOrder = GameSettingsConstantsModule.SETTINGS_MENU_LAYOUT_ORDER
local IXPServiceWrapper = require(CorePackages.Workspace.Packages.IxpServiceWrapper).IXPServiceWrapper
local GetFFlagChatTranslationSettingEnabledModule = require(RobloxGui.Modules.Flags.GetFFlagChatTranslationSettingEnabled)
local GetFStringChatTranslationLayerNameModule = require(RobloxGui.Modules.Flags.GetFStringChatTranslationLayerName)
local GetFFlagChatTranslationHoldoutEnabledModule = require(RobloxGui.Modules.Flags.GetFFlagChatTranslationHoldoutEnabled)
local GetFFlagChatTranslationWaitForIXPModule = require(RobloxGui.Modules.Flags.GetFFlagChatTranslationWaitForIXP)
local GetFFlagChatTranslationForceSettingModule = require(RobloxGui.Modules.Flags.GetFFlagChatTranslationForceSetting)
local GetFFlagChatTranslationNewDefaultsModule = require(RobloxGui.Modules.Flags.GetFFlagChatTranslationNewDefaults)
local TextChatServiceSettingsSavedEngineFeature = game:GetEngineFeature("TextChatServiceSettingsSaved")
local ChatTranslationOptionsWithChatLanguageSwitcherInitializerModule = require(RobloxGui.Modules.Settings.Pages.GameSettingsRowInitializers.ChatTranslationOptionsWithChatLanguageSwitcherInitializer)
local GameBasicSettingsFramerateCapEngineFeature = game:GetEngineFeature("GameBasicSettingsFramerateCap")
local RUUserScalePreferenceAPIEngineFeature = game:GetEngineFeature("RUUserScalePreferenceAPI")
local FFlagUIScaleEngineOptions = SharedFlagsModule.FFlagUIScaleEngineOptions
local UIScaleOptions = require(CorePackages.Workspace.Packages.Responsive).UIScaleOptions
local FramerateCapIOSOptions = game:DefineFastFlag("FramerateCapIOSOptions", false)
local UtilityModule = require(RobloxGui.Modules.Settings.Utility)
local CoreUtilityModule = require(RobloxGui.Modules.CoreUtility)
local PlayerPermissionsModule = require(RobloxGui.Modules.PlayerPermissionsModule)
local GetHasGuiHidingPermissionModule = require(RobloxGui.Modules.Common.GetHasGuiHidingPermission)
local ThemeModule = require(RobloxGui.Modules.Settings.Theme)
local CryoModule = require(CorePackages.Packages.Cryo)
local GfxResetModule = require(script.Parent.Parent.GfxReset)
local CreateFunction = require(CorePackages.Workspace.Packages.AppCommonLib).Create
local ThrottleFunctionCallModule = require(CoreGui.RobloxGui.Modules.Settings.Pages.ShareGame.ThrottleFunctionCall)
local DebounceModule = require(RobloxGui.Modules.Chrome.ChromeShared.Utility.debounce)
local SavedQualityFollowerModule = require(RobloxGui.Modules.Settings.Pages.SavedQualityFollower)
local BuilderIconsModule = require(CorePackages.Packages.BuilderIcons)
local SignalsModule = require(CorePackages.Packages.Signals)
local Migration = BuilderIconsModule.Migration
RobloxGui:WaitForChild("Modules"):WaitForChild("TenFootInterface")
RobloxGui:WaitForChild("Modules"):WaitForChild("Settings"):WaitForChild("SettingsHub")
local IsEnabled = require(RobloxGui.Modules.TenFootInterface):IsEnabled()
local LocalPlayer = Players.LocalPlayer
local Platform = UserInputService:GetPlatform()
local CachedPolicyServiceModule = require(CorePackages.Workspace.Packages.CachedPolicyService)
local Default2 = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local VoiceVolumeControlsEligibility = require(CorePackages.Workspace.Packages.VoiceChatCore).VoiceVolumeControlsEligibility
local Default3 = require(CorePackages.Workspace.Packages.CrossExperienceVoice).CrossExperienceVoiceManager.default
local GetAppFeaturePoliciesFunction = require(CorePackages.Workspace.Packages.UniversalAppPolicy).getAppFeaturePolicies
local FeatureSettingsHubVideoSystemDefault = RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.Video.SystemDefault")
local FeatureSettingsHubVideoVideoCamera = RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.Video.VideoCamera")
local NewResult1 = require(CorePackages.Workspace.Packages.CoreScriptsInitializer).CoreLogger:new(script.Name)
game:DefineFastInt("RomarkStartWithGraphicQualityLevel", -1)
local RomarkStartWithGraphicQualityLevelFastInt = game:GetFastInt("RomarkStartWithGraphicQualityLevel")
local Inverted = not CachedPolicyServiceModule:IsSubjectToChinaPolicies()
local IsPlatformMatch: boolean = Platform == Enum.Platform.Windows or (Platform == Enum.Platform.OSX or Platform == Enum.Platform.UWP)
local IsPlatformMatch1: boolean = Platform == Enum.Platform.IOS or Platform == Enum.Platform.Android
local Inverted1: boolean = if IsInExperienceUIVREnabled then if IsPlatformMatch1 or IsPlatformMatch then Inverted else IsSpatialFunction() and Inverted elseif IsPlatformMatch1 then Inverted else IsPlatformMatch and Inverted
local GetFIntVoiceChatDeviceChangeDebounceDelayModule = require(RobloxGui.Modules.Flags.GetFIntVoiceChatDeviceChangeDebounceDelay)
local GetFFlagVoiceChatUILoggingModule = require(RobloxGui.Modules.Flags.GetFFlagVoiceChatUILogging)
local ConstantsModule1 = require(RobloxGui.Modules.VoiceChat.Constants)
local GetFFlagEnableUniveralVoiceToastsModule = require(RobloxGui.Modules.Flags.GetFFlagEnableUniveralVoiceToasts)
local GetFFlagEnableExplicitSettingsChangeAnalyticsModule = require(RobloxGui.Modules.Settings.Flags.GetFFlagEnableExplicitSettingsChangeAnalytics)
local GetFFlagFixCyclicFullscreenIndexEventModule = require(RobloxGui.Modules.Settings.Flags.GetFFlagFixCyclicFullscreenIndexEvent)
local DisableFeedbackSoothsayerCheck = game:DefineFastFlag("DisableFeedbackSoothsayerCheck", false)
local UserShowGuiHideToggles = game:DefineFastFlag("UserShowGuiHideToggles", false)
local UserFreecamGuiDestabilization = game:DefineFastFlag("UserFreecamGuiDestabilization", false)
local FixDeveloperConsoleButtonSizeAndPositioning = game:DefineFastFlag("FixDeveloperConsoleButtonSizeAndPositioning", false)
local EnableTFFeedbackModeEntryCheck = game:DefineFastFlag("EnableTFFeedbackModeEntryCheck", false)
local FeedbackEntryPointButtonSizeAdjustment2 = game:DefineFastFlag("FeedbackEntryPointButtonSizeAdjustment2", false)
local FeedbackEntryPointImprovedStrictnessCheck = game:DefineFastFlag("FeedbackEntryPointImprovedStrictnessCheck", false)
local GetFFlagEnableLocalesForExperienceLanguageSwitcherModule = require(RobloxGui.Modules.Settings.Flags.GetFFlagEnableLocalesForExperienceLanguageSwitcher)
local GetFFlagLazyInitiateExperienceLanguageSwitcherModule = require(RobloxGui.Modules.Settings.Flags.GetFFlagLazyInitiateExperienceLanguageSwitcher)
local ExperienceLanguageSwitcherInitializerModule = require(RobloxGui.Modules.Settings.Pages.GameSettingsRowInitializers.ExperienceLanguageSwitcherInitializer)
local PlayerChoiceTranslationSettingInitializerModule = require(RobloxGui.Modules.Settings.Pages.GameSettingsRowInitializers.PlayerChoiceTranslationSettingInitializer)
local UpdateVisibilitySettingsCopy = game:DefineFastFlag("UpdateVisibilitySettingsCopy", false)
local ExpChatDebounceRephraseIndexSelection = game:DefineFastFlag("ExpChatDebounceRephraseIndexSelection", false)
local EraseFPSFromDefaultSetting = game:DefineFastFlag("EraseFPSFromDefaultSetting", false)

local function reportSettingsChangeForAnalytics(Name, Auto, Name1, p1)
	-- upvalues: GetFFlagEnableExplicitSettingsChangeAnalyticsModule (copy), UserInputService (copy), CryoModule (copy), RbxAnalyticsService (copy), ConstantsModule (copy)
	if not GetFFlagEnableExplicitSettingsChangeAnalyticsModule() or Auto == Name1 or Auto == nil or Name1 == nil then return end
	local JoinResult = {
		universe_id = tostring(game.GameId),
		name = Name,
		old_value = tostring(Auto),
		new_value = tostring(Name1),
		has_touch = UserInputService.TouchEnabled,
		has_mouse = UserInputService.MouseEnabled,
		has_gamepad = UserInputService.GamepadEnabled
	}
	
	if p1 then
		JoinResult = CryoModule.Dictionary.join(JoinResult, p1)
	end
	RbxAnalyticsService:SetRBXEventStream(ConstantsModule.AnalyticsTargetName, ConstantsModule.AnalyticsInGameMenuName, ConstantsModule.AnalyticsExplicitSettingsChangeName, JoinResult)
end

local function reportSettingsForAnalytics()
	-- upvalues: UserInputService (copy), GameSettings (copy), FFlagVoiceVolumeControlsEnableVoiceChatVolumeSliderModule (copy), GameBasicSettingsFramerateCapEngineFeature (copy), GetFFlagEnablePlayerNamesEnabledSettingModule (copy), RbxAnalyticsService (copy), ConstantsModule (copy), voiceChatVolumeToSlider (copy)
	local AdditionalArgs = {}
	local IsPreferredInputMatch = UserInputService.PreferredInput == Enum.PreferredInput.Touch
	
	if IsPreferredInputMatch then
		AdditionalArgs.camera_mode_touch = tostring(GameSettings.TouchCameraMovementMode)
	else
		AdditionalArgs.camera_mode_desktop = tostring(GameSettings.ComputerCameraMovementMode)
	end
	if IsPreferredInputMatch then
		AdditionalArgs.movement_mode_touch = tostring(GameSettings.TouchMovementMode)
	else
		AdditionalArgs.movement_mode_desktop = tostring(GameSettings.ComputerMovementMode)
	end
	if UserInputService.MouseEnabled then
		AdditionalArgs.shift_lock_enabled = tostring(GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch)
	end
	if UserInputService.GamepadEnabled and GameSettings.IsUsingGamepadCameraSensitivity then
		AdditionalArgs.camera_sensitivity_gamepad = tostring((tonumber(string.format("%.2f", GameSettings.GamepadCameraSensitivity))))
	end
	if UserInputService.MouseEnabled then
		AdditionalArgs.camera_sensitivity_mouse = tostring((tonumber(string.format("%.2f", GameSettings.MouseSensitivityFirstPerson.X))))
	end
	AdditionalArgs.camera_y_inverted = tostring(GameSettings.CameraYInverted)
	AdditionalArgs.show_performance_stats = tostring(GameSettings.PerformanceStatsVisible)
	AdditionalArgs.volume = tostring((math.floor(GameSettings.MasterVolume * 10 + 0.5)))
	
	if FFlagVoiceVolumeControlsEnableVoiceChatVolumeSliderModule then
		AdditionalArgs.voice_chat_volume = tostring(voiceChatVolumeToSlider(GameSettings.VoiceChatVolume))
	end
	AdditionalArgs.gfx_quality_level = tostring(settings().Rendering.QualityLevel)
	
	if GameBasicSettingsFramerateCapEngineFeature then
		AdditionalArgs.framerate_cap = tostring(GameSettings.FramerateCap)
	end
	AdditionalArgs.fullscreen_enabled = tostring(GameSettings:InFullScreen())
	AdditionalArgs.microprofiler_enabled = tostring(GameSettings.OnScreenProfilerEnabled)
	AdditionalArgs.microprofiler_webserver_enabled = tostring(GameSettings.MicroProfilerWebServerEnabled)
	AdditionalArgs.reduced_motion = tostring(GameSettings.ReducedMotion)
	AdditionalArgs.preferred_transparency = tostring(GameSettings.PreferredTransparency)
	AdditionalArgs.preferred_text_size = tostring(GameSettings.PreferredTextSize)
	AdditionalArgs.ui_navigation_key_bind_enabled = tostring(GameSettings.UiNavigationKeyBindEnabled)
	AdditionalArgs.universeid = tostring(game.GameId)
	
	if GetFFlagEnablePlayerNamesEnabledSettingModule() then
		AdditionalArgs.player_names_enabled = tostring(GameSettings.PlayerNamesEnabled)
	end
	RbxAnalyticsService:SetRBXEventStream(ConstantsModule.AnalyticsTargetName, ConstantsModule.AnalyticsInGameMenuName, ConstantsModule.AnalyticsSettingsChangeName, AdditionalArgs)
end

game:DefineFastInt("V1MenuLanguageSelectionFeaturePerMillageRollout", 0)
game:DefineFastString("V1MenuLanguageSelectionFeatureForcedUserIds", "")
local IGMEnableGFXReset = game:DefineFastFlag("IGMEnableGFXReset", false)

local function getLastValueChangerFrame(NewPage)
	local LayoutOrder = nil
	local ValueChangerFrame = nil
	
	for _, Row in pairs(NewPage:GetRows()) do
		local SelectionFrame = Row.SelectionFrame
		
		if not LayoutOrder or LayoutOrder <= SelectionFrame.LayoutOrder then
			LayoutOrder = SelectionFrame.LayoutOrder
			ValueChangerFrame = NewPage:getValueChangerFrame(Row.ValueChanger)
		end
	end
	return ValueChangerFrame
end

local function getFirstValueChangerFrame(NewPage)
	-- upvalues: FFlagIEMTabFocusNav (copy)
	if not FFlagIEMTabFocusNav then return end
	local LayoutOrder = nil
	local ValueChangerFrame = nil
	
	for _, Row in pairs(NewPage:GetRows()) do
		local SelectionFrame = Row.SelectionFrame
		
		if not LayoutOrder or SelectionFrame.LayoutOrder < LayoutOrder then
			LayoutOrder = SelectionFrame.LayoutOrder
			ValueChangerFrame = NewPage:getValueChangerFrame(Row.ValueChanger)
		end
	end
	return ValueChangerFrame
end

local function Initialize()
	-- upvalues: IGMEnableGFXReset (copy), GfxResetModule (copy), RobloxGui (copy), GetFFlagLazyInitiateExperienceLanguageSwitcherModule (copy), VRService (copy), GameSettings (copy), UtilityModule (copy), SettingsMenuLayoutOrder (copy), GuiService (copy), GetFFlagFixCyclicFullscreenIndexEventModule (copy), GetFFlagEnableExplicitSettingsChangeAnalyticsModule (copy), reportSettingsChangeForAnalytics (copy), reportSettingsForAnalytics (copy), RbxAnalyticsService (copy), ConstantsModule (copy), GameBasicSettingsFramerateCapEngineFeature (copy), FramerateCapIOSOptions (copy), Platform (copy), EraseFPSFromDefaultSetting (copy), RobloxTranslatorModule (copy), InGameGraphicsFollowsSavedQuality (copy), SavedQualityFollowerModule (copy), RomarkStartWithGraphicQualityLevelFastInt (copy), Map (copy), UpdateVisibilitySettingsCopy (copy), FFlagUpdatePeopleNamesSettingCopyModule (copy), Config3 (copy), UserGameSettings (copy), NewResult (ref), UIScaleOptions (copy), UserInputService (copy), CreateFunction (copy), ThemeModule (copy), CenterShiftLockOverride (copy), MicroProfilerReadOnlyInformationLabel (copy), TouchEnabled (copy), IsPlatformMatch1 (copy), IsPlatformMatch (copy), IsInExperienceUIVREnabled (copy), IsSpatialFunction (copy), LocalPlayer (copy), CoreUtilityModule (copy), Config (copy), GetFFlagAlwaysShowVRToggleModule (copy), GetAppFeaturePoliciesFunction (copy), Config2 (copy), FeatureSettingsHubTouchMovementModeClassicThumbstick (copy), Set1 (copy), Set (copy), Url (copy), HttpService (copy), FeedbackEntryPointImprovedStrictnessCheck (copy), SafetyService (copy), ExperienceStateCaptureService (ref), FeedbackEntryPointButtonSizeAdjustment2 (copy), CoreScriptsFeedbackEntryPointButtonText (copy), DisableFeedbackSoothsayerCheck (copy), NewResult1 (copy), Players (copy), FeatureSettingsHubLanguageSelectionUnavailable (copy), RunService (copy), GetFFlagChatTranslationWaitForIXPModule (copy), IXPServiceWrapper (copy), GetFFlagChatTranslationNewDefaultsModule (copy), FFlagRenameVolumeToMainVolumeModule (copy), GetFFlagEnablePartyVoiceVolumeOnlyWhenInEligiblePartyFunction (copy), Default3 (copy), FriendsCallingService (ref), Callback (ref), SignalsModule (copy), FFlagFriendsCallingDebugTraceLuaModule (ref), Callback1 (ref), FriendsCallingTelemetrySurfaceModule (ref), FriendsCallingTelemetryEventModule (ref), FriendsCallingTelemetryEventTypeModule (ref), VoiceVolumeControlsDisableInteractionWhenNoMasterVolume (copy), FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToastModule (copy), CorePackages (copy), ContextActionService (copy), FixDeveloperConsoleButtonSizeAndPositioning (copy), PlayerPermissionsModule (copy), UserFreecamGuiDestabilization (copy), UserShowGuiHideToggles (copy), SoundService (copy), GetFIntVoiceChatDeviceChangeDebounceDelayModule (copy), Default2 (copy), GetFFlagEnableCrossExpVoiceFunction (copy), GetFIntDebounceAIRephraseSettingDelayModule (copy), TextChatService (copy), ExpChatDebounceRephraseIndexSelection (copy), ThrottleFunctionCallModule (copy), GetFIntDebounceChatSummariesSettingDelayModule (copy), FeatureSettingsHubVideoVideoCamera (copy), GetFFlagVoiceChatUILoggingModule (copy), VideoCaptureService (copy), FeatureSettingsHubVideoSystemDefault (copy), RUUserScalePreferenceAPIEngineFeature (copy), FFlagUIScaleEngineOptions (copy), DifferentiateVoiceSelectorSystemAndUser (copy), Config4 (copy), VoiceSelectorAvailableAfterFae (copy), FFlagAddFromUserToIndexChangedModule1 (copy), GetFIntDebounceDisconnectButtonDelayModule (copy), FFlagVoiceRewarmTelemetry (copy), ConstantsModule1 (copy), VoiceSelectorIgnoreFailedStateDisconnect (copy), VoiceConnectSelectorDebounce (copy), DebounceModule (copy), VoiceChatSelectorReconnectFocus2Aegis2 (copy), DebounceVoiceSelectorIndexChange (copy), DeferProgrammaticChange (copy), HideVoiceChatSelectorForFaeAegis2 (copy), IsVoiceFocusedFunction (copy), ObserveIsVoiceFocusedFunction (copy), FFlagVoiceVolumeControlsEnableVoiceChatVolumeSliderModule (copy), VoiceVolumeControlsFixSliderVisibilityOnEligibleGames (copy), VoiceVolumeControlsSuppressInExperienceUiForPartyVoice (copy), GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoiceFunction (copy), VoiceVolumeControlsEligibility (copy), GetFFlagEnableUniveralVoiceToastsModule (copy), Config1 (copy), GetFFlagSelfViewCameraSettingsFunction (copy), IsCamEnabledForUserAndPlaceModule (copy), GetCamMicPermissionsModule (copy), Default (copy), CameraDevicePermissionGrantedSignalModule (copy), IsEnabled (copy), FFlagVoiceVolumeControlsEnableVoiceVolumeImpressionsTelemetry (copy), HasPartyVoiceVolume (copy), FFlagFriendsCallingCallVolumeSliderModule (copy), ShowAntiHarassmentSettings (copy), GetFFlagEnablePlayerNamesEnabledSettingModule (copy), PlayerChoiceTranslationSettingInitializerModule (copy), CachedPolicyServiceModule (copy), Inverted1 (copy), FFlagBadgeVisibilitySettingEnabled (copy), FFlagEnableModerateChatRemoteEvent (copy), FFlagAIRephraseSettingEnabled (copy), FFlagChatSummariesSettingEnabled (copy), FFlagExpChatDictation (copy), AccountSectionInitializerModule (ref), RenderSettingsDividerModule (copy), RenderSettingsHeaderModule (copy), GetHasGuiHidingPermissionModule (copy), RenderMoreSettingsBannerModule (ref), Migration (copy), BuilderIconsModule (copy), EnableTFFeedbackModeEntryCheck (copy), GetFFlagEnableLocalesForExperienceLanguageSwitcherModule (copy), ExperienceLanguageSwitcherInitializerModule (copy), getLastValueChangerFrame (copy), FFlagIEMTabFocusNav (copy), getFirstValueChangerFrame (copy), GetFFlagChatTranslationSettingEnabledModule (copy), GetFFlagChatTranslationHoldoutEnabledModule (copy), GetFStringChatTranslationLayerNameModule (copy), TextChatServiceSettingsSavedEngineFeature (copy), GetFFlagChatTranslationForceSettingModule (copy), ChatTranslationOptionsWithChatLanguageSwitcherInitializerModule (copy), voiceChatVolumeToSlider (copy)
	if IGMEnableGFXReset then
		GfxResetModule.RunGfxReset()
	end
	local NewPage = require(RobloxGui.Modules.Settings.SettingsPageFactory):CreateNewPage()
	
	if GetFFlagLazyInitiateExperienceLanguageSwitcherModule() then
		NewPage.LanguageSwitcherInitialized = false
	end
	local Flag = false
	local T = {}
	
	local function onVRSettingsReady() --[[ Line: 520 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: VRService (upval), T (copy)
		local VREnabled = VRService.VREnabled
		
		for i, _ in pairs(T) do
			i.Visible = not VREnabled
		end
	end
	
	VRService:GetPropertyChangedSignal("VREnabled"):connect(function()
		-- upvalues: VRService (upval), Flag (ref), T (copy), onVRSettingsReady (copy)
		if VRService.VREnabled and Flag then
			onVRSettingsReady()
		end
	end)
	
	if VRService.VREnabled and Flag then
		onVRSettingsReady()
	end
	local function createGraphicsOptions()
		-- upvalues: GameSettings (upval), NewPage (copy), UtilityModule (upval), SettingsMenuLayoutOrder (upval), T (copy), GuiService (upval), GetFFlagFixCyclicFullscreenIndexEventModule (upval), GetFFlagEnableExplicitSettingsChangeAnalyticsModule (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval), RbxAnalyticsService (upval), ConstantsModule (upval), GameBasicSettingsFramerateCapEngineFeature (upval), VRService (upval), FramerateCapIOSOptions (upval), Platform (upval), EraseFPSFromDefaultSetting (upval), RobloxTranslatorModule (upval), InGameGraphicsFollowsSavedQuality (upval), SavedQualityFollowerModule (upval), IGMEnableGFXReset (upval), GfxResetModule (upval), RomarkStartWithGraphicQualityLevelFastInt (upval), Map (upval)
		NewPage.FullscreenFrame, NewPage.FullscreenLabel, NewPage.FullscreenEnabler = UtilityModule:AddNewRow(NewPage, "Fullscreen", "Selector", { "On", "Off" }, if GameSettings:InFullScreen() then 1 else 2)
		NewPage.FullscreenFrame.LayoutOrder = SettingsMenuLayoutOrder.FullScreenFrame
		T[NewPage.FullscreenFrame] = true
		NewPage.FullscreenEnabler.IndexChanged:connect(function(p1)
			-- upvalues: GameSettings (upval), GuiService (upval), GetFFlagFixCyclicFullscreenIndexEventModule (upval), NewPage (upval), GetFFlagEnableExplicitSettingsChangeAnalyticsModule (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
			local InFullScreenResult = GameSettings:InFullScreen()
			
			if p1 == 1 then
				if not GameSettings:InFullScreen() then
					GuiService:ToggleFullscreen()
					
					if GetFFlagFixCyclicFullscreenIndexEventModule() then
						if NewPage.FullscreenEnabler.GetSelectedIndex() ~= 1 then
							NewPage.FullscreenEnabler:SetSelectionIndex(1)
						end
					else
						NewPage.FullscreenEnabler:SetSelectionIndex(1)
					end
				end
			elseif p1 == 2 and GameSettings:InFullScreen() then
				GuiService:ToggleFullscreen()
				
				if GetFFlagFixCyclicFullscreenIndexEventModule() then
					if NewPage.FullscreenEnabler.GetSelectedIndex() ~= 2 then
						NewPage.FullscreenEnabler:SetSelectionIndex(2)
					end
				else
					NewPage.FullscreenEnabler:SetSelectionIndex(2)
				end
			end
			spawn(function()
				-- upvalues: GetFFlagEnableExplicitSettingsChangeAnalyticsModule (upval), reportSettingsChangeForAnalytics (upval), InFullScreenResult (copy), GameSettings (upval), reportSettingsForAnalytics (upval)
				if GetFFlagEnableExplicitSettingsChangeAnalyticsModule() then
					reportSettingsChangeForAnalytics("fullscreen_enabled", InFullScreenResult, GameSettings:InFullScreen())
				end
				reportSettingsForAnalytics()
			end)
		end)
		GameSettings.FullscreenChanged:connect(function(Enabled)
			-- upvalues: NewPage (upval), RbxAnalyticsService (upval), ConstantsModule (upval)
			if Enabled then
				if NewPage.FullscreenEnabler:GetSelectedIndex() ~= 1 then
					NewPage.FullscreenEnabler:SetSelectionIndex(1)
				end
			elseif NewPage.FullscreenEnabler:GetSelectedIndex() ~= 2 then
				NewPage.FullscreenEnabler:SetSelectionIndex(2)
			end
			RbxAnalyticsService:SetRBXEventStream(ConstantsModule.AnalyticsTargetName, ConstantsModule.AnalyticsInGameMenuName, ConstantsModule.AnalyticsFullscreenModeName, { enabled = Enabled })
		end)
		NewPage.GraphicsEnablerFrame, NewPage.GraphicsEnablerLabel, NewPage.GraphicsQualityEnabler = UtilityModule:AddNewRow(NewPage, "Graphics Mode", "Selector", { "Automatic", "Manual" }, if GameSettings.SavedQualityLevel == Enum.SavedQualitySetting.Automatic then 1 else 2)
		NewPage.GraphicsEnablerFrame.LayoutOrder = SettingsMenuLayoutOrder.GraphicsEnablerFrame
		NewPage.GraphicsQualityFrame, NewPage.GraphicsQualityLabel, NewPage.GraphicsQualitySlider = UtilityModule:AddNewRow(NewPage, "Graphics Quality", "Slider", 10, 1)
		NewPage.GraphicsQualityFrame.LayoutOrder = SettingsMenuLayoutOrder.GraphicsQualityFrame
		NewPage.GraphicsQualitySlider:SetMinStep(1)
		
		if GameBasicSettingsFramerateCapEngineFeature and not VRService.VREnabled then
			local Copy = table.clone(if FramerateCapIOSOptions and Platform == Enum.Platform.IOS then ConstantsModule.FramerateCapsIOS else ConstantsModule.FramerateCaps)
			local FeatureSettingsHubGameSettingsFramerateEntries = {
				if EraseFPSFromDefaultSetting then RobloxTranslatorModule:FormatByKey("CoreScripts.InGameMenu.GameSettings.Default") else RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.GameSettings.FramerateCapDefaultEntry", { Frames = GameSettings:GetDefaultFramerateCap() })
			}
			
			for _, Frames in Copy do
				table.insert(FeatureSettingsHubGameSettingsFramerateEntries, RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.GameSettings.FramerateEntry", { Frames = Frames }))
			end
			table.insert(Copy, 1, -1)
			task.defer(function()
				-- upvalues: NewPage (upval), UtilityModule (upval), RobloxTranslatorModule (upval), FeatureSettingsHubGameSettingsFramerateEntries (copy), FramerateCapIOSOptions (upval), Copy (copy), GameSettings (upval), SettingsMenuLayoutOrder (upval), GetFFlagEnableExplicitSettingsChangeAnalyticsModule (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
				NewPage.FramerateCapFrame, NewPage.FramerateCapLabel, NewPage.FramerateCapMode = UtilityModule:AddNewRow(NewPage, RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.GameSettings.MaximumFramerate"), "DropDown", FeatureSettingsHubGameSettingsFramerateEntries, if FramerateCapIOSOptions then table.find(Copy, GameSettings.FramerateCap) or 1 else table.find(Copy, GameSettings.FramerateCap), nil, RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.GameSettings.MaximumFramerate.Description"))
				NewPage.FramerateCapFrame.LayoutOrder = SettingsMenuLayoutOrder.FramerateCap
				NewPage.FramerateCapMode.IndexChanged:Connect(function(p1)
					-- upvalues: GameSettings (upval), Copy (upval), GetFFlagEnableExplicitSettingsChangeAnalyticsModule (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
					local FramerateCap = GameSettings.FramerateCap
					GameSettings.FramerateCap = Copy[p1]
					
					if GetFFlagEnableExplicitSettingsChangeAnalyticsModule() then
						reportSettingsChangeForAnalytics("framerate_cap", FramerateCap, GameSettings.FramerateCap)
					end
					reportSettingsForAnalytics()
				end)
			end)
		end
		settings().Rendering.EnableFRM = true
		local NewSavedQualityFollower = if InGameGraphicsFollowsSavedQuality then SavedQualityFollowerModule.new(NewPage.GraphicsQualityEnabler, NewPage.GraphicsQualitySlider) else nil
		
		function SetGraphicsQuality(SavedQualityLevel: number, p1)
			-- upvalues: InGameGraphicsFollowsSavedQuality (upval), NewSavedQualityFollower (copy), IGMEnableGFXReset (upval), GfxResetModule (upval), GameSettings (upval)
			if InGameGraphicsFollowsSavedQuality and NewSavedQualityFollower:isShowing() then return end
			if IGMEnableGFXReset then
				local TemporaryOverrideResult, TemporaryOverrideResult2 = GfxResetModule.TemporaryOverride(SavedQualityLevel)
				
				if TemporaryOverrideResult then
					settings().Rendering.QualityLevel = TemporaryOverrideResult2
					
					return
				end
			end
			local FlooredSavedQualityLevel = math.floor((settings().Rendering:GetMaxQualityLevel() - 1) * (SavedQualityLevel / 10))
			
			if FlooredSavedQualityLevel == 20 then
				FlooredSavedQualityLevel = 21
			elseif SavedQualityLevel == 1 then
				FlooredSavedQualityLevel = 1
			elseif SavedQualityLevel < 1 and not p1 then
				SavedQualityLevel = 1
				FlooredSavedQualityLevel = 1
			elseif settings().Rendering:GetMaxQualityLevel() < FlooredSavedQualityLevel then
				FlooredSavedQualityLevel = settings().Rendering:GetMaxQualityLevel() - 1
			end
			GameSettings.SavedQualityLevel = SavedQualityLevel
			settings().Rendering.QualityLevel = FlooredSavedQualityLevel
		end
		
		local function setGraphicsToAuto() --[[ Line: 723 | Recovered 3 calls inlined by the compiler ]]
			-- upvalues: NewPage (upval)
			NewPage.GraphicsQualitySlider:SetZIndex(1)
			NewPage.GraphicsQualityLabel.ZIndex = 1
			NewPage.GraphicsQualitySlider:SetInteractable(false)
			SetGraphicsQuality(Enum.QualityLevel.Automatic.Value, true)
		end
		
		local function setGraphicsToManual(RomarkStartWithGraphicQualityLevelFastInt)
			-- upvalues: NewPage (upval)
			NewPage.GraphicsQualitySlider:SetZIndex(2)
			NewPage.GraphicsQualityLabel.ZIndex = 2
			NewPage.GraphicsQualitySlider:SetInteractable(true)
			
			if NewPage.GraphicsQualitySlider:GetValue() == RomarkStartWithGraphicQualityLevelFastInt then
				SetGraphicsQuality(RomarkStartWithGraphicQualityLevelFastInt)
			else
				NewPage.GraphicsQualitySlider:SetValue(RomarkStartWithGraphicQualityLevelFastInt)
			end
		end
		
		local Enabled = false
		NewPage.GraphicsQualitySlider.ValueChanged:connect(function(p1)
			-- upvalues: Enabled (ref), InGameGraphicsFollowsSavedQuality (upval), NewSavedQualityFollower (copy), reportSettingsForAnalytics (upval)
			SetGraphicsQuality(p1)
			
			if Enabled == true and (not InGameGraphicsFollowsSavedQuality or not NewSavedQualityFollower:isShowing()) then
				reportSettingsForAnalytics()
			end
			Enabled = true
		end)
		NewPage.GraphicsQualityEnabler.IndexChanged:connect(function(p1)
			-- upvalues: NewPage (upval), setGraphicsToManual (copy), InGameGraphicsFollowsSavedQuality (upval), NewSavedQualityFollower (copy), reportSettingsForAnalytics (upval), reportSettingsChangeForAnalytics (upval), setGraphicsToAuto (copy)
			local Config = {
				Automatic = { Name = "Automatic", Value = 1 },
				Manual = { Name = "Manual", Value = 2 }
			}
			local Name = Config.Automatic.Name
			local Name1 = Config.Manual.Name
			
			if p1 == Config.Automatic.Value then
				Name = Config.Manual.Name
				Name1 = Config.Automatic.Name
				setGraphicsToAuto()
			elseif p1 == Config.Manual.Value then
				setGraphicsToManual(NewPage.GraphicsQualitySlider:GetValue())
			end
			if not InGameGraphicsFollowsSavedQuality or not NewSavedQualityFollower:isShowing() then
				reportSettingsForAnalytics()
				reportSettingsChangeForAnalytics("gfx_mode", Name, Name1)
			end
		end)
		game.GraphicsQualityChangeRequest:Connect(function(BetterQuality)
			-- upvalues: GameSettings (upval), NewPage (upval)
			if GameSettings.SavedQualityLevel ~= Enum.SavedQualitySetting.Automatic then
				local Value: number = NewPage.GraphicsQualitySlider:GetValue()
				NewPage.GraphicsQualitySlider:SetValue(if BetterQuality then Value + 1 else Value - 1)
			end
		end)
		
		if RomarkStartWithGraphicQualityLevelFastInt >= 0 then
			if RomarkStartWithGraphicQualityLevelFastInt == 0 then
				NewPage.GraphicsQualityEnabler:SetSelectionIndex(1)
				setGraphicsToAuto()
			else
				NewPage.GraphicsQualityEnabler:SetSelectionIndex(2)
				setGraphicsToManual(RomarkStartWithGraphicQualityLevelFastInt)
			end
		elseif GameSettings.SavedQualityLevel == Enum.SavedQualitySetting.Automatic then
			NewPage.GraphicsQualitySlider:SetValue(5)
			setGraphicsToAuto()
		else
			local Text = tostring(GameSettings.SavedQualityLevel)
			local Entry = if Map[Text] then Map[Text] else 10
			SetGraphicsQuality(Entry)
			spawn(function()
				-- upvalues: NewPage (upval), Entry (ref)
				NewPage.GraphicsQualitySlider:SetValue(Entry)
			end)
		end
		if InGameGraphicsFollowsSavedQuality then
			GameSettings:GetPropertyChangedSignal("SavedQualityLevel"):Connect(function()
				-- upvalues: NewSavedQualityFollower (copy), GameSettings (upval)
				NewSavedQualityFollower:show(GameSettings.SavedQualityLevel)
			end)
		end
	end
	
	local function createReducedMotionOptions()
		-- upvalues: GameSettings (upval), RobloxTranslatorModule (upval), NewPage (copy), UtilityModule (upval), SettingsMenuLayoutOrder (upval), GetFFlagEnableExplicitSettingsChangeAnalyticsModule (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
		NewPage.ReducedMotionFrame, NewPage.ReducedMotionLabel, NewPage.ReducedMotionMode = UtilityModule:AddNewRow(NewPage, RobloxTranslatorModule:FormatByKey("Feature.Accessibility.Heading.ReducedMotion"), "Selector", {
			RobloxTranslatorModule:FormatByKey("InGame.CommonUI.Label.On"),
			(RobloxTranslatorModule:FormatByKey("InGame.CommonUI.Label.Off"))
		}, if GameSettings.ReducedMotion then 1 else 2, nil, (RobloxTranslatorModule:FormatByKey("Feature.Accessibility.Description.ReducedMotion")))
		NewPage.ReducedMotionFrame.LayoutOrder = SettingsMenuLayoutOrder.ReducedMotionFrame
		NewPage.ReducedMotionMode.IndexChanged:connect(function(p1)
			-- upvalues: GameSettings (upval), GetFFlagEnableExplicitSettingsChangeAnalyticsModule (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
			local ReducedMotion = GameSettings.ReducedMotion
			GameSettings.ReducedMotion = p1 == 1
			
			if GetFFlagEnableExplicitSettingsChangeAnalyticsModule() then
				reportSettingsChangeForAnalytics("reduced_motion", ReducedMotion, GameSettings.ReducedMotion)
			end
			reportSettingsForAnalytics()
		end)
	end
	
	local function createPlayerNamesEnabledOptions()
		-- upvalues: UpdateVisibilitySettingsCopy (upval), RobloxTranslatorModule (upval), FFlagUpdatePeopleNamesSettingCopyModule (upval), GameSettings (upval), Config3 (upval), NewPage (copy), UtilityModule (upval), SettingsMenuLayoutOrder (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
		local FeatureSettingsHubGameSettingsPeoplesNames = if UpdateVisibilitySettingsCopy then RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.GameSettings.PeoplesNames") elseif FFlagUpdatePeopleNamesSettingCopyModule then RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.GameSettings.PeopleNames") else RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.GameSettings.PlayerNames")
		local FeatureSettingsHubGameSettingsPeopleNamesDescription = if FFlagUpdatePeopleNamesSettingCopyModule then RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.GameSettings.PeopleNames.Description") else nil
		
		local function GetPlayerNamesEnabledStartIndex(): number
			-- upvalues: GameSettings (upval)
			return if GameSettings.PlayerNamesEnabled then 1 else 2
		end
		
		NewPage.PlayerNamesEnabledFrame, NewPage.playerNamesEnabledLabel, NewPage.playerNamesEnabledMode = UtilityModule:AddNewRow(NewPage, FeatureSettingsHubGameSettingsPeoplesNames, "Selector", {
			if UpdateVisibilitySettingsCopy then RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.Label.Show") else RobloxTranslatorModule:FormatByKey("InGame.CommonUI.Label.On"),
			if UpdateVisibilitySettingsCopy then RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.Label.Hide") else RobloxTranslatorModule:FormatByKey("InGame.CommonUI.Label.Off")
		}, if GameSettings.PlayerNamesEnabled then Config3.On else Config3.Off, nil, FeatureSettingsHubGameSettingsPeopleNamesDescription)
		NewPage.PlayerNamesEnabledFrame.LayoutOrder = SettingsMenuLayoutOrder.PlayerNamesEnabledFrame
		NewPage.playerNamesEnabledMode.IndexChanged:connect(function(p1)
			-- upvalues: GameSettings (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
			local PlayerNamesEnabled = GameSettings.PlayerNamesEnabled
			GameSettings.PlayerNamesEnabled = p1 == 1
			reportSettingsChangeForAnalytics("player_names_enabled", PlayerNamesEnabled, GameSettings.PlayerNamesEnabled)
			reportSettingsForAnalytics()
		end)
	end
	
	local function createPreferredTransparencyOptions()
		-- upvalues: GameSettings (upval), RobloxTranslatorModule (upval), NewPage (copy), UtilityModule (upval), SettingsMenuLayoutOrder (upval), GetFFlagEnableExplicitSettingsChangeAnalyticsModule (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
		NewPage.PreferredTransparencyFrame, NewPage.PreferredTransparencyLabel, NewPage.PreferredTransparencySlider = UtilityModule:AddNewRow(NewPage, RobloxTranslatorModule:FormatByKey("Feature.Accessibility.Heading.PreferredTransparency"), "Slider", 10, 10 - math.clamp(math.floor(GameSettings.PreferredTransparency * 10 + 0.5), 0, 10), nil, RobloxTranslatorModule:FormatByKey("Feature.Accessibility.Description.PreferredTransparency"), RobloxTranslatorModule:FormatByKey("Feature.Accessibility.PreferredTransparency.Transparent"), (RobloxTranslatorModule:FormatByKey("Feature.Accessibility.PreferredTransparency.Opaque")))
		NewPage.PreferredTransparencyFrame.LayoutOrder = SettingsMenuLayoutOrder.PreferredTransparencyFrame
		NewPage.PreferredTransparencySlider.ValueChanged:connect(function(Value: number)
			-- upvalues: GameSettings (upval), GetFFlagEnableExplicitSettingsChangeAnalyticsModule (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
			local PreferredTransparency = GameSettings.PreferredTransparency
			GameSettings.PreferredTransparency = (10 - math.clamp(math.floor(Value), 0, 10)) / 10
			
			if GetFFlagEnableExplicitSettingsChangeAnalyticsModule() then
				reportSettingsChangeForAnalytics("preferred_transparency", PreferredTransparency, GameSettings.PreferredTransparency)
			end
			reportSettingsForAnalytics()
		end)
	end
	
	local function createPreferredTextSizeOptions()
		-- upvalues: GameSettings (upval), RobloxTranslatorModule (upval), NewPage (copy), UtilityModule (upval), SettingsMenuLayoutOrder (upval), GetFFlagEnableExplicitSettingsChangeAnalyticsModule (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
		local EnumItems = Enum.PreferredTextSize:GetEnumItems()
		NewPage.PreferredTextSizeFrame, NewPage.PreferredTextSizeLabel, NewPage.PreferredTextSizeSlider = UtilityModule:AddNewRow(NewPage, RobloxTranslatorModule:FormatByKey("Feature.Accessibility.Heading.PreferredTextSize"), "Slider", 3, GameSettings.PreferredTextSize.Value - 1, nil, RobloxTranslatorModule:FormatByKey("Feature.Accessibility.Description.PreferredTextSize"), RobloxTranslatorModule:FormatByKey("Feature.Accessibility.PreferredTextSize.Default"), (RobloxTranslatorModule:FormatByKey("Feature.Accessibility.PreferredTextSize.Largest")))
		NewPage.PreferredTextSizeFrame.LayoutOrder = SettingsMenuLayoutOrder.PreferredTextSizeFrame
		NewPage.PreferredTextSizeSlider.ValueChanged:connect(function(A: number)
			-- upvalues: GameSettings (upval), EnumItems (copy), GetFFlagEnableExplicitSettingsChangeAnalyticsModule (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
			local PreferredTextSize = GameSettings.PreferredTextSize
			GameSettings.PreferredTextSize = EnumItems[A + 1]
			
			if GetFFlagEnableExplicitSettingsChangeAnalyticsModule() then
				reportSettingsChangeForAnalytics("preferred_text_size", PreferredTextSize, GameSettings.PreferredTextSize)
			end
			reportSettingsForAnalytics()
		end)
	end
	
	local ScaledCeiled = nil
	local ScaledFloored = nil
	
	local function createUIScaleOptionsImpl()
		-- upvalues: GuiService (upval), ScaledCeiled (ref), ScaledFloored (ref), NewPage (copy), UserGameSettings (upval), UtilityModule (upval), NewResult (upval), SettingsMenuLayoutOrder (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
		local AutoUIScaleHundredths = GuiService:GetAutoUIScaleHundredths()
		local RawScreenScale: number = GuiService:GetRawScreenScale()
		local CurrentCamera = workspace.CurrentCamera
		
		if not CurrentCamera then return end
		local YRatio = CurrentCamera.ViewportSize.Y * RawScreenScale * GuiService:GetEffectiveUIScaleHundredths() / 100
		local ScaledCeiledRawScreenScale = math.ceil(100 / RawScreenScale / 25) * 25
		local ScaledFlooredYRatio = math.floor(YRatio / (540 * RawScreenScale) * 4) / 4 * 100
		local RoundedScaledFlooredYRatio = math.round((ScaledFlooredYRatio - ScaledCeiledRawScreenScale) / 25)
		
		if RoundedScaledFlooredYRatio <= 0 then
			ScaledCeiled = nil
			ScaledFloored = nil
			
			if NewPage.UIScaleModeFrame then
				NewPage.UIScaleModeFrame:Destroy()
				NewPage.UIScaleModeFrame = nil
			end
			if NewPage.UIScaleFrame then
				NewPage.UIScaleFrame:Destroy()
				NewPage.UIScaleFrame = nil
			end
		else
			if NewPage.UIScaleModeFrame and ScaledCeiledRawScreenScale == ScaledCeiled and ScaledFlooredYRatio == ScaledFloored then return end
			ScaledCeiled = ScaledCeiledRawScreenScale
			ScaledFloored = ScaledFlooredYRatio
			
			if NewPage.UIScaleModeFrame then
				NewPage.UIScaleModeFrame:Destroy()
				NewPage.UIScaleModeFrame = nil
			end
			if NewPage.UIScaleFrame then
				NewPage.UIScaleFrame:Destroy()
				NewPage.UIScaleFrame = nil
			end
			local function indexToHundredths(Rounded: number): number --[[ Line: 1025 | Recovered 2 calls inlined by the compiler ]]
				-- upvalues: ScaledCeiledRawScreenScale (copy)
				return ScaledCeiledRawScreenScale + Rounded * 25
			end
			
			local function hundredthsToIndex(UIScaleMultiplierHundredths): number --[[ Line: 1026 | Recovered 2 calls inlined by the compiler ]]
				-- upvalues: ScaledCeiledRawScreenScale (copy), RoundedScaledFlooredYRatio (copy)
				return (math.clamp(math.round((UIScaleMultiplierHundredths - ScaledCeiledRawScreenScale) / 25), 0, RoundedScaledFlooredYRatio))
			end
			
			local UIScaleMultiplierHundredths = UserGameSettings.UIScaleMultiplierHundredths
			local IsNotUIScaleMultiplierHundredthsMatch = UIScaleMultiplierHundredths ~= 0
			local HundredthsToIndexResult = if IsNotUIScaleMultiplierHundredthsMatch then hundredthsToIndex(UIScaleMultiplierHundredths) else 0
			NewPage.UIScaleModeFrame, NewPage.UIScaleModeLabel, NewPage.UIScaleModeSelector = UtilityModule:AddNewRow(NewPage, NewResult:Format("CoreScripts.InGameMenu.GameSettings.UIScaleMode"), "Selector", {
				NewResult:Format("CoreScripts.InGameMenu.GameSettings.UIScaleModeAuto"),
				NewResult:Format("CoreScripts.InGameMenu.GameSettings.UIScaleModeManual")
			}, if IsNotUIScaleMultiplierHundredthsMatch then 2 else 1)
			NewPage.UIScaleModeFrame.LayoutOrder = SettingsMenuLayoutOrder.UIScaleModeFrame
			NewPage.UIScaleFrame, NewPage.UIScaleLabel, NewPage.UIScaleSlider = UtilityModule:AddNewRow(NewPage, NewResult:Format("CoreScripts.InGameMenu.GameSettings.UIScale"), "Slider", RoundedScaledFlooredYRatio, HundredthsToIndexResult, nil, nil, NewResult:Format("CoreScripts.InGameMenu.GameSettings.UIScaleSmallest"), NewResult:Format("CoreScripts.InGameMenu.GameSettings.UIScaleLargest"))
			NewPage.UIScaleFrame.LayoutOrder = SettingsMenuLayoutOrder.UIScaleFrame
			NewPage.UIScaleFrame.Visible = IsNotUIScaleMultiplierHundredthsMatch
			NewPage.UIScaleModeSelector.IndexChanged:connect(function(p1)
				-- upvalues: NewPage (upval), AutoUIScaleHundredths (copy), ScaledCeiledRawScreenScale (copy), RoundedScaledFlooredYRatio (copy), GuiService (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval), indexToHundredths (copy), hundredthsToIndex (copy)
				local Visible = p1 == 2
				NewPage.UIScaleFrame.Visible = Visible
				
				if Visible then
					local ClampedValue = math.clamp(math.round(AutoUIScaleHundredths / 25) * 25, ScaledCeiledRawScreenScale, indexToHundredths(RoundedScaledFlooredYRatio))
					NewPage.UIScaleSlider:SetValue(hundredthsToIndex(ClampedValue))
					GuiService:SetUIScaleMultiplier(ClampedValue)
					reportSettingsChangeForAnalytics("ui_scale_mode", "auto", "manual")
				else
					GuiService:SetUIScaleMultiplier(0)
					reportSettingsChangeForAnalytics("ui_scale_mode", "manual", "auto")
				end
				reportSettingsForAnalytics()
			end)
			NewPage.UIScaleSlider.ValueChanged:connect(function(A: number)
				-- upvalues: UserGameSettings (upval), ScaledCeiledRawScreenScale (copy), GuiService (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval), indexToHundredths (copy)
				local UIScaleMultiplierHundredths = UserGameSettings.UIScaleMultiplierHundredths
				local IndexToHundredthsResult = indexToHundredths(A)
				GuiService:SetUIScaleMultiplier(IndexToHundredthsResult)
				reportSettingsChangeForAnalytics("ui_scale_value", UIScaleMultiplierHundredths, IndexToHundredthsResult)
				reportSettingsForAnalytics()
			end)
		end
	end
	
	local function createUIScaleOptions() --[[ Line: 1104 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: createUIScaleOptionsImpl (copy)
		local Success, Result = pcall(createUIScaleOptionsImpl)
		
		if not Success then
			warn("createUIScaleOptions failed: " .. tostring(Result))
		end
	end
	
	local v1 = nil
	local Flag2 = false
	
	local function getUIScaleModeIndex(GetResult): number --[[ Line: 1114 | Recovered 2 calls inlined by the compiler ]]
		return if GetResult.savedHundredths == 0 then 1 else 2
	end
	
	local function refreshUIScaleRows()
		-- upvalues: UIScaleOptions (upval), GuiService (upval), NewPage (copy), v1 (ref), Flag2 (ref), getUIScaleModeIndex (copy)
		local GetResult = UIScaleOptions.get(GuiService)
		
		if not NewPage.UIScaleModeFrame or not GetResult then return end
		if v1 and UIScaleOptions.equal(GetResult, v1) then return end
		v1 = GetResult
		local UIScaleModeIndex: number = getUIScaleModeIndex(GetResult)
		local SelectedIndex = GetResult.selectedIndex
		Flag2 = true
		NewPage.UIScaleFrame.Visible = UIScaleModeIndex == 2
		
		if NewPage.UIScaleModeSelector:GetSelectedIndex() ~= UIScaleModeIndex then
			NewPage.UIScaleModeSelector:SetSelectionIndex(UIScaleModeIndex)
		end
		NewPage.UIScaleSlider:SetEnabledSteps(GetResult.enabled)
		NewPage.UIScaleSlider:SetValue(SelectedIndex)
		Flag2 = false
	end
	
	local function onUIScaleModeChanged(SelectedIndex)
		-- upvalues: Flag2 (ref), NewPage (copy), UIScaleOptions (upval), GuiService (upval), reportSettingsChangeForAnalytics (upval), refreshUIScaleRows (copy)
		if Flag2 or SelectedIndex ~= NewPage.UIScaleModeSelector:GetSelectedIndex() then return end
		local IsSelectedIndexMatch = SelectedIndex == 2
		local GetResult = UIScaleOptions.get(GuiService)
		local ValueForModeResult = if GetResult then UIScaleOptions.valueForMode(GetResult, IsSelectedIndexMatch) else nil
		
		if ValueForModeResult ~= nil then
			GuiService:SetUIScaleMultiplier(ValueForModeResult)
			reportSettingsChangeForAnalytics("ui_scale_mode", if IsSelectedIndexMatch then "auto" else "manual", if IsSelectedIndexMatch then "manual" else "auto")
			refreshUIScaleRows()
		end
	end
	
	local function onUIScaleSliderChanged(p1)
		-- upvalues: Flag2 (ref), UIScaleOptions (upval), GuiService (upval), NewPage (copy), v1 (ref), reportSettingsChangeForAnalytics (upval), refreshUIScaleRows (copy)
		if Flag2 then return end
		local GetResult = UIScaleOptions.get(GuiService)
		
		if not GetResult then return end
		local ValueFromSliderResult = UIScaleOptions.valueFromSlider(p1, NewPage.UIScaleSlider:GetValue(), v1, GetResult)
		
		if ValueFromSliderResult then
			GuiService:SetUIScaleMultiplier(ValueFromSliderResult)
			reportSettingsChangeForAnalytics("ui_scale_value", GetResult.savedHundredths, ValueFromSliderResult)
		end
		refreshUIScaleRows()
	end
	
	local function createUIScaleRows()
		-- upvalues: UIScaleOptions (upval), GuiService (upval), NewPage (copy), UtilityModule (upval), NewResult (upval), SettingsMenuLayoutOrder (upval), onUIScaleModeChanged (copy), onUIScaleSliderChanged (copy), refreshUIScaleRows (copy), getUIScaleModeIndex (copy)
		local GetResult = UIScaleOptions.get(GuiService)
		
		if GetResult then
			NewPage.UIScaleModeFrame, NewPage.UIScaleModeLabel, NewPage.UIScaleModeSelector = UtilityModule:AddNewRow(NewPage, NewResult:Format("CoreScripts.InGameMenu.GameSettings.UIScaleMode"), "Selector", {
				NewResult:Format("CoreScripts.InGameMenu.GameSettings.UIScaleModeAuto"),
				NewResult:Format("CoreScripts.InGameMenu.GameSettings.UIScaleModeManual")
			}, getUIScaleModeIndex(GetResult), nil, NewResult:Format("CoreScripts.InGameMenu.GameSettings.UIScaleModeDescription"))
			NewPage.UIScaleModeFrame.LayoutOrder = SettingsMenuLayoutOrder.UIScaleEngineModeFrame
			NewPage.UIScaleFrame, NewPage.UIScaleLabel, NewPage.UIScaleSlider = UtilityModule:AddNewRow(NewPage, NewResult:Format("CoreScripts.InGameMenu.GameSettings.UIScale"), "Slider", #GetResult.values, GetResult.selectedIndex, nil, NewResult:Format("CoreScripts.InGameMenu.GameSettings.UIScaleDescription"), NewResult:Format("CoreScripts.InGameMenu.GameSettings.UIScaleSmallest"), NewResult:Format("CoreScripts.InGameMenu.GameSettings.UIScaleLargest"))
			NewPage.UIScaleFrame.LayoutOrder = SettingsMenuLayoutOrder.UIScaleEngineFrame
			NewPage.UIScaleSlider:SetMinStep(1)
			NewPage.UIScaleModeSelector.IndexChanged:Connect(onUIScaleModeChanged)
			NewPage.UIScaleSlider.ValueChanged:connect(onUIScaleSliderChanged)
			refreshUIScaleRows()
		end
	end
	
	local function createUiNavigationKeyBindOptions()
		-- upvalues: GameSettings (upval), RobloxTranslatorModule (upval), UserInputService (upval), NewPage (copy), UtilityModule (upval), SettingsMenuLayoutOrder (upval), GetFFlagEnableExplicitSettingsChangeAnalyticsModule (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
		local Config = { On = 1, Off = 2 }
		NewPage.UiNavigationKeyBindEnabledFrame, NewPage.UiNavigationKeyBindEnabledLabel, NewPage.UiNavigationKeyBindEnabledMode = UtilityModule:AddNewRow(NewPage, RobloxTranslatorModule:FormatByKey("Feature.Accessibility.Heading.UiNavigationKeyBind"), "Selector", {
			RobloxTranslatorModule:FormatByKey("InGame.CommonUI.Label.On"),
			(RobloxTranslatorModule:FormatByKey("InGame.CommonUI.Label.Off"))
		}, if GameSettings.UiNavigationKeyBindEnabled then 1 else 2, nil, (RobloxTranslatorModule:FormatByKey("Feature.Accessibility.Description.UiNavigationKeyBind", {
			uiNavigationKey = UserInputService:GetStringForKeyCode(Enum.KeyCode.BackSlash)
		})))
		NewPage.UiNavigationKeyBindEnabledFrame.LayoutOrder = SettingsMenuLayoutOrder.UiNavigationKeyBindEnabledFrame
		NewPage.UiNavigationKeyBindEnabledMode.IndexChanged:connect(function(p1)
			-- upvalues: GameSettings (upval), GetFFlagEnableExplicitSettingsChangeAnalyticsModule (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
			local UiNavigationKeyBindEnabled = GameSettings.UiNavigationKeyBindEnabled
			GameSettings.UiNavigationKeyBindEnabled = p1 == 1
			
			if GetFFlagEnableExplicitSettingsChangeAnalyticsModule() then
				reportSettingsChangeForAnalytics("ui_navigation_key_bind_enabled", UiNavigationKeyBindEnabled, GameSettings.UiNavigationKeyBindEnabled)
			end
			reportSettingsForAnalytics()
		end)
		
		local function updateUiNavigationKeyBindVisibility()
			-- upvalues: UserInputService (upval), NewPage (upval), GameSettings (upval)
			local KeyboardEnabled = UserInputService.KeyboardEnabled
			
			if NewPage.UiNavigationKeyBindEnabledFrame then
				NewPage.UiNavigationKeyBindEnabledFrame.Visible = KeyboardEnabled
				
				if KeyboardEnabled then
					NewPage.UiNavigationKeyBindEnabledMode:SetSelectionIndex(if GameSettings.UiNavigationKeyBindEnabled then 1 else 2)
					
					return
				end
				NewPage.UiNavigationKeyBindEnabledMode:SetSelectionIndex(2)
				GameSettings.UiNavigationKeyBindEnabled = false
			end
		end
		
		local KeyboardEnabled = UserInputService.KeyboardEnabled
		
		if NewPage.UiNavigationKeyBindEnabledFrame then
			NewPage.UiNavigationKeyBindEnabledFrame.Visible = KeyboardEnabled
			
			if KeyboardEnabled then
				NewPage.UiNavigationKeyBindEnabledMode:SetSelectionIndex(GameSettings.UiNavigationKeyBindEnabled and Config.On or Config.Off)
			else
				NewPage.UiNavigationKeyBindEnabledMode:SetSelectionIndex(Config.Off)
				GameSettings.UiNavigationKeyBindEnabled = false
			end
		end
		UserInputService:GetPropertyChangedSignal("KeyboardEnabled"):Connect(function()
			-- upvalues: UserInputService (upval), NewPage (upval), GameSettings (upval), Config (copy)
			local KeyboardEnabled = UserInputService.KeyboardEnabled
			
			if NewPage.UiNavigationKeyBindEnabledFrame then
				NewPage.UiNavigationKeyBindEnabledFrame.Visible = KeyboardEnabled
				
				if KeyboardEnabled then
					NewPage.UiNavigationKeyBindEnabledMode:SetSelectionIndex(GameSettings.UiNavigationKeyBindEnabled and Config.On or Config.Off)
					
					return
				end
				NewPage.UiNavigationKeyBindEnabledMode:SetSelectionIndex(Config.Off)
				GameSettings.UiNavigationKeyBindEnabled = false
			end
		end)
	end
	
	local function createPerformanceStatsOptions()
		-- upvalues: NewPage (copy), GameSettings (upval), UtilityModule (upval), SettingsMenuLayoutOrder (upval), CreateFunction (upval), ThemeModule (upval), CenterShiftLockOverride (upval), GetFFlagEnableExplicitSettingsChangeAnalyticsModule (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
		NewPage.PerformanceStatsFrame = nil
		NewPage.PerformanceStatsLabel = nil
		NewPage.PerformanceStatsMode = nil
		NewPage.PerformanceStatsOverrideText = nil
		
		function GetDesiredPerformanceStatsIndex(): number
			-- upvalues: GameSettings (upval)
			return if GameSettings.PerformanceStatsVisible then 1 else 2
		end
		
		NewPage.PerformanceStatsFrame, NewPage.PerformanceStatsLabel, NewPage.PerformanceStatsMode = UtilityModule:AddNewRow(NewPage, "Performance Stats", "Selector", { "On", "Off" }, (GetDesiredPerformanceStatsIndex()))
		NewPage.PerformanceStatsFrame.LayoutOrder = SettingsMenuLayoutOrder.PerformanceStatsFrame
		NewPage.PerformanceStatsOverrideText = CreateFunction("TextLabel")({
			Name = "PerformanceStatsLabel",
			Text = "Set by Developer",
			BackgroundTransparency = 1,
			Visible = false,
			ZIndex = 2,
			TextColor3 = Color3.new(1, 1, 1),
			Font = ThemeModule.font(Enum.Font.SourceSans, "GameSettings"),
			FontSize = ThemeModule.fontSize(Enum.FontSize.Size24, "GameSettings"),
			Size = if CenterShiftLockOverride then UDim2.new(0.6, 0, 1, 0) else UDim2.new(0, 200, 1, 0),
			Position = if CenterShiftLockOverride then UDim2.new(1, 0, 0.5, 0) else UDim2.new(1, -350, 0, 0),
			AnchorPoint = if CenterShiftLockOverride then Vector2.new(1, 0.5) else nil,
			Parent = NewPage.PerformanceStatsFrame
		})
		NewPage.PerformanceStatsMode.IndexChanged:connect(function(p1)
			-- upvalues: GetFFlagEnableExplicitSettingsChangeAnalyticsModule (upval), GameSettings (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
			local PerformanceStatsVisible = if GetFFlagEnableExplicitSettingsChangeAnalyticsModule() then GameSettings.PerformanceStatsVisible else nil
			
			if p1 == 1 then
				GameSettings.PerformanceStatsVisible = true
			else
				GameSettings.PerformanceStatsVisible = false
			end
			if GetFFlagEnableExplicitSettingsChangeAnalyticsModule() then
				reportSettingsChangeForAnalytics("show_performance_stats", PerformanceStatsVisible, GameSettings.PerformanceStatsVisible)
			end
			reportSettingsForAnalytics()
		end)
		GameSettings.PerformanceStatsVisibleChanged:connect(function()
			-- upvalues: NewPage (upval)
			local DesiredPerformanceStatsIndex = GetDesiredPerformanceStatsIndex()
			
			if DesiredPerformanceStatsIndex ~= NewPage.PerformanceStatsMode.CurrentIndex then
				NewPage.PerformanceStatsMode:SetSelectionIndex(DesiredPerformanceStatsIndex)
			end
		end)
	end
	
	local function createWebServerInformationRow()
		-- upvalues: NewPage (copy), UtilityModule (upval), MicroProfilerReadOnlyInformationLabel (upval), SettingsMenuLayoutOrder (upval), TouchEnabled (upval), CreateFunction (upval), ThemeModule (upval)
		NewPage.InformationFrame, NewPage.InformationLabel, NewPage.InformationTextBox = UtilityModule:AddNewRow(NewPage, "MicroProfiler Information", "TextBox", nil, nil, 5, nil, nil, nil, not MicroProfilerReadOnlyInformationLabel and nil)
		NewPage.InformationFrame.LayoutOrder = SettingsMenuLayoutOrder.InformationFrame
		NewPage.InformationFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
		
		if TouchEnabled then
			NewPage.InformationText = CreateFunction("TextLabel")({
				Name = "InformationLabel",
				Text = "Information Loading",
				BackgroundTransparency = 1,
				Visible = true,
				ZIndex = 2,
				Font = ThemeModule.font(Enum.Font.SourceSans),
				FontSize = ThemeModule.fontSize(Enum.FontSize.Size18),
				Size = UDim2.new(0, 800, 1, 0),
				Position = UDim2.new(0, 5, 0, 0),
				Parent = NewPage.InformationFrame
			})
		else
			NewPage.InformationText = CreateFunction("TextLabel")({
				Name = "InformationLabel",
				Text = "Information Loading",
				BackgroundTransparency = 1,
				Visible = true,
				ZIndex = 2,
				Font = ThemeModule.font(Enum.Font.SourceSans),
				FontSize = ThemeModule.fontSize(Enum.FontSize.Size14),
				Size = UDim2.new(0, 800, 1, 0),
				Position = UDim2.new(1, -650, 0, 20),
				Parent = NewPage.InformationFrame
			})
		end
		return NewPage.InformationFrame, NewPage.InformationText
	end
	
	local function createMicroProfilerOptions()
		-- upvalues: NewPage (copy), GameSettings (upval), createWebServerInformationRow (copy), IsPlatformMatch1 (upval), GetFFlagEnableExplicitSettingsChangeAnalyticsModule (upval), IsPlatformMatch (upval), IsInExperienceUIVREnabled (upval), IsSpatialFunction (upval), RbxAnalyticsService (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval), RobloxTranslatorModule (upval), UtilityModule (upval), SettingsMenuLayoutOrder (upval)
		NewPage.MicroProfilerFrame = nil
		NewPage.MicroProfilerLabel = nil
		NewPage.MicroProfilerMode = nil
		NewPage.MicroProfilerOverrideText = nil
		
		local function tryContentLabel(): boolean --[[ Line: 1397 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: GameSettings (upval), NewPage (upval), createWebServerInformationRow (upval)
			local MicroProfilerWebServerPort = GameSettings.MicroProfilerWebServerPort
			
			if MicroProfilerWebServerPort == 0 then
				return false
			else
				NewPage.InformationFrame, NewPage.InformationText = createWebServerInformationRow()
				NewPage.InformationText.Text = GameSettings.MicroProfilerWebServerIP .. MicroProfilerWebServerPort
				
				return true
			end
		end
		
		local function setMicroProfilerIndex(p1)
			-- upvalues: GameSettings (upval), NewPage (upval), IsPlatformMatch1 (upval), GetFFlagEnableExplicitSettingsChangeAnalyticsModule (upval), createWebServerInformationRow (upval), IsPlatformMatch (upval), IsInExperienceUIVREnabled (upval), IsSpatialFunction (upval), RbxAnalyticsService (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval), tryContentLabel (copy)
			local function hideContentLabel() --[[ Line: 1410 | Recovered 2 calls inlined by the compiler ]]
				-- upvalues: GameSettings (upval), NewPage (upval)
				GameSettings.MicroProfilerWebServerEnabled = false
				
				if NewPage.InformationFrame or NewPage.InformationText then
					NewPage.InformationFrame.Visible = false
					NewPage.InformationFrame.Parent = nil
					NewPage.InformationText.Parent = nil
					NewPage.InformationFrame = nil
					NewPage.InformationText = nil
				end
			end
			
			local Microprofiler_type: string? = nil
			local MicroProfilerWebServerEnabled = nil
			local MicroProfilerWebServerEnabled1 = nil
			
			if IsPlatformMatch1 then
				if GetFFlagEnableExplicitSettingsChangeAnalyticsModule() then
					Microprofiler_type = "webserver"
					MicroProfilerWebServerEnabled = GameSettings.MicroProfilerWebServerEnabled
				end
				if p1 == 1 then
					GameSettings.MicroProfilerWebServerEnabled = true
					local Count = 30
					while Count >= 1 do
						local TryContentLabelResult: boolean = tryContentLabel()
						if TryContentLabelResult then break end
						Count -= 1
						wait(0.1)
					end
					if Count <= 0 then
						NewPage.MicroProfilerMode:SetSelectionIndex(2)
						hideContentLabel()
					end
				else
					hideContentLabel()
				end
				if GetFFlagEnableExplicitSettingsChangeAnalyticsModule() then
					MicroProfilerWebServerEnabled1 = GameSettings.MicroProfilerWebServerEnabled
				end
			elseif IsPlatformMatch or IsInExperienceUIVREnabled and IsSpatialFunction() then
				if GetFFlagEnableExplicitSettingsChangeAnalyticsModule() then
					Microprofiler_type = "regular"
					MicroProfilerWebServerEnabled = GameSettings.OnScreenProfilerEnabled
				end
				GameSettings.OnScreenProfilerEnabled = p1 == 1
				
				if GetFFlagEnableExplicitSettingsChangeAnalyticsModule() then
					MicroProfilerWebServerEnabled1 = GameSettings.OnScreenProfilerEnabled
				end
			end
			RbxAnalyticsService:ReportCounter("MicroprofilerSettingsPressed")
			
			if GetFFlagEnableExplicitSettingsChangeAnalyticsModule() then
				reportSettingsChangeForAnalytics("microprofiler_enabled", MicroProfilerWebServerEnabled, MicroProfilerWebServerEnabled1, { microprofiler_type = Microprofiler_type })
			end
			reportSettingsForAnalytics()
		end
		
		local function GetDesiredWebServerIndex(): number --[[ Line: 1483 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: IsPlatformMatch1 (upval), GameSettings (upval), IsPlatformMatch (upval), IsInExperienceUIVREnabled (upval), IsSpatialFunction (upval)
			return if IsPlatformMatch1 then if GameSettings.MicroProfilerWebServerEnabled then 1 else 2 elseif (IsPlatformMatch or IsInExperienceUIVREnabled and IsSpatialFunction()) and GameSettings.OnScreenProfilerEnabled then 1 else 2
		end
		
		local DesiredWebServerIndex: number = GetDesiredWebServerIndex()
		NewPage.MicroProfilerFrame, NewPage.MicroProfilerLabel, NewPage.MicroProfilerMode = UtilityModule:AddNewRow(NewPage, RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.GameSettings.MicroProfiler"), "Selector", { "On", "Off" }, DesiredWebServerIndex)
		NewPage.MicroProfilerFrame.LayoutOrder = SettingsMenuLayoutOrder.MicroProfilerFrame
		local MicroProfilerWebServerPort = GameSettings.MicroProfilerWebServerPort
		
		if MicroProfilerWebServerPort ~= 0 then
			NewPage.InformationFrame, NewPage.InformationText = createWebServerInformationRow()
			NewPage.InformationText.Text = GameSettings.MicroProfilerWebServerIP .. MicroProfilerWebServerPort
		end
		local Flag = false
		GameSettings:GetPropertyChangedSignal("OnScreenProfilerEnabled"):Connect(function()
			-- upvalues: Flag (ref), GameSettings (upval), NewPage (upval)
			Flag = true
			
			if GameSettings.OnScreenProfilerEnabled then
				NewPage.MicroProfilerMode:SetSelectionIndex(1)
			else
				NewPage.MicroProfilerMode:SetSelectionIndex(2)
			end
		end)
		NewPage.MicroProfilerMode.IndexChanged:connect(function(...)
			-- upvalues: Flag (ref), setMicroProfilerIndex (copy)
			if Flag then
				Flag = false
			else
				setMicroProfilerIndex(...)
			end
		end)
	end
	
	local function createCameraModeOptions(TouchEnabled)
		-- upvalues: NewPage (copy), GameSettings (upval), UtilityModule (upval), SettingsMenuLayoutOrder (upval), T (copy), CreateFunction (upval), ThemeModule (upval), CenterShiftLockOverride (upval), GetFFlagEnableExplicitSettingsChangeAnalyticsModule (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval), LocalPlayer (upval), UserInputService (upval), CoreUtilityModule (upval), Config (upval), VRService (upval), GetFFlagAlwaysShowVRToggleModule (upval), GetAppFeaturePoliciesFunction (upval), RobloxTranslatorModule (upval), ConstantsModule (upval), Config2 (upval), FeatureSettingsHubTouchMovementModeClassicThumbstick (upval), Set1 (upval), Set (upval)
		NewPage.ShiftLockFrame = nil
		NewPage.ShiftLockLabel = nil
		NewPage.ShiftLockMode = nil
		NewPage.ShiftLockOverrideText = nil
		NewPage.ShiftLockFrame, NewPage.ShiftLockLabel, NewPage.ShiftLockMode = UtilityModule:AddNewRow(NewPage, "Shift Lock Switch", "Selector", { "On", "Off" }, if GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch then 1 else 2)
		NewPage.ShiftLockFrame.LayoutOrder = SettingsMenuLayoutOrder.ShiftLockFrame
		T[NewPage.ShiftLockFrame] = true
		NewPage.ShiftLockOverrideText = CreateFunction("TextLabel")({
			Name = "ShiftLockOverrideLabel",
			Text = "Set by Developer",
			BackgroundTransparency = 1,
			Visible = false,
			ZIndex = 2,
			TextColor3 = Color3.new(1, 1, 1),
			Font = ThemeModule.font(Enum.Font.SourceSans, "GameSettings"),
			FontSize = ThemeModule.fontSize(Enum.FontSize.Size24, "GameSettings"),
			Size = if CenterShiftLockOverride then UDim2.new(0.6, 0, 1, 0) else UDim2.new(0, 200, 1, 0),
			Position = if CenterShiftLockOverride then UDim2.new(1, 0, 0.5, 0) else UDim2.new(1, -350, 0, 0),
			AnchorPoint = if CenterShiftLockOverride then Vector2.new(1, 0.5) else nil,
			Parent = NewPage.ShiftLockFrame
		})
		NewPage.ShiftLockMode.IndexChanged:connect(function(p1)
			-- upvalues: GetFFlagEnableExplicitSettingsChangeAnalyticsModule (upval), GameSettings (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
			local IsControlModeMatch = if GetFFlagEnableExplicitSettingsChangeAnalyticsModule() then GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch else nil
			
			if p1 == 1 then
				GameSettings.ControlMode = Enum.ControlMode.MouseLockSwitch
			else
				GameSettings.ControlMode = Enum.ControlMode.Classic
			end
			if GetFFlagEnableExplicitSettingsChangeAnalyticsModule() then
				reportSettingsChangeForAnalytics("shift_lock_enabled", IsControlModeMatch, GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch)
			end
			reportSettingsForAnalytics()
		end)
		
		local function setShiftLockSelectorVisible(Enabled) --[[ Line: 1586 | Recovered 6 calls inlined by the compiler ]]
			-- upvalues: LocalPlayer (upval), NewPage (upval)
			local DevEnableMouseLock = Enabled and LocalPlayer.DevEnableMouseLock
			
			if NewPage.ShiftLockMode then
				NewPage.ShiftLockMode.SelectorFrame.Visible = DevEnableMouseLock
				NewPage.ShiftLockMode:SetInteractable(DevEnableMouseLock)
			end
		end
		
		local function applyDevOverrideShiftLockSelector() --[[ Line: 1594 | Recovered 5 calls inlined by the compiler ]]
			-- upvalues: LocalPlayer (upval), NewPage (upval), setShiftLockSelectorVisible (copy)
			local NoDevEnableMouseLock = not LocalPlayer.DevEnableMouseLock
			
			if NewPage.ShiftLockOverrideText then
				NewPage.ShiftLockOverrideText.Visible = NoDevEnableMouseLock
				setShiftLockSelectorVisible(not NoDevEnableMouseLock)
			end
		end
		
		local function updateShiftLockVisibility() --[[ Line: 1602 | Recovered 3 calls inlined by the compiler ]]
			-- upvalues: UserInputService (upval), NewPage (upval), LocalPlayer (upval), setShiftLockSelectorVisible (copy), applyDevOverrideShiftLockSelector (copy)
			local KeyboardEnabled = UserInputService.MouseEnabled and UserInputService.KeyboardEnabled
			
			if NewPage.ShiftLockFrame then
				NewPage.ShiftLockFrame.Visible = KeyboardEnabled
			end
			applyDevOverrideShiftLockSelector()
		end
		
		
		
		updateShiftLockVisibility()
		UserInputService:GetPropertyChangedSignal("MouseEnabled"):Connect(function()
			-- upvalues: UserInputService (upval), NewPage (upval), LocalPlayer (upval), setShiftLockSelectorVisible (copy), applyDevOverrideShiftLockSelector (copy), updateShiftLockVisibility (copy)
			updateShiftLockVisibility()
		end)
		UserInputService:GetPropertyChangedSignal("KeyboardEnabled"):Connect(function()
			-- upvalues: UserInputService (upval), NewPage (upval), LocalPlayer (upval), setShiftLockSelectorVisible (copy), applyDevOverrideShiftLockSelector (copy), updateShiftLockVisibility (copy)
			updateShiftLockVisibility()
		end)
		
		function cameraModeIsUserChoice(): boolean
			-- upvalues: UserInputService (upval), LocalPlayer (upval)
			return if UserInputService.PreferredInput == Enum.PreferredInput.Touch then LocalPlayer.DevTouchCameraMode == Enum.DevTouchCameraMovementMode.UserChoice else LocalPlayer.DevComputerCameraMode == Enum.DevComputerCameraMovementMode.UserChoice
		end
		
		function setCameraModeVisible(Visible)
			-- upvalues: NewPage (upval)
			if NewPage.CameraMode then
				NewPage.CameraMode.SelectorFrame.Visible = Visible
				NewPage.CameraMode:SetInteractable(Visible)
				NewPage.CameraModeOverrideText.Visible = not Visible
			end
		end
		
		local PlayerScripts = CoreUtilityModule.waitForChildOfClass(LocalPlayer, "PlayerScripts")
		local Names = {}
		local T1 = {}
		
		local function updateCurrentCameraMovementIndex(p1): boolean
			-- upvalues: T1 (ref), Names (ref), UserInputService (upval), GetFFlagEnableExplicitSettingsChangeAnalyticsModule (upval), GameSettings (upval), reportSettingsChangeForAnalytics (upval)
			local ComputerCameraMovementMode = nil
			
			if not pcall(function()
				-- upvalues: ComputerCameraMovementMode (ref), T1 (upval), Names (upval), p1 (copy)
				ComputerCameraMovementMode = T1[Names[p1]]
			end) or ComputerCameraMovementMode == nil then
				return false
			end
			local Value = nil
			local IsNotValueMatch = nil
			
			if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
				if GetFFlagEnableExplicitSettingsChangeAnalyticsModule() then
					Value = GameSettings.TouchCameraMovementMode.Value
				end
				IsNotValueMatch = GameSettings.TouchCameraMovementMode.Value ~= ComputerCameraMovementMode
				GameSettings.TouchCameraMovementMode = ComputerCameraMovementMode
			else
				if GetFFlagEnableExplicitSettingsChangeAnalyticsModule() then
					Value = GameSettings.ComputerCameraMovementMode.Value
				end
				IsNotValueMatch = GameSettings.ComputerCameraMovementMode.Value ~= ComputerCameraMovementMode
				GameSettings.ComputerCameraMovementMode = ComputerCameraMovementMode
			end
			if GetFFlagEnableExplicitSettingsChangeAnalyticsModule() and IsNotValueMatch then
				reportSettingsChangeForAnalytics("camera_mode", Value, ComputerCameraMovementMode)
			end
			return IsNotValueMatch
		end
		
		local function updateCameraMovementModes()
			-- upvalues: PlayerScripts (copy), UserInputService (upval), Names (ref), T1 (ref), Config (upval), NewPage (upval), GameSettings (upval), updateCurrentCameraMovementIndex (copy)
			local RegisteredTouchCameraMovementModes = {}
			
			if PlayerScripts then
				local IsPreferredInputMatch = UserInputService.PreferredInput == Enum.PreferredInput.Touch
				RegisteredTouchCameraMovementModes = if IsPreferredInputMatch then PlayerScripts:GetRegisteredTouchCameraMovementModes() else PlayerScripts:GetRegisteredComputerCameraMovementModes()
			end
			Names = {}
			T1 = {}
			
			if #RegisteredTouchCameraMovementModes <= 0 then
				setCameraModeVisible(false)
				
				return
			end
			for i = 1, #RegisteredTouchCameraMovementModes do
				local RegisteredTouchCameraMovementMode = RegisteredTouchCameraMovementModes[i]
				local Name = RegisteredTouchCameraMovementMode.Name
				
				if Name == "Default" then
					local IsPreferredInputMatch = UserInputService.PreferredInput == Enum.PreferredInput.Touch
					Name = if IsPreferredInputMatch then Config.DEFAULT_FOLLOW else Config.DEFAULT_CLASSIC
				end
				Names[#Names + 1] = Name
				T1[Name] = RegisteredTouchCameraMovementMode.Value
			end
			if NewPage.CameraMode then
				NewPage.CameraMode:UpdateOptions(Names)
			end
			local IsPreferredInputMatch = UserInputService.PreferredInput == Enum.PreferredInput.Touch
			local Value = if IsPreferredInputMatch then GameSettings.TouchCameraMovementMode.Value else GameSettings.ComputerCameraMovementMode.Value
			
			if Value > -1 then
				if IsPreferredInputMatch or GameSettings.ComputerCameraMovementMode ~= Enum.ComputerCameraMovementMode.CameraToggle then
					Value += 1
				end
				updateCurrentCameraMovementIndex(Value)
				NewPage.CameraMode:SetSelectionIndex(Value)
			end
			setCameraModeVisible(cameraModeIsUserChoice())
		end
		
		NewPage.CameraModeFrame, NewPage.CameraModeLabel, NewPage.CameraMode = UtilityModule:AddNewRow(NewPage, "Camera Mode", "Selector", Names, 1)
		NewPage.CameraModeFrame.LayoutOrder = SettingsMenuLayoutOrder.CameraModeFrame
		T[NewPage.CameraMode] = true
		NewPage.CameraModeOverrideText = CreateFunction("TextLabel")({
			Name = "CameraDevOverrideLabel",
			Text = "Set by Developer",
			BackgroundTransparency = 1,
			Visible = false,
			ZIndex = 2,
			TextColor3 = Color3.new(1, 1, 1),
			Font = ThemeModule.font(Enum.Font.SourceSans, "GameSettings"),
			FontSize = ThemeModule.fontSize(Enum.FontSize.Size24, "GameSettings"),
			Size = UDim2.new(0.6, 0, 1, 0),
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, 0, 0.5, 0),
			TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Center,
			Parent = NewPage.CameraModeFrame
		})
		
		if PlayerScripts then
			PlayerScripts.TouchCameraMovementModeRegistered:connect(function(_)
				-- upvalues: UserInputService (upval), updateCameraMovementModes (copy)
				if UserInputService.TouchEnabled then
					updateCameraMovementModes()
				end
			end)
			PlayerScripts.ComputerCameraMovementModeRegistered:connect(function(_)
				-- upvalues: UserInputService (upval), updateCameraMovementModes (copy)
				if UserInputService.MouseEnabled then
					updateCameraMovementModes()
				end
			end)
		end
		UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function()
			-- upvalues: updateCameraMovementModes (copy)
			updateCameraMovementModes()
		end)
		local Flag = false
		NewPage.CameraMode.IndexChanged:connect(function(p1)
			-- upvalues: updateCurrentCameraMovementIndex (copy), Flag (ref), reportSettingsForAnalytics (upval)
			if updateCurrentCameraMovementIndex(p1) then
				if Flag then
					reportSettingsForAnalytics()
				end
				Flag = true
			end
		end)
		updateCameraMovementModes()
		local Flag1 = false
		
		local function createVROption()
			-- upvalues: Flag1 (ref), GameSettings (upval), NewPage (upval), UtilityModule (upval), SettingsMenuLayoutOrder (upval), reportSettingsChangeForAnalytics (upval)
			if not Flag1 then
				Flag1 = true
				local List = nil
				List = if GameSettings.VREnabled then { "On", "Off (restart pending)" } else { "On (restart pending)", "Off" }
				NewPage.VREnabledFrame, NewPage.VREnabledLabel, NewPage.VREnabledSelector = UtilityModule:AddNewRow(NewPage, "VR", "Selector", List, if GameSettings.VREnabled then 1 else 2)
				NewPage.VREnabledFrame.LayoutOrder = SettingsMenuLayoutOrder.VREnabledFrame
				NewPage.VREnabledSelector.IndexChanged:connect(function(p1)
					-- upvalues: GameSettings (upval), List (ref), reportSettingsChangeForAnalytics (upval)
					local Config = {
						On = { Name = "On", Value = 1 },
						Off = { Name = "Off", Value = 2 }
					}
					local IsValueMatch = p1 == Config.On.Value
					
					if GameSettings.VREnabled ~= IsValueMatch then
						GameSettings.VREnabled = IsValueMatch
						local Item = List[Config.On.Value]
						local Item1 = List[p1]
						
						if Item1 == List[Config.On.Value] then
							Item = List[Config.Off.Value]
						end
						reportSettingsChangeForAnalytics("vr_mode", Item, Item1)
					end
				end)
			end
		end
		
		local function onVREnabledChanged() --[[ Line: 1835 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: VRService (upval), GameSettings (upval), createVROption (copy)
			if VRService.VREnabled then
				GameSettings.HasEverUsedVR = true
				createVROption()
				
				return
			end
			if GameSettings.HasEverUsedVR then
				createVROption()
			end
		end
		
		if GetFFlagAlwaysShowVRToggleModule() and GetAppFeaturePoliciesFunction().getIsLinkedVRModeAvailable() then
			createVROption()
		else
			onVREnabledChanged()
			VRService:GetPropertyChangedSignal("VREnabled"):connect(onVREnabledChanged)
		end
		local RegisteredTouchMovementModes = {}
		local T2 = {}
		local T3 = {}
		local T4 = {}
		
		local function v349(_) end
		
		local function setMovementModeVisible(IsDevTouchMovementModeMatch) --[[ Line: 1864 | Recovered 3 calls inlined by the compiler ]]
			-- upvalues: NewPage (upval), RegisteredTouchMovementModes (ref)
			if NewPage.MovementMode then
				local Visible: boolean = IsDevTouchMovementModeMatch and #RegisteredTouchMovementModes > 0
				NewPage.MovementMode.SelectorFrame.Visible = Visible
				NewPage.MovementMode:SetInteractable(Visible)
				NewPage.MovementModeOverrideText.Visible = not Visible
			end
		end
		
		if TouchEnabled then
			local PlayerScripts1 = CoreUtilityModule.waitForChildOfClass(LocalPlayer, "PlayerScripts")
			
			local function getDisplayName(ClickToMove)
				-- upvalues: UserInputService (upval), RobloxTranslatorModule (upval), ConstantsModule (upval), Config2 (upval), FeatureSettingsHubTouchMovementModeClassicThumbstick (upval)
				local ClickToMove1 = ClickToMove
				
				if ClickToMove ~= "Default" then
					if ClickToMove == "KeyboardMouse" then
						ClickToMove1 = "Keyboard + Mouse"
						
						return ClickToMove1
					end
					if ClickToMove ~= "ClickToMove" then
						if ClickToMove == "DynamicThumbstick" then
							ClickToMove1 = "Dynamic Thumbstick"
							
							return ClickToMove1
						end
						if ClickToMove == "Thumbstick" then
							ClickToMove1 = FeatureSettingsHubTouchMovementModeClassicThumbstick
						end
						return ClickToMove1
					elseif UserInputService.PreferredInput == Enum.PreferredInput.Touch then
						return Config2.TAP_TO_MOVE
					else
						ClickToMove1 = Config2.CLICK_TO_MOVE
						
						return ClickToMove1
					end
				elseif UserInputService.PreferredInput == Enum.PreferredInput.Touch then
					return (RobloxTranslatorModule:FormatByKey(ConstantsModule.MovementModeDynamicThumbstickKey))
				else
					ClickToMove1 = Config2.DEFAULT_KEYBOARD
					
					return ClickToMove1
				end
			end
			
			NewPage.MovementModeFrame, NewPage.MovementModeLabel, NewPage.MovementMode = UtilityModule:AddNewRow(NewPage, "Movement Mode", "Selector", {}, 1)
			NewPage.MovementModeFrame.LayoutOrder = SettingsMenuLayoutOrder.MovementModeFrame
			T[NewPage.MovementMode] = true
			NewPage.MovementModeOverrideText = CreateFunction("TextLabel")({
				Name = "MovementDevOverrideLabel",
				Text = "Set by Developer",
				BackgroundTransparency = 1,
				Visible = false,
				ZIndex = 2,
				TextColor3 = Color3.new(1, 1, 1),
				Font = ThemeModule.font(Enum.Font.SourceSans, "GameSettings"),
				FontSize = ThemeModule.fontSize(Enum.FontSize.Size24, "GameSettings"),
				Size = UDim2.new(0.6, 0, 1, 0),
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, 0, 0.5, 0),
				TextXAlignment = Enum.TextXAlignment.Center,
				TextYAlignment = Enum.TextYAlignment.Center,
				Parent = NewPage.MovementModeFrame
			})
			
			local function setMovementMode(TouchMovementMode)
				-- upvalues: GetFFlagEnableExplicitSettingsChangeAnalyticsModule (upval), GameSettings (upval), reportSettingsChangeForAnalytics (upval)
				local ComputerMovementMode = nil
				
				if TouchMovementMode.EnumType == Enum.TouchMovementMode then
					if GetFFlagEnableExplicitSettingsChangeAnalyticsModule() then
						ComputerMovementMode = GameSettings.TouchMovementMode
					end
					GameSettings.TouchMovementMode = TouchMovementMode
				else
					if GetFFlagEnableExplicitSettingsChangeAnalyticsModule() then
						ComputerMovementMode = GameSettings.ComputerMovementMode
					end
					GameSettings.ComputerMovementMode = TouchMovementMode
				end
				if GetFFlagEnableExplicitSettingsChangeAnalyticsModule() then
					reportSettingsChangeForAnalytics("movement_mode", ComputerMovementMode, TouchMovementMode)
				end
			end
			
			v349 = function(p1)
				-- upvalues: LocalPlayer (upval), NewPage (upval), RegisteredTouchMovementModes (ref), setMovementModeVisible (copy)
				local IsDevTouchMovementModeMatch: boolean = if p1 then LocalPlayer.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice else LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.UserChoice
				setMovementModeVisible(IsDevTouchMovementModeMatch)
				if NewPage.MovementModeOverrideText then
					NewPage.MovementModeOverrideText.Visible = not IsDevTouchMovementModeMatch
				end
			end
			
			local function updateMovementModes()
				-- upvalues: UserInputService (upval), PlayerScripts1 (copy), RegisteredTouchMovementModes (ref), T2 (ref), T3 (ref), T4 (ref), NewPage (upval), RobloxTranslatorModule (upval), ConstantsModule (upval), Config2 (upval), FeatureSettingsHubTouchMovementModeClassicThumbstick (upval), GameSettings (upval), setMovementMode (copy), v349 (ref)
				local IsPreferredInputMatch = UserInputService.PreferredInput == Enum.PreferredInput.Touch
				
				if PlayerScripts1 then
					RegisteredTouchMovementModes = if IsPreferredInputMatch then PlayerScripts1:GetRegisteredTouchMovementModes() else PlayerScripts1:GetRegisteredComputerMovementModes()
				end
				T2 = {}
				T3 = {}
				T4 = {}
				
				if #RegisteredTouchMovementModes > 0 then
					if NewPage.MovementMode then
						local Visible = #RegisteredTouchMovementModes > 0
						NewPage.MovementMode.SelectorFrame.Visible = Visible
						NewPage.MovementMode:SetInteractable(Visible)
						NewPage.MovementModeOverrideText.Visible = not Visible
					end
					for i, RegisteredTouchMovementMode in RegisteredTouchMovementModes do
						T3[i] = RegisteredTouchMovementMode
						local FormatByKeyResults = T4
						local Name = RegisteredTouchMovementMode.Name
						local FormatByKeyResult = Name
						
						if Name == "Default" then
							local IsPreferredInputMatch1 = UserInputService.PreferredInput == Enum.PreferredInput.Touch
							FormatByKeyResult = if IsPreferredInputMatch1 then RobloxTranslatorModule:FormatByKey(ConstantsModule.MovementModeDynamicThumbstickKey) else Config2.DEFAULT_KEYBOARD
						elseif Name == "KeyboardMouse" then
							FormatByKeyResult = "Keyboard + Mouse"
						elseif Name == "ClickToMove" then
							local IsPreferredInputMatch2 = UserInputService.PreferredInput == Enum.PreferredInput.Touch
							FormatByKeyResult = if IsPreferredInputMatch2 then Config2.TAP_TO_MOVE else Config2.CLICK_TO_MOVE
						elseif Name == "DynamicThumbstick" then
							FormatByKeyResult = "Dynamic Thumbstick"
						elseif Name == "Thumbstick" then
							FormatByKeyResult = FeatureSettingsHubTouchMovementModeClassicThumbstick
						end
						FormatByKeyResults[i] = FormatByKeyResult
						T2[RegisteredTouchMovementMode] = i
					end
					if NewPage.MovementMode then
						NewPage.MovementMode:UpdateOptions(T4)
					end
					local TouchMovementMode = if IsPreferredInputMatch then GameSettings.TouchMovementMode else GameSettings.ComputerMovementMode
					
					if TouchMovementMode then
						setMovementMode(TouchMovementMode)
						NewPage.MovementMode:SetSelectionIndex(T2[TouchMovementMode])
					end
					v349(IsPreferredInputMatch)
				elseif NewPage.MovementMode then
					NewPage.MovementMode.SelectorFrame.Visible = false
					NewPage.MovementMode:SetInteractable(false)
					NewPage.MovementModeOverrideText.Visible = true
				end
			end
			
			updateMovementModes()
			
			if PlayerScripts1 then
				PlayerScripts1.TouchMovementModeRegistered:connect(function(_)
					-- upvalues: UserInputService (upval), updateMovementModes (copy)
					if UserInputService.TouchEnabled then
						updateMovementModes()
					end
				end)
				PlayerScripts1.ComputerMovementModeRegistered:connect(function(_)
					-- upvalues: UserInputService (upval), updateMovementModes (copy)
					if UserInputService.MouseEnabled then
						updateMovementModes()
					end
				end)
			end
			UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function()
				-- upvalues: updateMovementModes (copy)
				updateMovementModes()
			end)
			NewPage.MovementMode.IndexChanged:connect(function(p1)
				-- upvalues: setMovementMode (copy), T3 (ref), reportSettingsForAnalytics (upval)
				setMovementMode(T3[p1])
				reportSettingsForAnalytics()
			end)
		end
		local IsPreferredInputMatch = UserInputService.PreferredInput == Enum.PreferredInput.Touch
		
		if if IsPreferredInputMatch then LocalPlayer.DevTouchCameraMode == Enum.DevTouchCameraMovementMode.UserChoice else LocalPlayer.DevComputerCameraMode == Enum.DevComputerCameraMovementMode.UserChoice then
			NewPage.CameraModeOverrideText.Visible = false
			setCameraModeVisible(true)
		else
			NewPage.CameraModeOverrideText.Visible = true
			setCameraModeVisible(false)
		end
		local IsDevTouchMovementModeMatch: boolean = if IsPreferredInputMatch then LocalPlayer.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice else LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.UserChoice
		
		if NewPage.MovementModeOverrideText then
			if IsDevTouchMovementModeMatch then
				NewPage.MovementModeOverrideText.Visible = false
				
				if NewPage.MovementMode then
					local Visible = #RegisteredTouchMovementModes > 0
					NewPage.MovementMode.SelectorFrame.Visible = Visible
					NewPage.MovementMode:SetInteractable(Visible)
					NewPage.MovementModeOverrideText.Visible = not Visible
				end
			else
				NewPage.MovementModeOverrideText.Visible = true
				
				if NewPage.MovementMode then
					NewPage.MovementMode.SelectorFrame.Visible = false
					NewPage.MovementMode:SetInteractable(false)
					NewPage.MovementModeOverrideText.Visible = true
				end
			end
		end
		applyDevOverrideShiftLockSelector()
		local function updateUserSettingsMenu(p1)
			-- upvalues: LocalPlayer (upval), NewPage (upval), v349 (ref), RegisteredTouchMovementModes (ref), setMovementModeVisible (copy)
			if p1 == "DevEnableMouseLock" then
				local NoDevEnableMouseLock = not LocalPlayer.DevEnableMouseLock
				
				if NewPage.ShiftLockOverrideText then
					NewPage.ShiftLockOverrideText.Visible = NoDevEnableMouseLock
					local DevEnableMouseLock = not NoDevEnableMouseLock and LocalPlayer.DevEnableMouseLock
					
					if NewPage.ShiftLockMode then
						NewPage.ShiftLockMode.SelectorFrame.Visible = DevEnableMouseLock
						NewPage.ShiftLockMode:SetInteractable(DevEnableMouseLock)
					end
				end
			else
				if p1 == "DevComputerCameraMode" then
					local IsDevComputerCameraModeMatch = LocalPlayer.DevComputerCameraMode == Enum.DevComputerCameraMovementMode.UserChoice
					setCameraModeVisible(IsDevComputerCameraModeMatch)
					NewPage.CameraModeOverrideText.Visible = not IsDevComputerCameraModeMatch
					
					return
				end
				if p1 == "DevComputerMovementMode" then
					if v349 ~= nil then
						v349(false)
						
						return
					end
					local IsDevComputerMovementModeMatch = LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.UserChoice
					setMovementModeVisible(IsDevComputerMovementModeMatch)
					if NewPage.MovementModeOverrideText then
						NewPage.MovementModeOverrideText.Visible = not IsDevComputerMovementModeMatch
					end
				elseif p1 == "DevTouchMovementMode" then
					if v349 ~= nil then
						v349(true)
						
						return
					end
					local IsDevTouchMovementModeMatch = LocalPlayer.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice
					setMovementModeVisible(IsDevTouchMovementModeMatch)
					if NewPage.MovementModeOverrideText then
						NewPage.MovementModeOverrideText.Visible = not IsDevTouchMovementModeMatch
					end
				elseif p1 == "DevTouchCameraMode" then
					local IsDevTouchCameraModeMatch = LocalPlayer.DevTouchCameraMode == Enum.DevTouchCameraMovementMode.UserChoice
					setCameraModeVisible(IsDevTouchCameraModeMatch)
					NewPage.CameraModeOverrideText.Visible = not IsDevTouchCameraModeMatch
				end
			end
		end
		
		LocalPlayer.Changed:connect(function(p1)
			-- upvalues: Set1 (upval), updateUserSettingsMenu (copy), Set (upval)
			if Set1[p1] then
				updateUserSettingsMenu(p1)
			end
			if Set[p1] then
				updateUserSettingsMenu(p1)
			end
		end)
	end
	
	local function createFeedbackModeOptions()
		-- upvalues: Url (upval), HttpService (upval), FeedbackEntryPointImprovedStrictnessCheck (upval), NewPage (copy), SafetyService (upval), ExperienceStateCaptureService (upval), reportSettingsChangeForAnalytics (upval), FeedbackEntryPointButtonSizeAdjustment2 (upval), UtilityModule (upval), CoreScriptsFeedbackEntryPointButtonText (upval), RobloxTranslatorModule (upval), SettingsMenuLayoutOrder (upval), DisableFeedbackSoothsayerCheck (upval), NewResult1 (upval)
		local Text = Url.ROLES_URL .. "v1/users/authenticated/roles"
		local RequestInternalResult = HttpService:RequestInternal({ Method = "GET", Url = Text })
		
		local function rolesCheckCallback(Enabled)
			-- upvalues: FeedbackEntryPointImprovedStrictnessCheck (upval), NewPage (upval), SafetyService (upval), ExperienceStateCaptureService (upval), reportSettingsChangeForAnalytics (upval), FeedbackEntryPointButtonSizeAdjustment2 (upval), UtilityModule (upval), CoreScriptsFeedbackEntryPointButtonText (upval), RobloxTranslatorModule (upval), SettingsMenuLayoutOrder (upval)
			if Enabled then
				if not FeedbackEntryPointImprovedStrictnessCheck and game:GetEngineFeature("ExperienceStateCaptureMinMemEnabled") and not NewPage.FeedbackEntryPointEnabled then return end
				local function onToggleFeedbackMode()
					-- upvalues: FeedbackEntryPointImprovedStrictnessCheck (upval), NewPage (upval), SafetyService (upval), ExperienceStateCaptureService (upval), reportSettingsChangeForAnalytics (upval)
					if FeedbackEntryPointImprovedStrictnessCheck and game:GetEngineFeature("ExperienceStateCaptureMinMemEnabled") and not NewPage.FeedbackEntryPointEnabled then return end
					NewPage.HubRef:PopMenu(false, true)
					
					if game:GetEngineFeature("SafetyServiceCaptureModeReportProp") then
						SafetyService.IsCaptureModeForReport = false
					end
					if ExperienceStateCaptureService ~= nil then
						ExperienceStateCaptureService:ToggleCaptureMode()
					end
					reportSettingsChangeForAnalytics("translation_feedback", "", "pressed")
				end
				local ToggleFeedbackModeButton = nil
				local ToggleFeedbackModeButton2 = nil
				
				if FeedbackEntryPointButtonSizeAdjustment2 then
					ToggleFeedbackModeButton, ToggleFeedbackModeButton2 = UtilityModule:MakeStyledButton("toggleFeedbackModeButton", CoreScriptsFeedbackEntryPointButtonText, UDim2.new(1, 0, 1, -20), onToggleFeedbackMode, NewPage)
					ToggleFeedbackModeButton.Size = UDim2.new(0.6, 0, 0, 40)
					ToggleFeedbackModeButton.Position = UDim2.new(0.4, 0, 0.5, 0)
					ToggleFeedbackModeButton.AnchorPoint = Vector2.new(0, 0.5)
				else
					ToggleFeedbackModeButton, ToggleFeedbackModeButton2 = UtilityModule:MakeStyledButton("toggleFeedbackModeButton", CoreScriptsFeedbackEntryPointButtonText, UDim2.new(0, 300, 1, -20), onToggleFeedbackMode, NewPage)
					ToggleFeedbackModeButton.Size = UDim2.new(0, 300, 0, 30)
					ToggleFeedbackModeButton.Position = UDim2.new(0.4, 0, 0.5, 0)
					ToggleFeedbackModeButton.AnchorPoint = Vector2.new(0, 0.5)
				end
				ToggleFeedbackModeButton.ZIndex = 2
				ToggleFeedbackModeButton.Selectable = true
				ToggleFeedbackModeButton2.ZIndex = 2
				
				if game:GetEngineFeature("ExperienceStateCaptureMinMemEnabled") then
					NewPage.toggleFeedbackModeButton = ToggleFeedbackModeButton
					NewPage.toggleFeedbackModeText = ToggleFeedbackModeButton2
				end
				if FeedbackEntryPointButtonSizeAdjustment2 then
					UtilityModule:AddNewRowObject(NewPage, RobloxTranslatorModule:FormatByKey("CoreScripts.Feedback.EntryPoint.OptionText"), ToggleFeedbackModeButton, nil, true).LayoutOrder = SettingsMenuLayoutOrder.FeedbackModeButton
					
					return
				end
				UtilityModule:AddNewRowObject(NewPage, RobloxTranslatorModule:FormatByKey("CoreScripts.Feedback.EntryPoint.OptionText"), ToggleFeedbackModeButton).LayoutOrder = SettingsMenuLayoutOrder.FeedbackModeButton
			end
		end
		
		if DisableFeedbackSoothsayerCheck then
			rolesCheckCallback(true)
		else
			RequestInternalResult:Start(function(p1, p2)
				-- upvalues: HttpService (upval), NewResult1 (upval), Text (copy), rolesCheckCallback (copy)
				local Flag = false
				local Enabled = false
				local Str = nil
				
				if p1 then
					if p2.StatusCode == 401 then
						Str = "Roles Api Request: Unauthorized"
					elseif p2.StatusCode < 200 or p2.StatusCode >= 400 then
						Str = "Roles Api Status code: " .. p2.StatusCode
					else
						Enabled, Str = pcall(function()
							-- upvalues: HttpService (upval), p2 (copy), Flag (ref)
							for _, Role in pairs(HttpService:JSONDecode(p2.Body).roles) do
								if Role == "Soothsayer" then
									Flag = true
								end
							end
						end)
					end
				else
					Str = "Roles Api Request: Connection error"
				end
				if not Enabled then
					NewResult1:warning("Feedback Mode initialization api call failed with url: " .. Text .. " and with error message: " .. Str)
				end
				rolesCheckCallback(Flag)
			end)
		end
	end
	
	local function createTranslationOptions()
		-- upvalues: Players (upval), Url (upval), HttpService (upval), NewResult1 (upval), NewPage (copy), UtilityModule (upval), RobloxTranslatorModule (upval), FeatureSettingsHubLanguageSelectionUnavailable (upval), SettingsMenuLayoutOrder (upval), LocalPlayer (upval), reportSettingsChangeForAnalytics (upval), RunService (upval)
		local v2 = 1
		local v3 = 1
		local Flag = false
		local LanguageCode = nil
		local LocaleCode = nil
		local LocaleId = Players.LocalPlayer.LocaleId
		local LanguageCode1 = nil
		local v4 = nil
		local LanguageCodes = {}
		local LanguageCodes1 = {}
		local T = {}
		local LanguageCodes2 = {}
		local List = {}
		local Text = Url.LOCALE_URL .. string.format("v1/locales?displayValueLocale=%s", Players.LocalPlayer.LocaleId:gsub("-", "_"))
		local RequestInternalResult = HttpService:RequestInternal({ Method = "GET", Url = Text })
		local Text1 = Url.GAME_INTERNATIONALIZATION_URL .. string.format("v1/source-language/games/%d", game.GameId)
		local RequestInternalResult1 = HttpService:RequestInternal({ Method = "GET", Url = Text1 })
		local Text2 = Url.GAME_INTERNATIONALIZATION_URL .. string.format("v1/supported-languages/games/%d/in-experience-language-selection", game.GameId)
		local RequestInternalResult2 = HttpService:RequestInternal({ Method = "GET", Url = Text2 })
		local Text3 = Url.GAME_INTERNATIONALIZATION_URL .. string.format("v1/user-localization-settings/universe/%d", game.GameId)
		local RequestInternalResult3 = HttpService:RequestInternal({ Method = "GET", Url = Text3 })
		
		local function userExperienceLanguageSettingsCallback(Enabled1, Text: string)
			-- upvalues: NewResult1 (upval), NewPage (upval), UtilityModule (upval), RobloxTranslatorModule (upval), FeatureSettingsHubLanguageSelectionUnavailable (upval), SettingsMenuLayoutOrder (upval), List (copy), T (copy), LanguageCode (ref), LanguageCodes (copy), v4 (ref), LanguageCodes1 (copy), v2 (ref), v3 (ref), LocalPlayer (upval), LocaleCode (ref), reportSettingsChangeForAnalytics (upval), Url (upval), HttpService (upval), Flag (ref), RunService (upval)
			if Enabled1 then
				local Enabled = false
				table.insert(List, T[LanguageCode].languageName .. " (Original)")
				
				for i, LanguageCode1 in pairs(LanguageCodes) do
					if LanguageCode1 == v4 then
						Enabled = true
					end
					if LanguageCode1 ~= LanguageCode then
						table.insert(List, T[LanguageCode1].languageName)
					end
				end
				if Enabled == true then
					for i, Value in pairs(List) do
						if i ~= 1 and LanguageCodes1[Value] == v4 then
							v2 = i
							v3 = i
						end
					end
				end
				NewPage.LanguageSelectorFrame, NewPage.LanguageSelectorLabel, NewPage.LanguageSelectorMode = UtilityModule:AddNewRow(NewPage, RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"), "DropDown", List, v2)
				NewPage.LanguageSelectorFrame.LayoutOrder = SettingsMenuLayoutOrder.LanguageSelectorFrame
				
				if v2 == 1 then
					LocalPlayer:SetExperienceSettingsLocaleId(LocaleCode)
				else
					LocalPlayer:SetExperienceSettingsLocaleId(T[LanguageCodes1[List[v2]]].localeCode)
				end
				NewPage.LanguageSelectorMode.CurrentLanguage = NewPage.LanguageSelectorMode.DropDownFrame.DropDownFrameTextLabel.Text
				NewPage.LanguageSelectorMode.IndexChanged:connect(function(p1)
					-- upvalues: NewPage (upval), T (upval), LanguageCode (upval), LanguageCodes1 (upval), List (upval), reportSettingsChangeForAnalytics (upval), Url (upval), HttpService (upval), v3 (upval), LocalPlayer (upval), LocaleCode (upval), NewResult1 (upval), Flag (upval), RunService (upval)
					NewPage.LanguageSelectorMode:SetInteractable(false)
					local Id = if p1 == 1 then T[LanguageCode].id else T[LanguageCodes1[List[p1]]].id
					local CurrentLanguage = NewPage.LanguageSelectorMode.CurrentLanguage
					local Item = List[p1]
					
					if CurrentLanguage ~= Item then
						NewPage.LanguageSelectorMode.CurrentLanguage = Item
						reportSettingsChangeForAnalytics("experience_language", CurrentLanguage, Item)
					end
					local Text = Url.GAME_INTERNATIONALIZATION_URL .. string.format("v1/user-localization-settings/universe/%d", game.GameId)
					local RequestInternalResult = HttpService:RequestInternal({
						Method = "POST",
						Url = Text,
						Headers = { ["Content-Type"] = "application/json" },
						Body = HttpService:JSONEncode({
							settingValue = { settingType = "LanguageFamily", settingTargetId = Id }
						})
					})
					
					local function callback(Enabled, Text)
						-- upvalues: v3 (upval), p1 (copy), LocalPlayer (upval), LocaleCode (upval), LanguageCodes1 (upval), List (upval), T (upval), NewResult1 (upval), Flag (upval), NewPage (upval)
						if Enabled then
							v3 = p1
							
							if p1 == 1 then
								LocalPlayer:SetExperienceSettingsLocaleId(LocaleCode)
							else
								LocalPlayer:SetExperienceSettingsLocaleId(T[LanguageCodes1[List[p1]]].localeCode)
							end
						else
							NewResult1:warning("Request to update user experience language status failed, keeping language toggle disabled for the remainder of the session. Error: " .. Text)
							Flag = true
							NewPage.LanguageSelectorMode:SetSelectionIndex(v3)
						end
						NewPage.LanguageSelectorMode:SetInteractable(true)
					end
					
					if RunService:IsStudio() then
						v3 = p1
						
						if p1 == 1 then
							LocalPlayer:SetExperienceSettingsLocaleId(LocaleCode)
						else
							LocalPlayer:SetExperienceSettingsLocaleId(T[LanguageCodes1[List[p1]]].localeCode)
						end
						NewPage.LanguageSelectorMode:SetInteractable(true)
					else
						if not Flag then
							RequestInternalResult:Start(function(p2, p3)
								-- upvalues: NewResult1 (upval), Text (copy), callback (copy)
								local Flag = false
								local v5: string? = nil
								
								if p2 then
									if p3.StatusCode == 401 then
										v5 = "User Experience Language Settings Update Request: Unauthorized"
									elseif p3.StatusCode < 200 or p3.StatusCode >= 400 then
										v5 = "User Experience Language Settings Update Request Status Code: " .. p3.StatusCode
									else
										NewResult1:info("User Experience Language Settings Update Request succeeded with code: " .. p3.StatusCode)
										Flag = true
									end
								else
									v5 = "User Experience Language Settings Update Request: Connection error"
								end
								if not Flag then
									NewResult1:warning("GameSettings language selector toggle: Failed to update user experience language status from GameInternationalization API for " .. Text .. " with error message: " .. v5)
								end
								callback(Flag, v5)
							end)
							
							return
						end
						Flag = false
						v3 = p1
						
						if p1 == 1 then
							LocalPlayer:SetExperienceSettingsLocaleId(LocaleCode)
						else
							LocalPlayer:SetExperienceSettingsLocaleId(T[LanguageCodes1[List[p1]]].localeCode)
						end
						NewPage.LanguageSelectorMode:SetInteractable(true)
					end
				end)
			else
				if Text == nil then
					Text = "Execution path did not set earliest error to non-nil value."
				end
				NewResult1:warning("GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: " .. Text)
				NewPage.LanguageSelectorFrame, NewPage.LanguageSelectorLabel, NewPage.LanguageSelectorMode = UtilityModule:AddNewRow(NewPage, RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"), "DropDown", { FeatureSettingsHubLanguageSelectionUnavailable }, 1)
				NewPage.LanguageSelectorMode:SetInteractable(false)
				NewPage.LanguageSelectorFrame.LayoutOrder = SettingsMenuLayoutOrder.LanguageSelectorFrame
			end
		end
		
		local function experienceSupportedLanguagesCallback(p1, p2)
			-- upvalues: RequestInternalResult3 (copy), HttpService (upval), v4 (ref), LanguageCode1 (ref), LanguageCode (ref), LanguageCodes2 (copy), NewResult1 (upval), Text3 (copy), userExperienceLanguageSettingsCallback (copy), NewPage (upval), UtilityModule (upval), RobloxTranslatorModule (upval), FeatureSettingsHubLanguageSelectionUnavailable (upval), SettingsMenuLayoutOrder (upval)
			if p1 then
				RequestInternalResult3:Start(function(p3, p4)
					-- upvalues: HttpService (upval), v4 (upval), LanguageCode1 (upval), LanguageCode (upval), LanguageCodes2 (upval), NewResult1 (upval), Text3 (upval), userExperienceLanguageSettingsCallback (upval)
					local Enabled = false
					local Str = nil
					
					if p3 then
						if p4.StatusCode == 401 then
							Str = "User Experience Language Setting Request: Unauthorized"
						elseif p4.StatusCode < 200 or p4.StatusCode >= 400 then
							Str = "User Experience Language Setting Request Status code: " .. p4.StatusCode
						else
							Enabled, Str = pcall(function()
								-- upvalues: HttpService (upval), p4 (copy), v4 (upval), LanguageCode1 (upval), LanguageCode (upval), LanguageCodes2 (upval)
								local UserUniverseLocalizationSettingValue = HttpService:JSONDecode(p4.Body).userUniverseLocalizationSettingValue
								
								if UserUniverseLocalizationSettingValue == nil then
									v4 = LanguageCode1
									
									return
								end
								if UserUniverseLocalizationSettingValue.settingType == "SourceOrTranslation" then
									v4 = if UserUniverseLocalizationSettingValue.settingTargetId == 1 then LanguageCode else LanguageCode1
								end
								if UserUniverseLocalizationSettingValue.settingType == "LanguageFamily" then
									if LanguageCodes2[UserUniverseLocalizationSettingValue.settingTargetId] == nil then
										v4 = LanguageCode1
										
										return
									end
									v4 = LanguageCodes2[UserUniverseLocalizationSettingValue.settingTargetId]
								end
							end)
						end
					else
						Str = "User Experience Language Setting Request: Connection error"
					end
					if not Enabled then
						NewResult1:warning("GameSettings language selector initialization: Failed to get response from GameInternationalization API for " .. Text3 .. " with error message: " .. Str)
					end
					userExperienceLanguageSettingsCallback(Enabled, Str)
				end)
				
				return
			end
			local Str: string = p2
			
			if Str == nil then
				Str = "Execution path did not set earliest error to non-nil value."
			end
			NewResult1:warning("GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: " .. Str)
			NewPage.LanguageSelectorFrame, NewPage.LanguageSelectorLabel, NewPage.LanguageSelectorMode = UtilityModule:AddNewRow(NewPage, RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"), "DropDown", { FeatureSettingsHubLanguageSelectionUnavailable }, 1)
			NewPage.LanguageSelectorMode:SetInteractable(false)
			NewPage.LanguageSelectorFrame.LayoutOrder = SettingsMenuLayoutOrder.LanguageSelectorFrame
		end
		
		local function experienceSourceLanguageCallback(p1, p2) --[[ Line: 2578 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: RequestInternalResult2 (copy), HttpService (upval), LanguageCodes (copy), NewResult1 (upval), Text2 (copy), RequestInternalResult3 (copy), v4 (ref), LanguageCode1 (ref), LanguageCode (ref), LanguageCodes2 (copy), Text3 (copy), userExperienceLanguageSettingsCallback (copy), NewPage (upval), UtilityModule (upval), RobloxTranslatorModule (upval), FeatureSettingsHubLanguageSelectionUnavailable (upval), SettingsMenuLayoutOrder (upval)
			if p1 then
				RequestInternalResult2:Start(function(p3, p4)
					-- upvalues: HttpService (upval), LanguageCodes (upval), NewResult1 (upval), Text2 (upval), p2 (ref), p1 (copy), RequestInternalResult3 (upval), v4 (upval), LanguageCode1 (upval), LanguageCode (upval), LanguageCodes2 (upval), Text3 (upval), userExperienceLanguageSettingsCallback (upval), NewPage (upval), UtilityModule (upval), RobloxTranslatorModule (upval), FeatureSettingsHubLanguageSelectionUnavailable (upval), SettingsMenuLayoutOrder (upval)
					local Enabled = false
					local Str = nil
					
					if p3 then
						if p4.StatusCode == 401 then
							Str = "Experience Supported Language Request: Unauthorized"
						elseif p4.StatusCode < 200 or p4.StatusCode >= 400 then
							Str = "Experience Supported Language Request Status code: " .. p4.StatusCode
						else
							Enabled, Str = pcall(function()
								-- upvalues: HttpService (upval), p4 (copy), LanguageCodes (upval)
								for i, Entry in pairs(HttpService:JSONDecode(p4.Body).data) do
									LanguageCodes[i] = Entry.languageCode
								end
							end)
						end
					else
						Str = "Experience Supported Language Request: Connection error"
					end
					if not Enabled then
						NewResult1:warning("GameSettings language selector initialization: Failed to get response from Localization API for " .. Text2 .. " with error message: " .. Str)
					end
					if p2 == nil then
						p2 = Str
					end
					local Str1: string = p2
					
					if Enabled and p1 then
						RequestInternalResult3:Start(function(p5, p6)
							-- upvalues: HttpService (upval), v4 (upval), LanguageCode1 (upval), LanguageCode (upval), LanguageCodes2 (upval), NewResult1 (upval), Text3 (upval), userExperienceLanguageSettingsCallback (upval)
							local Enabled = false
							local Str = nil
							
							if p5 then
								if p6.StatusCode == 401 then
									Str = "User Experience Language Setting Request: Unauthorized"
								elseif p6.StatusCode < 200 or p6.StatusCode >= 400 then
									Str = "User Experience Language Setting Request Status code: " .. p6.StatusCode
								else
									Enabled, Str = pcall(function()
										-- upvalues: HttpService (upval), p6 (copy), v4 (upval), LanguageCode1 (upval), LanguageCode (upval), LanguageCodes2 (upval)
										local UserUniverseLocalizationSettingValue = HttpService:JSONDecode(p6.Body).userUniverseLocalizationSettingValue
										
										if UserUniverseLocalizationSettingValue == nil then
											v4 = LanguageCode1
											
											return
										end
										if UserUniverseLocalizationSettingValue.settingType == "SourceOrTranslation" then
											v4 = if UserUniverseLocalizationSettingValue.settingTargetId == 1 then LanguageCode else LanguageCode1
										end
										if UserUniverseLocalizationSettingValue.settingType == "LanguageFamily" then
											if LanguageCodes2[UserUniverseLocalizationSettingValue.settingTargetId] == nil then
												v4 = LanguageCode1
												
												return
											end
											v4 = LanguageCodes2[UserUniverseLocalizationSettingValue.settingTargetId]
										end
									end)
								end
							else
								Str = "User Experience Language Setting Request: Connection error"
							end
							if not Enabled then
								NewResult1:warning("GameSettings language selector initialization: Failed to get response from GameInternationalization API for " .. Text3 .. " with error message: " .. Str)
							end
							userExperienceLanguageSettingsCallback(Enabled, Str)
						end)
						
						return
					end
					local Str2: string = Str1
					
					if Str2 == nil then
						Str2 = "Execution path did not set earliest error to non-nil value."
					end
					NewResult1:warning("GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: " .. Str2)
					NewPage.LanguageSelectorFrame, NewPage.LanguageSelectorLabel, NewPage.LanguageSelectorMode = UtilityModule:AddNewRow(NewPage, RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"), "DropDown", { FeatureSettingsHubLanguageSelectionUnavailable }, 1)
					NewPage.LanguageSelectorMode:SetInteractable(false)
					NewPage.LanguageSelectorFrame.LayoutOrder = SettingsMenuLayoutOrder.LanguageSelectorFrame
				end)
			else
				local Str: string = p2
				
				if Str == nil then
					Str = "Execution path did not set earliest error to non-nil value."
				end
				NewResult1:warning("GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: " .. Str)
				NewPage.LanguageSelectorFrame, NewPage.LanguageSelectorLabel, NewPage.LanguageSelectorMode = UtilityModule:AddNewRow(NewPage, RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"), "DropDown", { FeatureSettingsHubLanguageSelectionUnavailable }, 1)
				NewPage.LanguageSelectorMode:SetInteractable(false)
				NewPage.LanguageSelectorFrame.LayoutOrder = SettingsMenuLayoutOrder.LanguageSelectorFrame
			end
		end
		
		local function localeCodeToLanguageCodeMappingCallback(p3, p4)
			-- upvalues: RequestInternalResult1 (copy), HttpService (upval), LanguageCode (ref), LocaleCode (ref), T (copy), NewResult1 (upval), Text1 (copy), RequestInternalResult2 (copy), LanguageCodes (copy), Text2 (copy), RequestInternalResult3 (copy), v4 (ref), LanguageCode1 (ref), LanguageCodes2 (copy), Text3 (copy), userExperienceLanguageSettingsCallback (copy), NewPage (upval), UtilityModule (upval), RobloxTranslatorModule (upval), FeatureSettingsHubLanguageSelectionUnavailable (upval), SettingsMenuLayoutOrder (upval), experienceSourceLanguageCallback (copy)
			if p3 then
				RequestInternalResult1:Start(function(p5, p6)
					-- upvalues: HttpService (upval), LanguageCode (upval), LocaleCode (upval), T (upval), NewResult1 (upval), Text1 (upval), p4 (ref), p3 (copy), RequestInternalResult2 (upval), LanguageCodes (upval), Text2 (upval), RequestInternalResult3 (upval), v4 (upval), LanguageCode1 (upval), LanguageCodes2 (upval), Text3 (upval), userExperienceLanguageSettingsCallback (upval), NewPage (upval), UtilityModule (upval), RobloxTranslatorModule (upval), FeatureSettingsHubLanguageSelectionUnavailable (upval), SettingsMenuLayoutOrder (upval), experienceSourceLanguageCallback (upval)
					local Enabled = false
					local Str = nil
					
					if p5 then
						if p6.StatusCode == 401 then
							Str = "Experience Source Language Request: Unauthorized"
						elseif p6.StatusCode < 200 or p6.StatusCode >= 400 then
							Str = "Experience Source Language Status code: " .. p6.StatusCode
						else
							Enabled, Str = pcall(function()
								-- upvalues: HttpService (upval), p6 (copy), LanguageCode (upval), LocaleCode (upval), T (upval)
								LanguageCode = HttpService:JSONDecode(p6.Body).languageCode
								LocaleCode = T[LanguageCode].localeCode
							end)
						end
					else
						Str = "Experience Source Language Request: Connection error"
					end
					if not Enabled then
						NewResult1:warning("GameSettings language selector initialization: Failed to get response from GameInternationalization API for " .. Text1 .. " with error message: " .. Str)
					end
					if p4 == nil then
						p4 = Str
					end
					local v5 = Enabled and p3
					local Str1: string = p4
					experienceSourceLanguageCallback(v5, Str1)
				end)
			else
				local Str: string = p4
				
				if Str == nil then
					Str = "Execution path did not set earliest error to non-nil value."
				end
				NewResult1:warning("GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: " .. Str)
				NewPage.LanguageSelectorFrame, NewPage.LanguageSelectorLabel, NewPage.LanguageSelectorMode = UtilityModule:AddNewRow(NewPage, RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"), "DropDown", { FeatureSettingsHubLanguageSelectionUnavailable }, 1)
				NewPage.LanguageSelectorMode:SetInteractable(false)
				NewPage.LanguageSelectorFrame.LayoutOrder = SettingsMenuLayoutOrder.LanguageSelectorFrame
			end
		end
		
		RequestInternalResult:Start(function(p3, p4)
			-- upvalues: HttpService (upval), T (copy), LanguageCodes2 (copy), LanguageCodes1 (copy), LocaleId (copy), LanguageCode1 (ref), NewResult1 (upval), Text (copy), RequestInternalResult1 (copy), LanguageCode (ref), LocaleCode (ref), Text1 (copy), RequestInternalResult2 (copy), LanguageCodes (copy), Text2 (copy), RequestInternalResult3 (copy), v4 (ref), Text3 (copy), userExperienceLanguageSettingsCallback (copy), NewPage (upval), UtilityModule (upval), RobloxTranslatorModule (upval), FeatureSettingsHubLanguageSelectionUnavailable (upval), SettingsMenuLayoutOrder (upval)
			local Enabled = false
			local Str = nil
			
			if p3 then
				if p4.StatusCode == 401 then
					Str = "Locale Code to Language Code Mapping Request: Unauthorized"
				elseif p4.StatusCode < 200 or p4.StatusCode >= 400 then
					Str = "Locale Code to Language Code Mapping Request Status code: " .. p4.StatusCode
				else
					Enabled, Str = pcall(function()
						-- upvalues: HttpService (upval), p4 (copy), T (upval), LanguageCodes2 (upval), LanguageCodes1 (upval), LocaleId (upval), LanguageCode1 (upval)
						for _, Entry in pairs(HttpService:JSONDecode(p4.Body).data) do
							local LanguageCode = Entry.locale.language.languageCode
							local Name = Entry.locale.language.name
							local Id = Entry.locale.language.id
							T[LanguageCode] = {
								localeCode = Entry.locale.locale,
								languageName = Name,
								id = Id
							}
							LanguageCodes2[Id] = LanguageCode
							LanguageCodes1[Name] = LanguageCode
							
							if Entry.locale.locale == LocaleId:gsub("-", "_") then
								LanguageCode1 = Entry.locale.language.languageCode
							end
						end
					end)
				end
			else
				Str = "Locale Code to Language Code Mapping Request: Connection error"
			end
			if not Enabled then
				NewResult1:warning("GameSettings language selector initialization: Failed to get response from Localization API for " .. Text .. " with error message: " .. Str)
			end
			local Str1: string = Str
			
			if Enabled then
				RequestInternalResult1:Start(function(p5, p6)
					-- upvalues: HttpService (upval), LanguageCode (upval), LocaleCode (upval), T (upval), NewResult1 (upval), Text1 (upval), Str1 (ref), Enabled (copy), RequestInternalResult2 (upval), LanguageCodes (upval), Text2 (upval), RequestInternalResult3 (upval), v4 (upval), LanguageCode1 (upval), LanguageCodes2 (upval), Text3 (upval), userExperienceLanguageSettingsCallback (upval), NewPage (upval), UtilityModule (upval), RobloxTranslatorModule (upval), FeatureSettingsHubLanguageSelectionUnavailable (upval), SettingsMenuLayoutOrder (upval)
					local Enabled1 = false
					local Str = nil
					
					if p5 then
						if p6.StatusCode == 401 then
							Str = "Experience Source Language Request: Unauthorized"
						elseif p6.StatusCode < 200 or p6.StatusCode >= 400 then
							Str = "Experience Source Language Status code: " .. p6.StatusCode
						else
							Enabled1, Str = pcall(function()
								-- upvalues: HttpService (upval), p6 (copy), LanguageCode (upval), LocaleCode (upval), T (upval)
								LanguageCode = HttpService:JSONDecode(p6.Body).languageCode
								LocaleCode = T[LanguageCode].localeCode
							end)
						end
					else
						Str = "Experience Source Language Request: Connection error"
					end
					if not Enabled1 then
						NewResult1:warning("GameSettings language selector initialization: Failed to get response from GameInternationalization API for " .. Text1 .. " with error message: " .. Str)
					end
					if Str1 == nil then
						Str1 = Str
					end
					local v5 = Enabled1 and Enabled
					local Str11: string = Str1
					experienceSourceLanguageCallback(v5, Str11)
				end)
			else
				local Str2: string = Str1
				
				if Str2 == nil then
					Str2 = "Execution path did not set earliest error to non-nil value."
				end
				NewResult1:warning("GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: " .. Str2)
				NewPage.LanguageSelectorFrame, NewPage.LanguageSelectorLabel, NewPage.LanguageSelectorMode = UtilityModule:AddNewRow(NewPage, RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"), "DropDown", { FeatureSettingsHubLanguageSelectionUnavailable }, 1)
				NewPage.LanguageSelectorMode:SetInteractable(false)
				NewPage.LanguageSelectorFrame.LayoutOrder = SettingsMenuLayoutOrder.LanguageSelectorFrame
			end
		end)
	end
	
	local function getChatTranslationLayerData(p3)
		-- upvalues: GetFFlagChatTranslationWaitForIXPModule (upval), IXPServiceWrapper (upval), GetFFlagChatTranslationNewDefaultsModule (upval)
		local Flags = {
			ChatTranslationEnabled = false,
			ChatTranslationToggleEnabled = false
		}
		
		if not p3 or p3 == "" then
			return Flags
		end
		if p3 == "override" then
			Flags.ChatTranslationEnabled = true
			
			return Flags
		end
		if GetFFlagChatTranslationWaitForIXPModule() then
			IXPServiceWrapper:WaitForInitialization()
		end
		local Success, Result = pcall(function()
			-- upvalues: IXPServiceWrapper (upval), p3 (copy)
			return IXPServiceWrapper:GetLayerData(p3)
		end)
		
		if Success then
			if GetFFlagChatTranslationNewDefaultsModule() then
				Flags.ChatTranslationEnabled = Result.ChatTranslationEnabled or true
				Flags.ChatTranslationToggleEnabled = Result.ChatTranslationToggleEnabled or false
				
				return Flags
			end
			Flags.ChatTranslationEnabled = Result.chatTranslationEnabled or false
			Flags.ChatTranslationToggleEnabled = Result.chatTranslationToggleEnabled or false
		end
		return Flags
	end
	
	local function createVolumeOptions()
		-- upvalues: GameSettings (upval), NewPage (copy), UtilityModule (upval), FFlagRenameVolumeToMainVolumeModule (upval), RobloxTranslatorModule (upval), SettingsMenuLayoutOrder (upval), GetFFlagEnableExplicitSettingsChangeAnalyticsModule (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
		NewPage.VolumeFrame, NewPage.VolumeLabel, NewPage.VolumeSlider = UtilityModule:AddNewRow(NewPage, if FFlagRenameVolumeToMainVolumeModule then RobloxTranslatorModule:FormatByKey("CoreScripts.InGameMenu.GameSettings.MainVolume") else "Volume", "Slider", 10, (math.floor(GameSettings.MasterVolume * 10)))
		NewPage.VolumeFrame.LayoutOrder = SettingsMenuLayoutOrder.VolumeFrame
		local VolumeChangeSound = Instance.new("Sound", game:GetService("CoreGui").RobloxGui.Sounds)
		VolumeChangeSound.Name = "VolumeChangeSound"
		VolumeChangeSound.SoundId = "rbxasset://sounds/uuhhh.mp3"
		NewPage.VolumeSlider.ValueChanged:connect(function(A: number)
			-- upvalues: GetFFlagEnableExplicitSettingsChangeAnalyticsModule (upval), GameSettings (upval), VolumeChangeSound (copy), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
			local FlooredMasterVolume = if GetFFlagEnableExplicitSettingsChangeAnalyticsModule() then math.floor(GameSettings.MasterVolume * 10 + 0.5) else nil
			local MasterVolume = A / 10
			VolumeChangeSound.Volume = MasterVolume
			VolumeChangeSound:Play()
			GameSettings.MasterVolume = MasterVolume
			
			if GetFFlagEnableExplicitSettingsChangeAnalyticsModule() then
				reportSettingsChangeForAnalytics("volume", FlooredMasterVolume, (math.floor(GameSettings.MasterVolume * 10 + 0.5)))
			end
			reportSettingsForAnalytics()
		end)
	end
	
	local function createPartyVoiceVolumeOptions()
		-- upvalues: GameSettings (upval), NewPage (copy), UtilityModule (upval), SettingsMenuLayoutOrder (upval), GetFFlagEnablePartyVoiceVolumeOnlyWhenInEligiblePartyFunction (upval), Default3 (upval), GetFFlagEnableExplicitSettingsChangeAnalyticsModule (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
		local FlooredPartyVoiceVolume = math.floor(GameSettings.PartyVoiceVolume * 10)
		NewPage.PartyVoiceVolumeFrame, NewPage.PartyVoiceVolumeLabel, NewPage.PartyVoiceVolumeSlider = UtilityModule:AddNewRow(NewPage, "Party Voice Volume", "Slider", 10, FlooredPartyVoiceVolume)
		NewPage.PartyVoiceVolumeFrame.LayoutOrder = SettingsMenuLayoutOrder.PartyVoiceVolumeFrame
		
		if GetFFlagEnablePartyVoiceVolumeOnlyWhenInEligiblePartyFunction() then
			NewPage.PartyVoiceVolumeFrame.Visible = Default3.hasExperienceStarted
			Default3.ExperienceJoined.Event:Connect(function()
				-- upvalues: NewPage (upval)
				NewPage.PartyVoiceVolumeFrame.Visible = true
			end)
			Default3.ExperienceLeft.Event:Connect(function()
				-- upvalues: NewPage (upval)
				NewPage.PartyVoiceVolumeFrame.Visible = false
			end)
		end
		NewPage.PartyVoiceVolumeSlider.ValueChanged:connect(function(A: number)
			-- upvalues: GetFFlagEnableExplicitSettingsChangeAnalyticsModule (upval), FlooredPartyVoiceVolume (copy), GameSettings (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
			local Floored = if GetFFlagEnableExplicitSettingsChangeAnalyticsModule() then if FlooredPartyVoiceVolume == nil then 0 else math.floor(FlooredPartyVoiceVolume * 10 + 0.5) else nil
			GameSettings.PartyVoiceVolume = A / 10
			
			if GetFFlagEnableExplicitSettingsChangeAnalyticsModule() then
				reportSettingsChangeForAnalytics("party_voice_volume", Floored, (math.floor(A * 10 + 0.5)))
			end
			reportSettingsForAnalytics()
		end)
	end
	
	local function createCallVolumeOptions()
		-- upvalues: FriendsCallingService (upval), Callback (upval), NewPage (copy), UtilityModule (upval), SettingsMenuLayoutOrder (upval), SignalsModule (upval), FFlagFriendsCallingDebugTraceLuaModule (upval), Callback1 (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
		if FriendsCallingService ~= nil and Callback ~= nil then
			local CallbackResult = Callback(false)
			local FlooredVolume = 10
			NewPage.CallVolumeFrame, _, NewPage.CallVolumeSlider = UtilityModule:AddNewRow(NewPage, "Call Volume", "Slider", 10, FlooredVolume)
			NewPage.CallVolumeFrame.LayoutOrder = SettingsMenuLayoutOrder.CallVolumeFrame
			NewPage.CallVolumeFrame.Visible = false
			local CallId = nil
			NewPage.CallVolumeDisposeEffect = SignalsModule.createEffect(function(p3)
				-- upvalues: CallbackResult (copy), NewPage (upval), CallId (ref), FlooredVolume (ref)
				local Call = CallbackResult.getCall(p3)
				local Call1 = if Call and Call.phase == Enum.FriendsCallingPhase.Active then Call else nil
				NewPage.CallVolumeFrame.Visible = Call1 ~= nil
				
				if Call1 and Call1.callId ~= CallId then
					CallId = Call1.callId
					FlooredVolume = math.floor(Call1.volume * 10 + 0.5)
					NewPage.CallVolumeSlider:SetValue(FlooredVolume)
				end
			end)
			NewPage.CallVolumeSlider.ValueChanged:connect(function(New: number)
				-- upvalues: FlooredVolume (ref), FriendsCallingService (upval), FFlagFriendsCallingDebugTraceLuaModule (upval), Callback1 (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), CallId (ref), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
				if New == FlooredVolume then return end
				local Old: number = FlooredVolume
				FlooredVolume = New
				FriendsCallingService:SetVolume(New / 10)
				
				if FFlagFriendsCallingDebugTraceLuaModule and Callback1 ~= nil then
					Callback1(FriendsCallingTelemetrySurfaceModule.GameSettings, FriendsCallingTelemetryEventModule.UserSetVolumeSlider, FriendsCallingTelemetryEventTypeModule.UserAction, CallId, { new = New, old = Old })
				end
				reportSettingsChangeForAnalytics("call_volume", Old, New)
				reportSettingsForAnalytics()
			end)
		end
	end
	
	local function createVoiceChatVolumeOptions()
		-- upvalues: GameSettings (upval), NewResult (upval), NewResult1 (upval), NewPage (copy), UtilityModule (upval), SettingsMenuLayoutOrder (upval), VoiceVolumeControlsDisableInteractionWhenNoMasterVolume (upval), GetFFlagEnableExplicitSettingsChangeAnalyticsModule (upval), FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToastModule (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval), voiceChatVolumeToSlider (upval)
		local VoiceChatVolumeToSliderResult: number = voiceChatVolumeToSlider(GameSettings.VoiceChatVolume)
		local Success, Result = pcall(function()
			-- upvalues: NewResult (upval)
			return NewResult:Format("CoreScripts.InGameMenu.GameSettings.VoiceChatVolume")
		end)
		
		if not Success then
			Result = "Voice Chat Volume"
			NewResult1:debug("[GameSettings] createVoiceChatVolumeOptions failed to get translation for Voice Chat Volume label, using placeholder text instead")
		end
		NewPage.VoiceChatVolumeFrame, NewPage.VoiceChatVolumeLabel, NewPage.VoiceChatVolumeSlider = UtilityModule:AddNewRow(NewPage, Result, "Slider", 10, VoiceChatVolumeToSliderResult)
		NewPage.VoiceChatVolumeFrame.LayoutOrder = SettingsMenuLayoutOrder.VoiceChatVolumeFrame
		NewPage.VoiceChatVolumeFrame.Visible = false
		
		if VoiceVolumeControlsDisableInteractionWhenNoMasterVolume then
			local function updateVoiceChatVolumeSliderInteractable(p3)
				-- upvalues: GameSettings (upval), NewPage (upval)
				if if p3 == nil then GameSettings.MasterVolume == 0 else p3 == 0 then
					NewPage.VoiceChatVolumeSlider:SetZIndex(1)
					NewPage.VoiceChatVolumeLabel.ZIndex = 1
					NewPage.VoiceChatVolumeSlider:SetInteractable(false)
				else
					NewPage.VoiceChatVolumeSlider:SetZIndex(2)
					NewPage.VoiceChatVolumeLabel.ZIndex = 2
					NewPage.VoiceChatVolumeSlider:SetInteractable(true)
				end
			end
			
			updateVoiceChatVolumeSliderInteractable()
			NewPage.VolumeSlider.ValueChanged:connect(updateVoiceChatVolumeSliderInteractable)
		end
		NewPage.VoiceChatVolumeSlider.ValueChanged:connect(function(A: number)
			-- upvalues: GetFFlagEnableExplicitSettingsChangeAnalyticsModule (upval), GameSettings (upval), FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToastModule (upval), NewPage (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval), voiceChatVolumeToSlider (upval)
			local VoiceChatVolumeToSliderResult = if GetFFlagEnableExplicitSettingsChangeAnalyticsModule() then voiceChatVolumeToSlider(GameSettings.VoiceChatVolume) else nil
			GameSettings.VoiceChatVolume = A / 5
			
			if FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToastModule and NewPage.maxVoiceChatVolumeDuringSession ~= nil then
				NewPage.maxVoiceChatVolumeDuringSession = math.max(NewPage.maxVoiceChatVolumeDuringSession, GameSettings.VoiceChatVolume)
			end
			if GetFFlagEnableExplicitSettingsChangeAnalyticsModule() then
				reportSettingsChangeForAnalytics("voice_chat_volume", VoiceChatVolumeToSliderResult, voiceChatVolumeToSlider(GameSettings.VoiceChatVolume))
			end
			reportSettingsForAnalytics()
		end)
	end
	
	local function createHapticsToggle()
		-- upvalues: GameSettings (upval), GetAppFeaturePoliciesFunction (upval), NewResult (upval), NewPage (copy), UtilityModule (upval), SettingsMenuLayoutOrder (upval), GetFFlagEnableExplicitSettingsChangeAnalyticsModule (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
		NewPage.HapticsFrame, _, NewPage.HapticsSelector = UtilityModule:AddNewRow(NewPage, if GetAppFeaturePoliciesFunction().getShouldUseVibrationInsteadOfHaptics() then NewResult:Format("CoreScripts.InGameMenu.Vibration") else "Haptics", "Selector", { "Off", "On" }, if GameSettings.HapticStrength == 0 then 1 else 2)
		NewPage.HapticsFrame.LayoutOrder = SettingsMenuLayoutOrder.HapticsFrame
		NewPage.HapticsSelector.IndexChanged:connect(function(p3)
			-- upvalues: GameSettings (upval), GetFFlagEnableExplicitSettingsChangeAnalyticsModule (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
			local HapticStrength = GameSettings.HapticStrength
			
			if p3 == 2 then
				GameSettings.HapticStrength = 1
			else
				GameSettings.HapticStrength = 0
			end
			if GetFFlagEnableExplicitSettingsChangeAnalyticsModule() then
				reportSettingsChangeForAnalytics("haptics_toggle", HapticStrength, GameSettings.HapticStrength)
			end
			reportSettingsForAnalytics()
		end)
	end
	
	local function createCameraInvertedOptions()
		-- upvalues: GameSettings (upval), NewPage (copy), UtilityModule (upval), SettingsMenuLayoutOrder (upval), T (copy), GetFFlagEnableExplicitSettingsChangeAnalyticsModule (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
		local A = 1
		
		if pcall(function()
			-- upvalues: GameSettings (upval), A (ref)
			if GameSettings.CameraYInverted == true then
				A = 2
			end
		end) ~= false then
			NewPage.CameraInvertedFrame, _, NewPage.CameraInvertedSelector = UtilityModule:AddNewRow(NewPage, "Camera Inverted", "Selector", { "Off", "On" }, A)
			NewPage.CameraInvertedFrame.LayoutOrder = SettingsMenuLayoutOrder.CameraInvertedFrame
			T[NewPage.CameraInvertedFrame] = true
			NewPage.CameraInvertedSelector.IndexChanged:connect(function(p3)
				-- upvalues: GetFFlagEnableExplicitSettingsChangeAnalyticsModule (upval), GameSettings (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
				local CameraYInverted = if GetFFlagEnableExplicitSettingsChangeAnalyticsModule() then GameSettings.CameraYInverted else nil
				
				if p3 == 2 then
					GameSettings.CameraYInverted = true
				else
					GameSettings.CameraYInverted = false
				end
				if GetFFlagEnableExplicitSettingsChangeAnalyticsModule() then
					reportSettingsChangeForAnalytics("camera_y_inverted", CameraYInverted, GameSettings.CameraYInverted)
				end
				reportSettingsForAnalytics()
			end)
		end
	end
	
	local function setCameraSensitivity(X)
		-- upvalues: UserInputService (upval), GameSettings (upval), GetFFlagEnableExplicitSettingsChangeAnalyticsModule (upval), reportSettingsChangeForAnalytics (upval), reportSettingsForAnalytics (upval)
		local Sensitivity_type: string? = nil
		local GamepadCameraSensitivity = nil
		
		if UserInputService.GamepadEnabled and GameSettings.IsUsingGamepadCameraSensitivity then
			if GetFFlagEnableExplicitSettingsChangeAnalyticsModule() then
				Sensitivity_type = "gamepad"
				GamepadCameraSensitivity = GameSettings.GamepadCameraSensitivity
			end
			GameSettings.GamepadCameraSensitivity = X
		end
		if UserInputService.MouseEnabled then
			if GetFFlagEnableExplicitSettingsChangeAnalyticsModule() then
				Sensitivity_type = "mouse"
				GamepadCameraSensitivity = GameSettings.MouseSensitivityFirstPerson.X
			end
			local _Vector2 = Vector2.new(X, X)
			GameSettings.MouseSensitivityFirstPerson = _Vector2
			GameSettings.MouseSensitivityThirdPerson = _Vector2
		end
		if GetFFlagEnableExplicitSettingsChangeAnalyticsModule() and typeof(GamepadCameraSensitivity) == "number" and typeof(X) == "number" then
			reportSettingsChangeForAnalytics("camera_sensitivity", tonumber(string.format("%.2f", GamepadCameraSensitivity)), tonumber(string.format("%.2f", X)), { sensitivity_type = Sensitivity_type })
		end
		reportSettingsForAnalytics()
	end
	
	local function createMouseOptions()
		-- upvalues: GameSettings (upval), NewPage (copy), UtilityModule (upval), SettingsMenuLayoutOrder (upval), T (copy), CreateFunction (upval), ThemeModule (upval), setCameraSensitivity (copy)
		local function translateEngineMouseSensitivityToGui(GamepadCameraSensitivity: number): number --[[ Line: 3034 | Recovered 3 calls inlined by the compiler ]]
			local Floored: number = GamepadCameraSensitivity <= 1 and math.floor((GamepadCameraSensitivity - 0.2) / 0.16 + 0.5) or math.floor((GamepadCameraSensitivity + 2) / 0.6 + 0.5)
			
			return if GamepadCameraSensitivity <= 0.2 then 0 else Floored
		end
		
		local function translateGuiMouseSensitivityToEngine(ClampMouseSensitivityResult: number): number --[[ Line: 3042 | Recovered 1 call inlined by the compiler ]]
			local NewClampMouseSensitivityResult: number = ClampMouseSensitivityResult <= 5 and 0.16 * ClampMouseSensitivityResult + 0.2 or 0.6 * ClampMouseSensitivityResult - 2
			
			return if NewClampMouseSensitivityResult <= 0.2 then 0.2 else NewClampMouseSensitivityResult
		end
		
		local MouseSensitivity: number = GameSettings.MouseSensitivity
		local TranslateEngineMouseSensitivityToGuiResult: number = translateEngineMouseSensitivityToGui(MouseSensitivity)
		local Flag = true
		local _ = tostring(GameSettings.MouseSensitivityFirstPerson.X)
		NewPage.MouseAdvancedFrame, NewPage.MouseAdvancedLabel, NewPage.MouseAdvancedEntry = UtilityModule:AddNewRow(NewPage, "Camera Sensitivity", "Slider", 10, TranslateEngineMouseSensitivityToGuiResult)
		NewPage.MouseAdvancedFrame.LayoutOrder = SettingsMenuLayoutOrder.MouseAdvancedFrame
		T[NewPage.MouseAdvancedFrame] = true
		NewPage.MouseAdvancedEntry.SliderFrame.Size = UDim2.new(NewPage.MouseAdvancedEntry.SliderFrame.Size.X.Scale, NewPage.MouseAdvancedEntry.SliderFrame.Size.X.Offset - 60 - 20, NewPage.MouseAdvancedEntry.SliderFrame.Size.Y.Scale, NewPage.MouseAdvancedEntry.SliderFrame.Size.Y.Offset - 6)
		NewPage.MouseAdvancedEntry.SliderFrame.Position = UDim2.new(NewPage.MouseAdvancedEntry.SliderFrame.Position.X.Scale, NewPage.MouseAdvancedEntry.SliderFrame.Position.X.Offset - 60 - 20, NewPage.MouseAdvancedEntry.SliderFrame.Position.Y.Scale, NewPage.MouseAdvancedEntry.SliderFrame.Position.Y.Offset)
		NewPage.MouseAdvancedLabel.ZIndex = 2
		NewPage.MouseAdvancedEntry:SetInteractable(true)
		local TextBox = CreateFunction("TextBox")({
			Name = "CameraSensitivityTextBox",
			ZIndex = 3,
			Selectable = false,
			BorderSizePixel = 0,
			TextColor3 = Color3.new(1, 1, 1),
			BorderColor3 = Color3.new(0.8, 0.8, 0.8),
			BackgroundColor3 = Color3.new(0.2, 0.2, 0.2),
			Font = ThemeModule.font(Enum.Font.SourceSans),
			TextSize = ThemeModule.textSize(18),
			Size = UDim2.new(0, 60, 0.8, 0),
			Position = UDim2.new(1, 10, 0.5, 0),
			AnchorPoint = Vector2.new(0, 0.5),
			Parent = NewPage.MouseAdvancedEntry.SliderFrame
		})
		CreateFunction("UICorner")({
			CornerRadius = ThemeModule.DefaultCornerRadius,
			Parent = TextBox
		})
		
		local function setMouseSensitivityText(GamepadCameraSensitivity: number) --[[ Line: 3101 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: TextBox (copy)
			TextBox.Text = tostring((tonumber((string.format("%.3f", math.floor(GamepadCameraSensitivity * 1000 + 0.5) / 1000)))))
		end
		
		setMouseSensitivityText(GameSettings.MouseSensitivityFirstPerson.X)
		local MouseAdvancedEntry = NewPage.MouseAdvancedEntry
		local X: number = GameSettings.MouseSensitivityFirstPerson.X
		MouseAdvancedEntry:SetValue(translateEngineMouseSensitivityToGui(X))
		
		function clampMouseSensitivity(A: number): number
			if A < 0 then
				A = -A
			end
			if A > 100 then
				A = 100
				
				return A
			end
			if A < 0.001 then
				A = 0.001
			end
			return A
		end
		
		function setMouseSensitivity(GamepadCameraSensitivity: number, MouseAdvancedEntry)
			-- upvalues: Flag (ref), setCameraSensitivity (upval), NewPage (upval), TextBox (copy), translateEngineMouseSensitivityToGui (copy), setMouseSensitivityText (copy)
			if not Flag then return end
			setCameraSensitivity(GamepadCameraSensitivity)
			Flag = false
			
			if MouseAdvancedEntry ~= NewPage.MouseAdvancedEntry then
				local MouseAdvancedEntry1 = NewPage.MouseAdvancedEntry
				MouseAdvancedEntry1:SetValue(translateEngineMouseSensitivityToGui(GamepadCameraSensitivity))
			end
			setMouseSensitivityText(GamepadCameraSensitivity)
			Flag = true
		end
		
		TextBox.FocusLost:connect(function()
			-- upvalues: NewPage (upval), TextBox (copy), GameSettings (upval)
			NewPage.MouseAdvancedEntry:SetInteractable(true)
			local Number: number? = tonumber((string.match(TextBox.Text, "([%d%.]+)")))
			
			if Number then
				setMouseSensitivity(clampMouseSensitivity(Number), TextBox)
			else
				setMouseSensitivity(GameSettings.MouseSensitivityFirstPerson.X, TextBox)
			end
		end)
		TextBox.Focused:connect(function()
			-- upvalues: NewPage (upval)
			NewPage.MouseAdvancedEntry:SetInteractable(false)
		end)
		NewPage.MouseAdvancedEntry.ValueChanged:connect(function(p3)
			-- upvalues: NewPage (upval), translateGuiMouseSensitivityToEngine (copy)
			local ClampMouseSensitivityResult: number = clampMouseSensitivity(p3)
			setMouseSensitivity(translateGuiMouseSensitivityToEngine(ClampMouseSensitivityResult), NewPage.MouseAdvancedEntry)
		end)
	end
	
	local function createGamepadOptions()
		-- upvalues: GameSettings (upval), NewPage (copy), UtilityModule (upval), SettingsMenuLayoutOrder (upval), setCameraSensitivity (copy)
		local function translateEngineGamepadSensitivityToGui(GamepadCameraSensitivity: number): number --[[ Line: 3180 | Recovered 1 call inlined by the compiler ]]
			local Floored: number = GamepadCameraSensitivity <= 1 and math.floor((GamepadCameraSensitivity - 0.2) / 0.16 + 0.5) or math.floor((GamepadCameraSensitivity + 2) / 0.6 + 0.5)
			
			return if GamepadCameraSensitivity <= 0.2 then 0 else Floored
		end
		
		local function translateGuiGamepadSensitivityToEngine(A: number): number --[[ Line: 3187 | Recovered 1 call inlined by the compiler ]]
			local B: number = A <= 5 and 0.16 * A + 0.2 or 0.6 * A - 2
			
			return if B <= 0.2 then 0.2 else B
		end
		
		local GamepadCameraSensitivity: number = GameSettings.GamepadCameraSensitivity
		NewPage.GamepadSensitivityFrame, NewPage.GamepadSensitivityLabel, NewPage.GamepadSensitivitySlider = UtilityModule:AddNewRow(NewPage, "Camera Sensitivity", "Slider", 10, translateEngineGamepadSensitivityToGui(GamepadCameraSensitivity))
		NewPage.GamepadSensitivityFrame.LayoutOrder = SettingsMenuLayoutOrder.GamepadSensitivityFrame
		NewPage.GamepadSensitivitySlider.ValueChanged:connect(function(A: number)
			-- upvalues: setCameraSensitivity (upval), translateGuiGamepadSensitivityToEngine (copy)
			setCameraSensitivity(translateGuiGamepadSensitivityToEngine(A))
		end)
	end
	
	local function createOverscanOption()
		-- upvalues: RobloxGui (upval), CorePackages (upval), ContextActionService (upval), UtilityModule (upval), NewPage (copy), ThemeModule (upval), RunService (upval), SettingsMenuLayoutOrder (upval)
		local AdjustButton, AdjustButton2, AdjustButton3 = UtilityModule:MakeStyledButton("AdjustButton", "Adjust", UDim2.new(0, 300, 1, -20), function()
			-- upvalues: RobloxGui (upval), CorePackages (upval), ContextActionService (upval)
			local SettingsHubModule = require(RobloxGui.Modules.Settings.SettingsHub)
			local OverscanModule = require(RobloxGui.Modules.Shell.Components.Overscan10ft.Overscan)
			local v5 = require(RobloxGui.Modules.Settings.Components.OverscanWrapper)(OverscanModule)
			local RoactModule = require(CorePackages.Packages.Roact)
			local MountResult = nil
			local Data = {
				onUnmount = function()
					-- upvalues: MountResult (ref), RoactModule (copy), ContextActionService (upval), SettingsHubModule (copy)
					if MountResult then
						RoactModule.unmount(MountResult)
						ContextActionService:UnbindCoreAction("RbxStopOverscanMovement")
						SettingsHubModule:SetVisibility(true, true)
					end
				end,
				ImageVisible = false,
				BackgroundTransparency = 0.2
			}
			SettingsHubModule:SetVisibility(false, true)
			ContextActionService:BindCoreAction("RbxStopOverscanMovement", function() end, false, Enum.UserInputType.Gamepad1, Enum.UserInputType.Gamepad2, Enum.UserInputType.Gamepad3, Enum.UserInputType.Gamepad4)
			MountResult = RoactModule.mount(RoactModule.createElement(v5, Data), RobloxGui, (tostring(v5)))
		end, NewPage)
		AdjustButton2.Font = ThemeModule.font(Enum.Font.SourceSans)
		AdjustButton.Position = UDim2.new(1, -400, 0, 12)
		AdjustButton.Size = UDim2.new(0, 300, 0, 40)
		AdjustButton.Position = UDim2.new(1, -400, 0.5, 0)
		AdjustButton.AnchorPoint = Vector2.new(0, 0.5)
		
		if RunService:IsStudio() then
			AdjustButton.Selectable = false
			AdjustButton.Active = false
			AdjustButton.Enabled.Value = false
			AdjustButton2.TextColor3 = Color3.fromRGB(100, 100, 100)
		end
		local SafeZone = UtilityModule:AddNewRowObject(NewPage, "Safe Zone", AdjustButton)
		SafeZone.LayoutOrder = SettingsMenuLayoutOrder.OverscanAdjustButton
		AdjustButton3(SafeZone)
	end
	
	local function createDeveloperConsoleOption()
		-- upvalues: reportSettingsChangeForAnalytics (upval), FixDeveloperConsoleButtonSizeAndPositioning (upval), UtilityModule (upval), NewPage (copy), ThemeModule (upval), SettingsMenuLayoutOrder (upval), RunService (upval), PlayerPermissionsModule (upval), Players (upval)
		local function makeDevConsoleOption()
			-- upvalues: reportSettingsChangeForAnalytics (upval), FixDeveloperConsoleButtonSizeAndPositioning (upval), UtilityModule (upval), NewPage (upval), ThemeModule (upval), SettingsMenuLayoutOrder (upval)
			local function onOpenDevConsole()
				-- upvalues: reportSettingsChangeForAnalytics (upval)
				local DevConsoleMasterModule = require(script.Parent.Parent.Parent.DevConsoleMaster)
				
				if DevConsoleMasterModule then
					DevConsoleMasterModule:SetVisibility(true)
					local SettingsHubModule = require(script.Parent.Parent.SettingsHub)
					
					if SettingsHubModule then
						SettingsHubModule:SetVisibility(false)
					end
					reportSettingsChangeForAnalytics("dev_console", "", "pressed")
				end
			end
			
			if FixDeveloperConsoleButtonSizeAndPositioning then
				local DevConsoleButton, DevConsoleButton2, DevConsoleButton3 = UtilityModule:MakeStyledButton("DevConsoleButton", "Open", UDim2.new(1, 0, 1, -20), onOpenDevConsole, NewPage)
				DevConsoleButton2.Font = ThemeModule.font(Enum.Font.SourceSans)
				DevConsoleButton.Size = UDim2.new(0.6, -10, 0, 35)
				DevConsoleButton.Position = UDim2.new(0.4, 10, 0.5, 0)
				DevConsoleButton.AnchorPoint = Vector2.new(0, 0.5)
				local DeveloperConsole = UtilityModule:AddNewRowObject(NewPage, "Developer Console", DevConsoleButton, nil, true)
				DeveloperConsole.LayoutOrder = SettingsMenuLayoutOrder.DeveloperConsoleButton
				DevConsoleButton3(DeveloperConsole)
			else
				local DevConsoleButton1, DevConsoleButton2_1, DevConsoleButton3_1 = UtilityModule:MakeStyledButton("DevConsoleButton", "Open", UDim2.new(0, 300, 1, -20), onOpenDevConsole, NewPage)
				DevConsoleButton2_1.Font = ThemeModule.font(Enum.Font.SourceSans)
				DevConsoleButton1.Size = UDim2.new(0.6, -10, 0, 35)
				DevConsoleButton1.Position = UDim2.new(1, -400, 0.5, 0)
				DevConsoleButton1.AnchorPoint = Vector2.new(0, 0.5)
				local DeveloperConsole = UtilityModule:AddNewRowObject(NewPage, "Developer Console", DevConsoleButton1)
				DeveloperConsole.LayoutOrder = SettingsMenuLayoutOrder.DeveloperConsoleButton
				DevConsoleButton3_1(DeveloperConsole)
			end
		end
		
		if RunService:IsStudio() then
			makeDevConsoleOption()
		else
			spawn(function()
				-- upvalues: PlayerPermissionsModule (upval), Players (upval), makeDevConsoleOption (copy)
				if PlayerPermissionsModule.CanPlayerManagePlaceAsync(Players.LocalPlayer) then
					makeDevConsoleOption()
				end
			end)
		end
	end
	
	local function createUiToggleOptions()
		-- upvalues: UserFreecamGuiDestabilization (upval), UserShowGuiHideToggles (upval), RobloxTranslatorModule (upval), NewPage (copy), UtilityModule (upval), SettingsMenuLayoutOrder (upval), GuiService (upval), LocalPlayer (upval)
		if not UserFreecamGuiDestabilization and not UserShowGuiHideToggles then
			NewPage.uiToggleRow, NewPage.uiToggleFrame, NewPage.uiToggleSelector = UtilityModule:AddNewRow(NewPage, "BillboardGui Visibility", "Selector", { "All visible", "Hide nameplates/bubble chat" }, 1)
			NewPage.uiToggleRow.LayoutOrder = SettingsMenuLayoutOrder.UiToggleRow
			NewPage.uiToggleSelector.IndexChanged:connect(function(_)
				-- upvalues: GuiService (upval)
				GuiService:ToggleGuiIsVisibleIfAllowed(Enum.GuiType.PlayerNameplates)
			end)
			
			return
		end
		local InGameCommonUILabelOn = RobloxTranslatorModule:FormatByKey("InGame.CommonUI.Label.On")
		local InGameCommonUILabelOff = RobloxTranslatorModule:FormatByKey("InGame.CommonUI.Label.Off")
		NewPage.uiToggleSelectors = {}
		
		for _, Value in {
			{
				label = "Custom",
				layoutOrderKey = "UiToggleRowCustom",
				type = Enum.GuiType.Custom
			},
			{
				label = "CustomBillboards",
				layoutOrderKey = "UiToggleRowBillboards",
				type = Enum.GuiType.CustomBillboards
			},
			{
				label = "PlayerNameplates",
				layoutOrderKey = "UiToggleRowNameplates",
				type = Enum.GuiType.PlayerNameplates
			}
		} do
			local FeatureSettingsHubGameSettingsGuiVisibilityShowGuiType = RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.GameSettings.GuiVisibility.ShowGuiType", { GuiType = Value.label })
			local Selector, Selector2, Selector3 = UtilityModule:AddNewRow(NewPage, FeatureSettingsHubGameSettingsGuiVisibilityShowGuiType, "Selector", { InGameCommonUILabelOn, InGameCommonUILabelOff }, 1)
			Selector.LayoutOrder = SettingsMenuLayoutOrder[Value.layoutOrderKey]
			Selector3.IndexChanged:Connect(function(p3)
				-- upvalues: GuiService (upval), Value (copy)
				if (if GuiService:GetGuiIsVisible(Value.type) then 1 else 2) ~= p3 then
					GuiService:ToggleGuiIsVisibleIfAllowed(Value.type)
				end
			end)
			NewPage.uiToggleSelectors[Value.label] = {
				label = FeatureSettingsHubGameSettingsGuiVisibilityShowGuiType,
				type = Value.type,
				row = Selector,
				frame = Selector2,
				selector = Selector3
			}
		end
		NewPage.freecamRow, NewPage.freecamFrame, NewPage.freecamSelector = UtilityModule:AddNewRow(NewPage, RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.GameSettings.GuiVisibility.Freecam"), "Selector", { InGameCommonUILabelOff, InGameCommonUILabelOn }, 1)
		NewPage.freecamRow.LayoutOrder = SettingsMenuLayoutOrder.FreecamToggleRow
		NewPage.freecamSelector.IndexChanged:Connect(function(p3)
			-- upvalues: LocalPlayer (upval)
			local Value = p3 == 2
			local FreecamScript = LocalPlayer:FindFirstChild("FreecamScript", true)
			
			if FreecamScript then
				FreecamScript:SetAttribute("FreecamEnabled", Value)
			else
				warn("Freecam not present")
			end
		end)
	end
	
	local function updateUiToggleSelection()
		-- upvalues: UserFreecamGuiDestabilization (upval), UserShowGuiHideToggles (upval), NewPage (copy), GuiService (upval), LocalPlayer (upval)
		if UserFreecamGuiDestabilization or UserShowGuiHideToggles then
			if not NewPage.uiToggleSelectors then return end
			for _, UiToggleSelector in NewPage.uiToggleSelectors do
				local SelectedIndex: number = if GuiService:GetGuiIsVisible(UiToggleSelector.type) then 1 else 2
				
				if SelectedIndex ~= UiToggleSelector.selector:GetSelectedIndex() then
					UiToggleSelector.selector:SetSelectionIndex(SelectedIndex)
				end
			end
			local FreecamScript = LocalPlayer:FindFirstChild("FreecamScript", true)
			
			if FreecamScript then
				local A: number = if FreecamScript:GetAttribute("FreecamEnabled") then 2 else 1
				NewPage.freecamSelector:SetSelectionIndex(A)
				
				return
			end
		elseif not NewPage.uiToggleSelector then
			return
		end
		local SelectedIndex: number = if GuiService:GetGuiIsVisible(Enum.GuiType.PlayerNameplates) then 1 else 2
		
		if SelectedIndex == NewPage.uiToggleSelector:GetSelectedIndex() then return end
		NewPage.uiToggleSelector:SetSelectionIndex(SelectedIndex)
	end
	
	local function isValidDeviceList(p3, p4, p5: number): boolean
		return p3 and (p4 and (p5 and (#p3 > 0 and (p5 > 0 and p5 <= #p3) and #p3 == #p4)))
	end
	
	local function SwitchOutputDevice(Name, Guid) --[[ Line: 3468 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: SoundService (upval), NewResult1 (upval)
		SoundService:SetOutputDevice(Name, Guid)
		NewResult1:info("[SwitchOutputDevice] Setting SS Speaker Device To {} {}", Name, Guid)
	end
	
	local function createDeviceOptions(Text)
		-- upvalues: NewPage (copy), RobloxTranslatorModule (upval), UtilityModule (upval), SettingsMenuLayoutOrder (upval), GetFIntVoiceChatDeviceChangeDebounceDelayModule (upval), Default2 (upval), SoundService (upval), NewResult1 (upval), GetFFlagEnableCrossExpVoiceFunction (upval), Default3 (upval), reportSettingsChangeForAnalytics (upval), SwitchOutputDevice (copy)
		local NewPageEntry = NewPage[Text .. "DeviceIndex"] or 0
		local NewPageEntry1 = NewPage[Text .. "DeviceNames"] or {}
		local NewPageEntry2 = NewPage[Text .. "DeviceGuids"] or {}
		NewPage[Text .. "DeviceFrame"], _, NewPage[Text .. "DeviceSelector"] = UtilityModule:AddNewRow(NewPage, Text == "Input" and RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.GameSettings.InputDevice") or RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.GameSettings.OutputDevice"), "Selector", NewPageEntry1, NewPageEntry)
		NewPage[Text .. "DeviceFrame"].LayoutOrder = Text == "Input" and SettingsMenuLayoutOrder.DeviceFrameInput or SettingsMenuLayoutOrder.DeviceFrameOutput
		NewPage[Text .. "DeviceInfo"] = {
			Name = NewPageEntry > 0 and NewPageEntry1[NewPageEntry] or nil,
			Guid = NewPageEntry > 0 and NewPageEntry2[NewPageEntry] or nil
		}
		NewPage[Text .. "PrevDeviceName"] = NewPage[Text .. "DeviceInfo"].Name
		local A = 0
		local FIntVoiceChatDeviceChangeDebounceDelayModule = GetFIntVoiceChatDeviceChangeDebounceDelayModule()
		NewPage[Text .. "DeviceSelector"].IndexChanged:connect(function(p3)
			-- upvalues: NewPage (upval), Text (copy), A (ref), FIntVoiceChatDeviceChangeDebounceDelayModule (copy), Default2 (upval), SoundService (upval), NewResult1 (upval), GetFFlagEnableCrossExpVoiceFunction (upval), Default3 (upval), reportSettingsChangeForAnalytics (upval), SwitchOutputDevice (upval)
			if NewPage[Text .. "DeviceInfo"].Name == NewPage[Text .. "DeviceNames"][p3] and NewPage[Text .. "DeviceInfo"].Guid == NewPage[Text .. "DeviceGuids"][p3] then return end
			local B = A + 1
			A = B
			wait(FIntVoiceChatDeviceChangeDebounceDelayModule)
			
			if B == A then
				A = 0
				NewPage[Text .. "DeviceInfo"] = {
					Name = NewPage[Text .. "DeviceNames"][p3],
					Guid = NewPage[Text .. "DeviceGuids"][p3]
				}
				local Name = NewPage[Text .. "DeviceInfo"].Name
				local Guid = NewPage[Text .. "DeviceInfo"].Guid
				
				if NewPage.VoiceChatOptionsEnabled then
					Default2:SwitchDevice(Text, Name, Guid)
				else
					SwitchOutputDevice(Name, Guid)
				end
				if GetFFlagEnableCrossExpVoiceFunction() then
					NewResult1:debug("[GameSettings] Changing {} device to {} {} ", Text, Name, Guid)
					
					if Text == "Input" then
						Default3:changeInputDevice(Name, Guid)
					else
						Default3:changeOutputDevice(Name, Guid)
					end
				end
				reportSettingsChangeForAnalytics(Text, NewPage[Text .. "PrevDeviceName"], Name)
				NewPage[Text .. "PrevDeviceName"] = Name
			end
		end)
	end
	
	local function createBadgeVisibilityOptions()
		-- upvalues: PlayerPermissionsModule (upval), LocalPlayer (upval), RobloxTranslatorModule (upval), UpdateVisibilitySettingsCopy (upval), NewPage (copy), UtilityModule (upval), SettingsMenuLayoutOrder (upval), GameSettings (upval)
		spawn(function()
			-- upvalues: PlayerPermissionsModule (upval), LocalPlayer (upval), RobloxTranslatorModule (upval), UpdateVisibilitySettingsCopy (upval), NewPage (upval), UtilityModule (upval), SettingsMenuLayoutOrder (upval), GameSettings (upval)
			local A: number = if PlayerPermissionsModule.IsPlayerInExperienceNameEnabledAsync(LocalPlayer) then 1 else 2
			local FeatureSettingsHubLabelShow = RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.Label.Show")
			local FeatureSettingsHubLabelHide = RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.Label.Hide")
			NewPage.badgeVisibleRow, NewPage.badgeVisibleFrame, NewPage.badgeVisibleSelector = UtilityModule:AddNewRow(NewPage, if UpdateVisibilitySettingsCopy then RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.GameSettings.MyBadges") else RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.GameSettings.DisplayBadges"), "Selector", { FeatureSettingsHubLabelHide, FeatureSettingsHubLabelShow }, A, nil, (RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.Description.PeoplesNames")))
			NewPage.badgeVisibleRow.LayoutOrder = SettingsMenuLayoutOrder.BadgeVisibilityFrame
			NewPage.badgeVisibleSelector.IndexChanged:connect(function(p3)
				-- upvalues: GameSettings (upval), PlayerPermissionsModule (upval), LocalPlayer (upval)
				GameSettings.BadgeVisible = p3 == 2
				PlayerPermissionsModule.SetPlayerInExperienceNameEnabled(LocalPlayer, p3 == 1)
			end)
		end)
	end
	
	local function createChatModerationOptions()
		-- upvalues: NewPage (copy), UtilityModule (upval), NewResult (upval), SettingsMenuLayoutOrder (upval), CorePackages (upval), SignalsModule (upval), reportSettingsChangeForAnalytics (upval)
		NewPage.ChatModerationFrame, _, NewPage.ChatModerationSelector = UtilityModule:AddNewRow(NewPage, NewResult:Format("CoreScripts.InGameMenu.GameSettings.ReadOnlyView"), "Selector", {
			NewResult:Format("InGame.CommonUI.Label.Off"),
			NewResult:Format("InGame.CommonUI.Label.On")
		}, 1, nil, NewResult:Format("CoreScripts.InGameMenu.GameSettings.ReadOnlyViewDescription"))
		NewPage.ChatModerationFrame.LayoutOrder = SettingsMenuLayoutOrder.ChatModerationFrame
		NewPage.ChatModerationFrame.Visible = false
		local ChatModerationStore = require(CorePackages.Workspace.Packages.ExpChat).Stores.GetChatModerationStore(false)
		NewPage.ChatModerationDisposeEffect = SignalsModule.createEffect(function(p3)
			-- upvalues: NewPage (upval), ChatModerationStore (copy)
			NewPage.ChatModerationFrame.Visible = ChatModerationStore.getIsSettingVisible(p3)
			local SelectedIndex: number = if ChatModerationStore.getIsSettingEnabled(p3) then 2 else 1
			
			if NewPage.ChatModerationSelector:GetSelectedIndex() ~= SelectedIndex then
				NewPage.ChatModerationSelector:SetSelectionIndex(SelectedIndex)
			end
		end)
		NewPage.ChatModerationSelector.IndexChanged:connect(function(p3)
			-- upvalues: ChatModerationStore (copy), reportSettingsChangeForAnalytics (upval)
			local Enabled = p3 == 2
			ChatModerationStore.setIsSettingEnabled(Enabled)
			reportSettingsChangeForAnalytics("moderate_chat", not Enabled, Enabled)
		end)
		ChatModerationStore.initialize()
	end
	
	local function createAIRephraseSettingOptions()
		-- upvalues: RobloxTranslatorModule (upval), NewPage (copy), UtilityModule (upval), SettingsMenuLayoutOrder (upval), CorePackages (upval), GetFIntDebounceAIRephraseSettingDelayModule (upval), SignalsModule (upval), TextChatService (upval), reportSettingsChangeForAnalytics (upval), ExpChatDebounceRephraseIndexSelection (upval), ThrottleFunctionCallModule (upval)
		NewPage.AIRephraseFrame, _, NewPage.AIRephraseSelector = UtilityModule:AddNewRow(NewPage, RobloxTranslatorModule:FormatByKey("CoreScripts.InGameMenu.GameSettings.AIRephraseMessages"), "Selector", {
			RobloxTranslatorModule:FormatByKey("InGame.CommonUI.Label.Off"),
			(RobloxTranslatorModule:FormatByKey("InGame.CommonUI.Label.On"))
		}, 1, nil, (RobloxTranslatorModule:FormatByKey("CoreScripts.InGameMenu.GameSettings.AIRephraseMessagesDescription")))
		NewPage.AIRephraseFrame.LayoutOrder = SettingsMenuLayoutOrder.AIRephraseFrame
		NewPage.AIRephraseFrame.Visible = false
		local AIRephraseSettingStore = require(CorePackages.Workspace.Packages.ExpChat).Stores.GetUserChatSettingsStore.getAIRephraseSettingStore(false)
		local FIntDebounceAIRephraseSettingDelayModule: number = GetFIntDebounceAIRephraseSettingDelayModule()
		local IsFIntDebounceAIRephraseSettingDelayModuleAbove = FIntDebounceAIRephraseSettingDelayModule > 0
		local v5: number = if AIRephraseSettingStore.getIsSettingEnabled(false) then 2 else 1
		NewPage.AIRephraseDisposeEffect = SignalsModule.createEffect(function(p3)
			-- upvalues: NewPage (upval), AIRephraseSettingStore (copy), v5 (ref)
			NewPage.AIRephraseFrame.Visible = AIRephraseSettingStore.getIsSettingVisible(p3)
			local SelectedIndex: number = if AIRephraseSettingStore.getIsSettingEnabled(p3) then 2 else 1
			
			if NewPage.AIRephraseSelector:GetSelectedIndex() ~= SelectedIndex then
				v5 = SelectedIndex
				NewPage.AIRephraseSelector:SetSelectionIndex(SelectedIndex)
			end
		end)
		
		local function v556(p3)
			-- upvalues: v5 (ref), TextChatService (upval), AIRephraseSettingStore (copy), reportSettingsChangeForAnalytics (upval), NewPage (upval)
			if p3 ~= v5 then
				local Enabled = p3 == 2
				task.spawn(function()
					-- upvalues: TextChatService (upval), Enabled (copy), AIRephraseSettingStore (upval), v5 (upval), p3 (copy), reportSettingsChangeForAnalytics (upval), NewPage (upval)
					if TextChatService:OnUserChatSettingUpdateAsync("allowAIRephrase", if Enabled then "Enabled" else "Disabled") then
						AIRephraseSettingStore.setIsSettingEnabled(Enabled)
						v5 = p3
						reportSettingsChangeForAnalytics("ai_rephrase", not Enabled, Enabled)
					else
						NewPage.AIRephraseSelector:SetSelectionIndex(v5)
					end
				end)
			end
		end
		
		if not ExpChatDebounceRephraseIndexSelection then
			local IndexChanged = NewPage.AIRephraseSelector.IndexChanged
			local ThrottleFunctionCallModuleResult = if IsFIntDebounceAIRephraseSettingDelayModuleAbove then ThrottleFunctionCallModule(FIntDebounceAIRephraseSettingDelayModule, v556) else v556
			IndexChanged:connect(ThrottleFunctionCallModuleResult)
		elseif IsFIntDebounceAIRephraseSettingDelayModuleAbove then
			local DelayedThread = nil
			NewPage.AIRephraseSelector.IndexChanged:connect(function(p3)
				-- upvalues: DelayedThread (ref), FIntDebounceAIRephraseSettingDelayModule (copy), v5 (ref), TextChatService (upval), AIRephraseSettingStore (copy), reportSettingsChangeForAnalytics (upval), NewPage (upval)
				if DelayedThread then
					task.cancel(DelayedThread)
				end
				DelayedThread = task.delay(FIntDebounceAIRephraseSettingDelayModule, function()
					-- upvalues: DelayedThread (upval), p3 (copy), v5 (upval), TextChatService (upval), AIRephraseSettingStore (upval), reportSettingsChangeForAnalytics (upval), NewPage (upval)
					DelayedThread = nil
					
					if p3 ~= v5 then
						local Enabled = p3 == 2
						task.spawn(function()
							-- upvalues: TextChatService (upval), Enabled (copy), AIRephraseSettingStore (upval), v5 (upval), p3 (copy), reportSettingsChangeForAnalytics (upval), NewPage (upval)
							if TextChatService:OnUserChatSettingUpdateAsync("allowAIRephrase", if Enabled then "Enabled" else "Disabled") then
								AIRephraseSettingStore.setIsSettingEnabled(Enabled)
								v5 = p3
								reportSettingsChangeForAnalytics("ai_rephrase", not Enabled, Enabled)
							else
								NewPage.AIRephraseSelector:SetSelectionIndex(v5)
							end
						end)
					end
				end)
			end)
		else
			NewPage.AIRephraseSelector.IndexChanged:connect(v556)
		end
	end
	
	local function createChatSummariesSettingOptions()
		-- upvalues: RobloxTranslatorModule (upval), NewPage (copy), UtilityModule (upval), SettingsMenuLayoutOrder (upval), CorePackages (upval), GetFIntDebounceChatSummariesSettingDelayModule (upval), SignalsModule (upval), TextChatService (upval), reportSettingsChangeForAnalytics (upval)
		NewPage.ChatSummariesFrame, _, NewPage.ChatSummariesSelector = UtilityModule:AddNewRow(NewPage, RobloxTranslatorModule:FormatByKey("CoreScripts.InGameMenu.GameSettings.ChatSummaries"), "Selector", {
			RobloxTranslatorModule:FormatByKey("InGame.CommonUI.Label.Off"),
			(RobloxTranslatorModule:FormatByKey("InGame.CommonUI.Label.On"))
		}, 1, nil, (RobloxTranslatorModule:FormatByKey("CoreScripts.InGameMenu.GameSettings.ChatSummariesDescription")))
		NewPage.ChatSummariesFrame.LayoutOrder = SettingsMenuLayoutOrder.ChatSummariesFrame
		NewPage.ChatSummariesFrame.Visible = false
		local ChatSummariesSettingStore = require(CorePackages.Workspace.Packages.ExpChat).Stores.GetUserChatSettingsStore.getChatSummariesSettingStore(false)
		local FIntDebounceChatSummariesSettingDelayModule: number = GetFIntDebounceChatSummariesSettingDelayModule()
		local IsFIntDebounceChatSummariesSettingDelayModuleAbove = FIntDebounceChatSummariesSettingDelayModule > 0
		local v5: number = if ChatSummariesSettingStore.getIsSettingEnabled(false) then 2 else 1
		NewPage.ChatSummariesDisposeEffect = SignalsModule.createEffect(function(p3)
			-- upvalues: NewPage (upval), ChatSummariesSettingStore (copy), v5 (ref)
			NewPage.ChatSummariesFrame.Visible = ChatSummariesSettingStore.getIsSettingVisible(p3)
			local SelectedIndex: number = if ChatSummariesSettingStore.getIsSettingEnabled(p3) then 2 else 1
			
			if NewPage.ChatSummariesSelector:GetSelectedIndex() ~= SelectedIndex then
				v5 = SelectedIndex
				NewPage.ChatSummariesSelector:SetSelectionIndex(SelectedIndex)
			end
		end)
		
		local function v567(p3)
			-- upvalues: v5 (ref), TextChatService (upval), ChatSummariesSettingStore (copy), reportSettingsChangeForAnalytics (upval), NewPage (upval)
			if p3 ~= v5 then
				local Enabled = p3 == 2
				task.spawn(function()
					-- upvalues: TextChatService (upval), Enabled (copy), ChatSummariesSettingStore (upval), v5 (upval), p3 (copy), reportSettingsChangeForAnalytics (upval), NewPage (upval)
					if TextChatService:OnUserChatSettingUpdateAsync("AllowThirdPartySummary", if Enabled then "Enabled" else "Disabled") then
						ChatSummariesSettingStore.setIsSettingEnabled(Enabled)
						v5 = p3
						reportSettingsChangeForAnalytics("chat_summaries", not Enabled, Enabled)
					else
						NewPage.ChatSummariesSelector:SetSelectionIndex(v5)
					end
				end)
			end
		end
		
		if IsFIntDebounceChatSummariesSettingDelayModuleAbove then
			local DelayedThread = nil
			NewPage.ChatSummariesSelector.IndexChanged:connect(function(p3)
				-- upvalues: DelayedThread (ref), FIntDebounceChatSummariesSettingDelayModule (copy), v5 (ref), TextChatService (upval), ChatSummariesSettingStore (copy), reportSettingsChangeForAnalytics (upval), NewPage (upval)
				if DelayedThread then
					task.cancel(DelayedThread)
				end
				DelayedThread = task.delay(FIntDebounceChatSummariesSettingDelayModule, function()
					-- upvalues: DelayedThread (upval), p3 (copy), v5 (upval), TextChatService (upval), ChatSummariesSettingStore (upval), reportSettingsChangeForAnalytics (upval), NewPage (upval)
					DelayedThread = nil
					
					if p3 ~= v5 then
						local Enabled = p3 == 2
						task.spawn(function()
							-- upvalues: TextChatService (upval), Enabled (copy), ChatSummariesSettingStore (upval), v5 (upval), p3 (copy), reportSettingsChangeForAnalytics (upval), NewPage (upval)
							if TextChatService:OnUserChatSettingUpdateAsync("AllowThirdPartySummary", if Enabled then "Enabled" else "Disabled") then
								ChatSummariesSettingStore.setIsSettingEnabled(Enabled)
								v5 = p3
								reportSettingsChangeForAnalytics("chat_summaries", not Enabled, Enabled)
							else
								NewPage.ChatSummariesSelector:SetSelectionIndex(v5)
							end
						end)
					end
				end)
			end)
		else
			NewPage.ChatSummariesSelector.IndexChanged:connect(v567)
		end
	end
	
	local function createVoiceTypingModeSettingOptions()
		-- upvalues: NewResult (upval), NewResult1 (upval), NewPage (copy), UtilityModule (upval), SettingsMenuLayoutOrder (upval), CorePackages (upval), SignalsModule (upval), reportSettingsChangeForAnalytics (upval)
		local List = { "standard", "continuous" }
		
		local function formatWithFallback(p3, p4)
			-- upvalues: NewResult (upval), NewResult1 (upval)
			local Success, Result = pcall(function()
				-- upvalues: NewResult (upval), p3 (copy)
				return NewResult:Format(p3)
			end)
			
			if Success then
				return Result
			else
				NewResult1:debug("[GameSettings] createVoiceTypingModeSettingOptions missing translation for {}", p3)
				
				return p4
			end
		end
		
		local Str = "CoreScripts.InGameMenu.GameSettings.VoiceTypingMode"
		local Success, Result = pcall(function()
			-- upvalues: NewResult (upval), Str (copy)
			return NewResult:Format(Str)
		end)
		local Str1 = nil
		
		if Success then
			Str1 = Result
		else
			NewResult1:debug("[GameSettings] createVoiceTypingModeSettingOptions missing translation for {}", "CoreScripts.InGameMenu.GameSettings.VoiceTypingMode")
			Str1 = "Voice typing mode"
		end
		local Str2 = "Selector"
		local T = {}
		local Str3 = "CoreScripts.InGameMenu.GameSettings.VoiceTypingModeStandard"
		local Success1, Result1 = pcall(function()
			-- upvalues: NewResult (upval), Str3 (copy)
			return NewResult:Format(Str3)
		end)
		local Str4 = nil
		
		if Success1 then
			Str4 = Result1
		else
			NewResult1:debug("[GameSettings] createVoiceTypingModeSettingOptions missing translation for {}", "CoreScripts.InGameMenu.GameSettings.VoiceTypingModeStandard")
			Str4 = "Manual Send"
		end
		local Str5 = "CoreScripts.InGameMenu.GameSettings.VoiceTypingModeContinuous"
		local Success2, Result2 = pcall(function()
			-- upvalues: NewResult (upval), Str5 (copy)
			return NewResult:Format(Str5)
		end)
		local Str6 = nil
		
		if Success2 then
			Str6 = Result2
		else
			NewResult1:debug("[GameSettings] createVoiceTypingModeSettingOptions missing translation for {}", "CoreScripts.InGameMenu.GameSettings.VoiceTypingModeContinuous")
			Str6 = "Auto Send"
		end
		T[1] = Str4
		T[2] = Str6
		NewPage.VoiceTypingModeFrame, _, NewPage.VoiceTypingModeSelector = UtilityModule:AddNewRow(NewPage, Str1, Str2, T, 1)
		NewPage.VoiceTypingModeFrame.LayoutOrder = SettingsMenuLayoutOrder.VoiceTypingModeFrame
		local DictationModeSettingStore = require(CorePackages.Workspace.Packages.ExpChat).Stores.GetDictationModeSettingStore(false)
		NewPage.VoiceTypingModeDisposeEffect = SignalsModule.createEffect(function(p3)
			-- upvalues: List (copy), DictationModeSettingStore (copy), NewPage (upval)
			local FoundIndex: number = table.find(List, DictationModeSettingStore.getMode(p3)) or 1
			
			if NewPage.VoiceTypingModeSelector:GetSelectedIndex() ~= FoundIndex then
				NewPage.VoiceTypingModeSelector:SetSelectionIndex(FoundIndex)
			end
		end)
		NewPage.VoiceTypingModeSelector.IndexChanged:connect(function(p3)
			-- upvalues: DictationModeSettingStore (copy), List (copy), reportSettingsChangeForAnalytics (upval)
			local Mode = DictationModeSettingStore.getMode(false)
			local Item = List[p3]
			
			if Item ~= nil and Item ~= Mode then
				DictationModeSettingStore.setMode(Item)
				reportSettingsChangeForAnalytics("voice_typing_mode", Mode, Item)
			end
		end)
	end
	
	local function createChatNotificationsSettingOptions()
		-- upvalues: CorePackages (upval), RobloxTranslatorModule (upval), NewPage (copy), UtilityModule (upval), SettingsMenuLayoutOrder (upval), reportSettingsChangeForAnalytics (upval)
		local ToastNotificationModule = require(CorePackages.Workspace.Packages.ToastNotification)
		local Default = ToastNotificationModule.ToastNotificationSnoozeManager.default
		local NotificationGroups = ToastNotificationModule.NotificationGroups
		local ToastNotificationTypeModule = ToastNotificationModule.ToastNotificationTypeModule
		local NotificationSnoozedSignal = ToastNotificationModule.Signals.NotificationSnoozedSignal
		local NotificationTypeEnum = ToastNotificationTypeModule.NotificationTypeEnum
		local SnoozeActionEnum = ToastNotificationTypeModule.SnoozeActionEnum
		local Config = { Off = 1, On = 2 }
		local FeatureChatLabelInGameFriendsChatNotifications = RobloxTranslatorModule:FormatByKey("Feature.Chat.Label.InGameFriendsChatNotifications")
		local InGameCommonUILabelOn = RobloxTranslatorModule:FormatByKey("InGame.CommonUI.Label.On")
		local InGameCommonUILabelOff = RobloxTranslatorModule:FormatByKey("InGame.CommonUI.Label.Off")
		
		local function getSelectorIndex(): number
			-- upvalues: Default (copy), NotificationTypeEnum (copy)
			return if Default:isSnoozedNotificationType(NotificationTypeEnum.ChatNewMessage) then 1 else 2
		end
		
		local Off = if Default:isSnoozedNotificationType(NotificationTypeEnum.ChatNewMessage) then Config.Off else Config.On
		NewPage.ChatNotificationsFrame, _, NewPage.ChatNotificationsSelector = UtilityModule:AddNewRow(NewPage, FeatureChatLabelInGameFriendsChatNotifications, "Selector", { InGameCommonUILabelOff, InGameCommonUILabelOn }, Off)
		NewPage.ChatNotificationsFrame.LayoutOrder = SettingsMenuLayoutOrder.ChatNotificationsFrame
		NewPage.ChatNotificationsSelector.IndexChanged:connect(function(Off1)
			-- upvalues: Off (ref), Default (copy), NotificationGroups (copy), reportSettingsChangeForAnalytics (upval)
			if Off1 == Off then return end
			local IsOffMatch = Off == 2
			local IsOffMatch1 = Off1 == 2
			Off = Off1
			
			if IsOffMatch1 then
				Default:unmuteNotification({
					context = "InGameSettings",
					notificationType = NotificationGroups.ChatLandingNotificationsGroup
				})
			else
				Default:snoozeNotification({
					durationMinutes = -1,
					context = "InGameSettings",
					notificationType = NotificationGroups.ChatLandingNotificationsGroup
				})
			end
			reportSettingsChangeForAnalytics("chat_notifications", IsOffMatch, IsOffMatch1)
		end)
		NotificationSnoozedSignal:connect(function(p3)
			-- upvalues: NotificationTypeEnum (copy), SnoozeActionEnum (copy), NewPage (upval), Off (ref)
			if p3.notificationType ~= NotificationTypeEnum.ChatNewMessage then return end
			local SelectedIndex: number = if p3.actionType == SnoozeActionEnum.Mute then 1 else 2
			
			if NewPage.ChatNotificationsSelector:GetSelectedIndex() ~= SelectedIndex then
				Off = SelectedIndex
				NewPage.ChatNotificationsSelector:SetSelectionIndex(SelectedIndex)
			end
		end)
		NewPage.Displayed.Event:Connect(function()
			-- upvalues: Default (copy), NotificationTypeEnum (copy), Config (copy), NewPage (upval), Off (ref)
			local Off1 = if Default:isSnoozedNotificationType(NotificationTypeEnum.ChatNewMessage) then Config.Off else Config.On
			
			if NewPage.ChatNotificationsSelector:GetSelectedIndex() ~= Off1 then
				Off = Off1
				NewPage.ChatNotificationsSelector:SetSelectionIndex(Off1)
			end
		end)
	end
	
	local function createCameraDeviceOptions()
		-- upvalues: NewPage (copy), FeatureSettingsHubVideoVideoCamera (upval), UtilityModule (upval), SettingsMenuLayoutOrder (upval), NewResult1 (upval), UserGameSettings (upval), reportSettingsChangeForAnalytics (upval)
		local CameraDeviceIndex = NewPage.CameraDeviceIndex or 1
		local CameraDeviceNames = NewPage.CameraDeviceNames or {}
		local CameraDeviceGuids = NewPage.CameraDeviceGuids or {}
		NewPage.CameraDeviceFrame, _, NewPage.CameraDeviceSelector = UtilityModule:AddNewRow(NewPage, FeatureSettingsHubVideoVideoCamera, "Selector", CameraDeviceNames, CameraDeviceIndex)
		NewPage.CameraDeviceFrame.LayoutOrder = SettingsMenuLayoutOrder.CameraDeviceFrame
		NewPage.CameraDeviceInfo = {
			Name = CameraDeviceIndex > 0 and CameraDeviceNames[CameraDeviceIndex] or nil,
			Guid = CameraDeviceIndex > 0 and CameraDeviceGuids[CameraDeviceIndex] or nil
		}
		NewPage.prevCameraDeviceName = NewPage.CameraDeviceInfo.Name
		NewPage.CameraDeviceSelector.IndexChanged:connect(function(p3)
			-- upvalues: NewPage (upval), NewResult1 (upval), UserGameSettings (upval), reportSettingsChangeForAnalytics (upval)
			if NewPage.CameraDeviceInfo.Name ~= NewPage.CameraDeviceNames[p3] or NewPage.CameraDeviceInfo.Guid ~= NewPage.CameraDeviceGuids[p3] then
				NewPage.CameraDeviceInfo = {
					Name = NewPage.CameraDeviceNames[p3],
					Guid = NewPage.CameraDeviceGuids[p3]
				}
				local Guid = NewPage.CameraDeviceInfo.Guid
				NewResult1:info("Changed webcam to: {}", Guid)
				UserGameSettings.DefaultCameraID = Guid
				reportSettingsChangeForAnalytics("video_camera", NewPage.prevCameraDeviceName or "None", NewPage.CameraDeviceInfo.Name)
				NewPage.prevCameraDeviceName = NewPage.CameraDeviceInfo.Name
			end
		end)
	end
	
	local function updateAudioDevices(Text)
		-- upvalues: SoundService (upval), NewResult (upval), NewPage (copy), GetFFlagVoiceChatUILoggingModule (upval), NewResult1 (upval), createDeviceOptions (copy)
		local Success, Result, Result3, Result4 = pcall(function()
			-- upvalues: Text (copy), SoundService (upval)
			if Text == "Input" then
				return SoundService:GetInputDevices()
			else
				return SoundService:GetOutputDevices()
			end
		end)
		
		if Success and (Result and (Result3 and (Result4 and (#Result > 0 and (Result4 > 0 and (Result4 <= #Result and #Result == #Result3)))))) then
			if Result3[1] == "" then
				Result[1] = NewResult:Format("CoreScripts.InGameMenu.GameSettings.Default") .. " (" .. Result[1] .. ")"
			end
			NewPage[Text .. "DeviceNames"] = Result
			NewPage[Text .. "DeviceGuids"] = Result3
			NewPage[Text .. "DeviceIndex"] = Result4
		else
			if GetFFlagVoiceChatUILoggingModule() then
				NewResult1:warning("Errors in get {} device info", Text)
			end
			NewPage[Text .. "DeviceNames"] = {}
			NewPage[Text .. "DeviceGuids"] = {}
			NewPage[Text .. "DeviceIndex"] = 0
		end
		if NewPage[Text .. "DeviceSelector"] then
			NewPage[Text .. "DeviceSelector"]:UpdateOptions(Result)
			NewPage[Text .. "DeviceSelector"]:SetSelectionIndex(Result4)
		else
			createDeviceOptions(Text)
		end
	end
	
	local function updateVoiceChatDevices(Text)
		-- upvalues: GetFFlagVoiceChatUILoggingModule (upval), NewResult1 (upval), SoundService (upval), NewResult (upval), NewPage (copy), createDeviceOptions (copy)
		if Text ~= "Input" and Text ~= "Output" and GetFFlagVoiceChatUILoggingModule() then
			NewResult1:warning("{} is not supported in VoiceChat devices", Text)
		end
		local Success, Result, Result3, Result4 = pcall(function()
			-- upvalues: Text (copy), SoundService (upval)
			if Text == "Input" then
				return SoundService:GetInputDevices()
			else
				return SoundService:GetOutputDevices()
			end
		end)
		
		if Success and (Result and (Result3 and (Result4 and (#Result > 0 and (Result4 > 0 and (Result4 <= #Result and #Result == #Result3)))))) then
			if Result3[1] == "" then
				Result[1] = NewResult:Format("CoreScripts.InGameMenu.GameSettings.Default") .. " (" .. Result[1] .. ")"
			end
			NewPage[Text .. "DeviceNames"] = Result
			NewPage[Text .. "DeviceGuids"] = Result3
			NewPage[Text .. "DeviceIndex"] = Result4
		else
			if GetFFlagVoiceChatUILoggingModule() then
				if #Result > 0 then
					NewResult1:warning("Errors in get {} device info success: {}", Text, Success)
				else
					NewResult1:warning("Empty deviceNames list for {}", Text)
				end
			end
			NewPage[Text .. "DeviceNames"] = {}
			NewPage[Text .. "DeviceGuids"] = {}
			NewPage[Text .. "DeviceIndex"] = 0
		end
		if NewPage[Text .. "DeviceSelector"] then
			NewPage[Text .. "DeviceSelector"]:UpdateOptions(Result)
			NewPage[Text .. "DeviceSelector"]:SetSelectionIndex(Result4)
		else
			createDeviceOptions(Text)
		end
		if NewPage[Text .. "DeviceFrame"] then
			if #Result > 0 then
				NewPage[Text .. "DeviceFrame"].Visible = true
				
				return
			end
			NewPage[Text .. "DeviceFrame"].Visible = false
		end
	end
	
	local function updateCameraDevices()
		-- upvalues: VideoCaptureService (upval), FeatureSettingsHubVideoSystemDefault (upval), UserGameSettings (upval), NewPage (copy), createCameraDeviceOptions (copy)
		local CameraDevices = VideoCaptureService:GetCameraDevices()
		local CameraDeviceNames = {}
		local CameraDeviceGuids = {}
		local A = 1
		table.insert(CameraDeviceNames, FeatureSettingsHubVideoSystemDefault)
		table.insert(CameraDeviceGuids, "{DefaultDeviceGuid}")
		
		for i, CameraDevice in pairs(CameraDevices) do
			if i == UserGameSettings.DefaultCameraID then
				A = #CameraDeviceNames + 1
			end
			table.insert(CameraDeviceNames, CameraDevice)
			table.insert(CameraDeviceGuids, i)
		end
		NewPage.CameraDeviceNames = CameraDeviceNames
		NewPage.CameraDeviceGuids = CameraDeviceGuids
		NewPage.CameraDeviceIndex = 0
		
		if NewPage.CameraDeviceSelector then
			NewPage.CameraDeviceSelector:UpdateOptions(CameraDeviceNames)
		else
			createCameraDeviceOptions()
		end
		NewPage.CameraDeviceSelector:SetSelectionIndex(A)
	end
	
	local DeviceListChangedConnection = nil
	local DevicesChangedConnection = nil
	
	local function updateAudioOptions()
		-- upvalues: NewPage (copy), updateVoiceChatDevices (copy), GetFFlagEnableCrossExpVoiceFunction (upval), Default3 (upval), updateAudioDevices (copy)
		if NewPage.VoiceChatOptionsEnabled then
			updateVoiceChatDevices("Input")
			updateVoiceChatDevices("Output")
			
			return
		end
		if GetFFlagEnableCrossExpVoiceFunction() and Default3:getIsConnected() then
			updateAudioDevices("Input")
		end
		updateAudioDevices("Output")
	end
	
	local function setupDeviceChangedListener() --[[ Line: 4065 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: SoundService (upval), DeviceListChangedConnection (ref), NewPage (copy), updateAudioOptions (copy)
		if SoundService.DeviceListChanged then
			DeviceListChangedConnection = SoundService.DeviceListChanged:Connect(function()
				-- upvalues: NewPage (upval), updateAudioOptions (upval)
				if NewPage.PageOpen then
					updateAudioOptions()
				end
			end)
		end
	end
	
	local function setupVideoCameraDeviceChangedListener() --[[ Line: 4075 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: VideoCaptureService (upval), DevicesChangedConnection (ref), NewPage (copy), updateCameraDevices (copy)
		if VideoCaptureService.DevicesChanged then
			DevicesChangedConnection = VideoCaptureService.DevicesChanged:Connect(function()
				-- upvalues: NewPage (upval), updateCameraDevices (upval)
				if NewPage.PageOpen then
					updateCameraDevices()
				end
			end)
		end
	end
	
	local function teardownDeviceChangedListener() --[[ Line: 4085 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: SoundService (upval), DeviceListChangedConnection (ref)
		if SoundService.DeviceListChanged and DeviceListChangedConnection then
			DeviceListChangedConnection:Disconnect()
		end
	end
	
	local function teardownVideoCameraDeviceChangedListener()
		-- upvalues: VideoCaptureService (upval), DevicesChangedConnection (ref)
		if VideoCaptureService.DevicesChanged and DevicesChangedConnection then
			DevicesChangedConnection:Disconnect()
			DevicesChangedConnection = nil
		end
	end
	
	local HeartbeatConnection = nil
	local Connection = nil
	local Connection1 = nil
	
	local function setupUIScaleViewportChangedListener()
		-- upvalues: RUUserScalePreferenceAPIEngineFeature (upval), FFlagUIScaleEngineOptions (upval), HeartbeatConnection (ref), RunService (upval), NewPage (copy), refreshUIScaleRows (copy), Connection (ref), createUIScaleOptionsImpl (copy), Connection1 (ref), createUIScaleOptions (copy)
		if not RUUserScalePreferenceAPIEngineFeature then return end
		if FFlagUIScaleEngineOptions and not HeartbeatConnection then
			local Total = 0
			HeartbeatConnection = RunService.Heartbeat:Connect(function(DeltaTime: number)
				-- upvalues: Total (ref), NewPage (upval), refreshUIScaleRows (upval)
				Total += DeltaTime
				
				if Total >= 0.1 and NewPage.PageOpen then
					Total = 0
					refreshUIScaleRows()
				end
			end)
		end
		local function rebindToCurrentCamera()
			-- upvalues: Connection (upval), NewPage (upval), FFlagUIScaleEngineOptions (upval), refreshUIScaleRows (upval), createUIScaleOptionsImpl (upval), createUIScaleOptions (upval)
			if Connection then
				Connection:Disconnect()
				Connection = nil
			end
			local CurrentCamera = workspace.CurrentCamera
			
			if CurrentCamera then
				Connection = CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
					-- upvalues: NewPage (upval), FFlagUIScaleEngineOptions (upval), refreshUIScaleRows (upval), createUIScaleOptionsImpl (upval), createUIScaleOptions (upval)
					if NewPage.PageOpen then
						if FFlagUIScaleEngineOptions then
							refreshUIScaleRows()
							
							return
						end
						createUIScaleOptions()
					end
				end)
			end
		end
		
		rebindToCurrentCamera()
		Connection1 = workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(rebindToCurrentCamera)
	end
	
	local function teardownUIScaleViewportChangedListener() --[[ Line: 4148 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: HeartbeatConnection (ref), Connection (ref), Connection1 (ref), ScaledCeiled (ref), ScaledFloored (ref)
		if HeartbeatConnection then
			HeartbeatConnection:Disconnect()
			HeartbeatConnection = nil
		end
		if Connection then
			Connection:Disconnect()
			Connection = nil
		end
		if Connection1 then
			Connection1:Disconnect()
			Connection1 = nil
		end
		ScaledCeiled = nil
		ScaledFloored = nil
	end
	
	local function checkVoiceChatOptions() --[[ Line: 4168 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Default2 (upval), NewPage (copy)
		if Default2:VoiceChatAvailable() then
			NewPage.VoiceChatOptionsEnabled = true
		end
	end
	
	local function updateInputDeviceVisibility()
		-- upvalues: NewPage (copy), GetFFlagEnableCrossExpVoiceFunction (upval), Default3 (upval)
		local VoiceChatOptionsEnabled = NewPage.VoiceChatOptionsEnabled or GetFFlagEnableCrossExpVoiceFunction() and Default3:getIsConnected()
		
		if NewPage.InputDeviceFrame then
			NewPage.InputDeviceFrame.Visible = VoiceChatOptionsEnabled
		end
	end
	
	local Flag3 = false
	local Flag4 = not DifferentiateVoiceSelectorSystemAndUser and nil
	
	local function syncSelectorToVoiceState(p3) --[[ Line: 4188 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: NewPage (copy), Default2 (upval), Config4 (upval)
		local VoiceConnectDisconnectSelector = NewPage.VoiceConnectDisconnectSelector
		
		if not VoiceConnectDisconnectSelector then return end
		local VoiceToggleDisplayState = Default2:GetVoiceToggleDisplayState(p3)
		local Setting = if VoiceToggleDisplayState then Config4[VoiceToggleDisplayState] else nil
		
		if Setting and VoiceConnectDisconnectSelector:GetSelectedIndex() ~= Setting then
			VoiceConnectDisconnectSelector:SetSelectionIndex(Setting)
		end
	end
	
	local function createVoiceChatSelector()
		-- upvalues: VoiceSelectorAvailableAfterFae (upval), NewPage (copy), NewResult (upval), Default2 (upval), UtilityModule (upval), SettingsMenuLayoutOrder (upval), FFlagAddFromUserToIndexChangedModule1 (upval), Config4 (upval), DifferentiateVoiceSelectorSystemAndUser (upval), GetFIntDebounceDisconnectButtonDelayModule (upval), Flag4 (ref), FFlagVoiceRewarmTelemetry (upval), ConstantsModule1 (upval), VoiceSelectorIgnoreFailedStateDisconnect (upval), Flag3 (ref), ThrottleFunctionCallModule (upval), VoiceConnectSelectorDebounce (upval), DebounceModule (upval), VoiceChatSelectorReconnectFocus2Aegis2 (upval), GuiService (upval), DebounceVoiceSelectorIndexChange (upval), DeferProgrammaticChange (upval), syncSelectorToVoiceState (copy)
		if VoiceSelectorAvailableAfterFae and NewPage.VoiceConnectDisconnectFrame and NewPage.VoiceConnectDisconnectSelector then return end
		local FeatureGameDetailsLabelVoiceChat = NewResult:Format("Feature.GameDetails.Label.VoiceChat")
		local FeatureSettingsHubLabelDisconnected = NewResult:Format("Feature.SettingsHub.Label.Disconnected")
		local FeatureSettingsHubLabelConnected = NewResult:Format("Feature.SettingsHub.Label.Connected")
		local A: number = if Default2:VoiceChatEnded() then 1 else 2
		NewPage.VoiceConnectDisconnectFrame, _, NewPage.VoiceConnectDisconnectSelector = UtilityModule:AddNewRow(NewPage, FeatureGameDetailsLabelVoiceChat, "Selector", {
			FeatureSettingsHubLabelDisconnected,
			FeatureSettingsHubLabelConnected
		}, A)
		NewPage.VoiceConnectDisconnectFrame.LayoutOrder = SettingsMenuLayoutOrder.VoiceConnectDisconnectSelector
		local Service = Default2:getService()
		
		if FFlagAddFromUserToIndexChangedModule1 then
			syncSelectorToVoiceState(nil)
			NewPage.Displayed.Event:Connect(function()
				-- upvalues: NewPage (upval), Default2 (upval), Config4 (upval)
				local VoiceConnectDisconnectSelector = NewPage.VoiceConnectDisconnectSelector
				
				if not VoiceConnectDisconnectSelector then return end
				local VoiceToggleDisplayState = Default2:GetVoiceToggleDisplayState(nil)
				local Setting = if VoiceToggleDisplayState then Config4[VoiceToggleDisplayState] else nil
				
				if Setting and VoiceConnectDisconnectSelector:GetSelectedIndex() ~= Setting then
					VoiceConnectDisconnectSelector:SetSelectionIndex(Setting)
				end
			end)
		elseif Service and not DifferentiateVoiceSelectorSystemAndUser then
			Service.StateChanged:Connect(function(OldState, NewState)
				-- upvalues: VoiceSelectorAvailableAfterFae (upval), NewPage (upval), Default2 (upval)
				if VoiceSelectorAvailableAfterFae then
					if OldState == NewState then return end
					if NewState == Enum.VoiceChatState.Joined and NewPage.VoiceConnectDisconnectSelector:GetSelectedIndex() ~= 2 then
						NewPage.VoiceConnectDisconnectSelector:SetSelectionIndex(2)
						
						return
					end
					if (NewState == Enum.VoiceChatState.Ended or NewState == Enum.VoiceChatState.Failed or NewState == Enum.VoiceChatState.Idle) and NewPage.VoiceConnectDisconnectSelector:GetSelectedIndex() ~= 1 then
						NewPage.VoiceConnectDisconnectSelector:SetSelectionIndex(1)
						
						return
					end
				elseif OldState == NewState then
					return
				end
				if NewState == Enum.VoiceChatState.Joined then
					NewPage.VoiceConnectDisconnectSelector:SetSelectionIndex(2)
					
					return
				end
				if Default2:VoiceChatEnded() then
					NewPage.VoiceConnectDisconnectSelector:SetSelectionIndex(1)
				end
			end)
		end
		local v5: number = A
		local FIntDebounceDisconnectButtonDelayModule: number = GetFIntDebounceDisconnectButtonDelayModule()
		local IsFIntDebounceDisconnectButtonDelayModuleAbove = FIntDebounceDisconnectButtonDelayModule > 0
		
		local function v642(p3)
			-- upvalues: v5 (ref), DifferentiateVoiceSelectorSystemAndUser (upval), Flag4 (upval), FFlagVoiceRewarmTelemetry (upval), Default2 (upval), ConstantsModule1 (upval), VoiceSelectorIgnoreFailedStateDisconnect (upval), Flag3 (upval), NewPage (upval)
			if p3 == v5 then return end
			v5 = p3
			
			if DifferentiateVoiceSelectorSystemAndUser and Flag4 then return end
			if FFlagVoiceRewarmTelemetry then
				local ConnectDisconnectButtonAnalyticsData, ConnectDisconnectButtonAnalyticsData2, ConnectDisconnectButtonAnalyticsData3, ConnectDisconnectButtonAnalyticsData4 = Default2:GetConnectDisconnectButtonAnalyticsData(p3 == 2)
				Default2.Analytics:reportJoinVoiceButtonEventWithVoiceSessionId("clicked", ConnectDisconnectButtonAnalyticsData, ConnectDisconnectButtonAnalyticsData2, ConnectDisconnectButtonAnalyticsData3, ConnectDisconnectButtonAnalyticsData4, Default2.joinVoiceButtonContext)
			else
				Default2.Analytics:reportJoinVoiceButtonEventWithVoiceSessionId("clicked", Default2:GetConnectDisconnectButtonAnalyticsData(p3 == 2))
			end
			if p3 == 2 then
				Default2.pendingConnectionSource = ConstantsModule1.VOICE_CONNECTION_SOURCE.SETTINGS_TOGGLE_ON
				Default2:JoinVoice()
			elseif VoiceSelectorIgnoreFailedStateDisconnect then
				local Service = Default2:getService()
				local IsVoiceChatStateMatch: boolean = Service ~= nil and Service.VoiceChatState == Enum.VoiceChatState.Failed
				
				if not Default2:VoiceChatEnded() and not IsVoiceChatStateMatch then
					Default2.pendingDisconnectReason = ConstantsModule1.VOICE_DISCONNECT_REASON.USER_DISCONNECT
					Default2:Leave()
				end
			elseif not Default2:VoiceChatEnded() then
				Default2.pendingDisconnectReason = ConstantsModule1.VOICE_DISCONNECT_REASON.USER_DISCONNECT
				Default2:Leave()
			end
			if Flag3 then
				task.spawn(function()
					-- upvalues: p3 (copy), NewPage (upval)
					task.wait(0.5)
					
					if p3 ~= 1 then
						NewPage.VoiceConnectDisconnectSelector:SetSelectionIndex(1)
					end
				end)
			end
		end
		
		if FFlagAddFromUserToIndexChangedModule1 then
			local function v643(p3)
				-- upvalues: Default2 (upval), Flag3 (upval), NewPage (upval)
				Default2:UserToggleVoice(p3 == 2)
				
				if Flag3 and p3 ~= 1 then
					task.delay(0.5, function()
						-- upvalues: NewPage (upval)
						NewPage.VoiceConnectDisconnectSelector:SetSelectionIndex(1)
					end)
				end
			end
			
			local ThrottleFunctionCallModuleResult = if IsFIntDebounceDisconnectButtonDelayModuleAbove then ThrottleFunctionCallModule(FIntDebounceDisconnectButtonDelayModule, v643) else v643
			
			if VoiceConnectSelectorDebounce and IsFIntDebounceDisconnectButtonDelayModuleAbove then
				ThrottleFunctionCallModuleResult = DebounceModule(v643, FIntDebounceDisconnectButtonDelayModule)
			end
			NewPage.VoiceConnectDisconnectSelector.IndexChanged:connect(function(p3, p4)
				-- upvalues: ThrottleFunctionCallModuleResult (ref)
				if p4 then
					ThrottleFunctionCallModuleResult(p3)
				end
			end)
		else
			NewPage.VoiceConnectDisconnectSelector.IndexChanged:connect(if IsFIntDebounceDisconnectButtonDelayModuleAbove then ThrottleFunctionCallModule(FIntDebounceDisconnectButtonDelayModule, v642) else v642)
		end
		if VoiceChatSelectorReconnectFocus2Aegis2 then
			NewPage.VoiceConnectDisconnectFrame.SelectionChanged:Connect(function(_, SelectedCoreObject, p3)
				-- upvalues: FeatureGameDetailsLabelVoiceChat (copy), NewPage (upval), GuiService (upval)
				if p3 and SelectedCoreObject and SelectedCoreObject.Parent and SelectedCoreObject.Parent.Name == FeatureGameDetailsLabelVoiceChat .. "Frame" and p3.Name == "ImageButton" and NewPage.Active then
					GuiService.SelectedCoreObject = SelectedCoreObject
				end
			end)
		end
		Default2:subscribe("OnStateChanged", function(_, VoiceChatState)
			-- upvalues: FFlagAddFromUserToIndexChangedModule1 (upval), NewPage (upval), Default2 (upval), Config4 (upval), DifferentiateVoiceSelectorSystemAndUser (upval), Flag4 (upval), DebounceVoiceSelectorIndexChange (upval), DeferProgrammaticChange (upval)
			if FFlagAddFromUserToIndexChangedModule1 then
				local VoiceConnectDisconnectSelector = NewPage.VoiceConnectDisconnectSelector
				
				if not VoiceConnectDisconnectSelector then return end
				local VoiceToggleDisplayState = Default2:GetVoiceToggleDisplayState(VoiceChatState)
				local Setting = if VoiceToggleDisplayState then Config4[VoiceToggleDisplayState] else nil
				
				if Setting and VoiceConnectDisconnectSelector:GetSelectedIndex() ~= Setting then
					VoiceConnectDisconnectSelector:SetSelectionIndex(Setting)
				end
			else
				if DifferentiateVoiceSelectorSystemAndUser then
					Flag4 = true
					
					if DebounceVoiceSelectorIndexChange then
						if VoiceChatState == Enum.VoiceChatState.Joined and NewPage.VoiceConnectDisconnectSelector:GetSelectedIndex() ~= 2 then
							NewPage.VoiceConnectDisconnectSelector:SetSelectionIndex(2)
						end
					elseif VoiceChatState == Enum.VoiceChatState.Joined then
						NewPage.VoiceConnectDisconnectSelector:SetSelectionIndex(2)
					end
				end
				if DebounceVoiceSelectorIndexChange then
					if VoiceChatState == Enum.VoiceChatState.Failed and NewPage.VoiceConnectDisconnectSelector:GetSelectedIndex() ~= 1 then
						NewPage.VoiceConnectDisconnectSelector:SetSelectionIndex(1)
					end
				elseif VoiceChatState == Enum.VoiceChatState.Failed then
					NewPage.VoiceConnectDisconnectSelector:SetSelectionIndex(1)
				end
				if DifferentiateVoiceSelectorSystemAndUser then
					if DeferProgrammaticChange then
						task.defer(function()
							-- upvalues: Flag4 (upval)
							Flag4 = false
						end)
						
						return
					end
					Flag4 = false
				end
			end
		end)
		Default2:subscribe("OnRequestMicPermissionRejected", function()
			-- upvalues: Flag3 (upval), FFlagAddFromUserToIndexChangedModule1 (upval), NewPage (upval), Default2 (upval), Config4 (upval), DifferentiateVoiceSelectorSystemAndUser (upval), Flag4 (upval), DeferProgrammaticChange (upval)
			task.spawn(function()
				-- upvalues: Flag3 (upval), FFlagAddFromUserToIndexChangedModule1 (upval), NewPage (upval), Default2 (upval), Config4 (upval), DifferentiateVoiceSelectorSystemAndUser (upval), Flag4 (upval), DeferProgrammaticChange (upval)
				task.wait(0.5)
				Flag3 = true
				
				if FFlagAddFromUserToIndexChangedModule1 then
					local VoiceConnectDisconnectSelector = NewPage.VoiceConnectDisconnectSelector
					
					if not VoiceConnectDisconnectSelector then return end
					local VoiceToggleDisplayState = Default2:GetVoiceToggleDisplayState(nil)
					local Setting = if VoiceToggleDisplayState then Config4[VoiceToggleDisplayState] else nil
					
					if Setting and VoiceConnectDisconnectSelector:GetSelectedIndex() ~= Setting then
						VoiceConnectDisconnectSelector:SetSelectionIndex(Setting)
					end
				else
					if DifferentiateVoiceSelectorSystemAndUser then
						Flag4 = true
					end
					NewPage.VoiceConnectDisconnectSelector:SetSelectionIndex(1)
					
					if DifferentiateVoiceSelectorSystemAndUser then
						if DeferProgrammaticChange then
							task.defer(function()
								-- upvalues: Flag4 (upval)
								Flag4 = false
							end)
							
							return
						end
						Flag4 = false
					end
				end
			end)
		end)
	end
	
	local function createVRComfortSettingOptions()
		-- upvalues: NewResult (upval), GameSettings (upval), NewPage (copy), UtilityModule (upval), SettingsMenuLayoutOrder (upval)
		local EnumItems = Enum.VRComfortSetting:GetEnumItems()
		local Map = {
			title = "CoreScripts.InGameMenu.PageTitle.VRComfortSettings",
			description = "CoreScripts.InGameMenu.GameSettings.ComfortSettingsDescription",
			["Enum.VRComfortSetting.Comfort"] = "CoreScripts.InGameMenu.GameSettings.ComfortSettingComfort",
			["Enum.VRComfortSetting.Normal"] = "CoreScripts.InGameMenu.GameSettings.ComfortSettingNormal",
			["Enum.VRComfortSetting.Expert"] = "CoreScripts.InGameMenu.GameSettings.ComfortSettingExpert",
			["Enum.VRComfortSetting.Custom"] = "CoreScripts.InGameMenu.GameSettings.ComfortSettingCustom",
			vignetteEnabled = "CoreScripts.InGameMenu.GameSettings.VignetteEnabled",
			steppedRotationEnabled = "CoreScripts.InGameMenu.GameSettings.VRSteppedRotationEnabled",
			thirdPersonFixedCamEnabled = "CoreScripts.InGameMenu.GameSettings.VRThirdPersonFixedCamEnabled",
			on = "InGame.CommonUI.Label.On",
			off = "InGame.CommonUI.Label.Off"
		}
		local FormatResults = {}
		
		for i, EnumItem in ipairs(EnumItems) do
			FormatResults[i] = NewResult:Format(Map[tostring(EnumItem)])
		end
		NewPage.VRComfortSettingFrame, NewPage.VRComfortSettingLabel, NewPage.VRComfortSettingSelector = UtilityModule:AddNewRow(NewPage, NewResult:Format("CoreScripts.InGameMenu.PageTitle.VRComfortSettings"), "Selector", FormatResults, table.find(EnumItems, GameSettings.VRComfortSetting), nil, NewResult:Format("CoreScripts.InGameMenu.GameSettings.ComfortSettingsDescription"))
		NewPage.VRComfortSettingFrame.LayoutOrder = SettingsMenuLayoutOrder.VRComfortSettingFrame
		NewPage.VRVignetteEnabledFrame, NewPage.VRVignetteEnabledLabel, NewPage.VRVignetteEnabledSelector = UtilityModule:AddNewRow(NewPage, NewResult:Format("CoreScripts.InGameMenu.GameSettings.VignetteEnabled"), "Selector", {
			NewResult:Format("InGame.CommonUI.Label.On"),
			NewResult:Format("InGame.CommonUI.Label.Off")
		}, if GameSettings.VignetteEnabled then 1 else 2)
		NewPage.VRVignetteEnabledFrame.LayoutOrder = SettingsMenuLayoutOrder.VRVignetteEnabledFrame
		NewPage.VRSteppedRotationEnabledFrame, NewPage.VRSteppedRotationEnabledLabel, NewPage.VRSteppedRotationEnabledSelector = UtilityModule:AddNewRow(NewPage, NewResult:Format("CoreScripts.InGameMenu.GameSettings.VRSteppedRotationEnabled"), "Selector", {
			NewResult:Format("InGame.CommonUI.Label.On"),
			NewResult:Format("InGame.CommonUI.Label.Off")
		}, if GameSettings.VRSmoothRotationEnabled then 2 else 1)
		NewPage.VRSteppedRotationEnabledFrame.LayoutOrder = SettingsMenuLayoutOrder.VRSteppedRotationEnabledFrame
		NewPage.VRThirdPersonFixedCamEnabledFrame, NewPage.VRThirdPersonFixedCamEnabledLabel, NewPage.VRThirdPersonFixedCamEnabledSelector = UtilityModule:AddNewRow(NewPage, NewResult:Format("CoreScripts.InGameMenu.GameSettings.VRThirdPersonFixedCamEnabled"), "Selector", {
			NewResult:Format("InGame.CommonUI.Label.On"),
			NewResult:Format("InGame.CommonUI.Label.Off")
		}, if GameSettings.VRThirdPersonFollowCamEnabled then 2 else 1)
		NewPage.VRThirdPersonFixedCamEnabledFrame.LayoutOrder = SettingsMenuLayoutOrder.VRThirdPersonFixedCamEnabledFrame
		
		local function v663(VRComfortSetting)
			-- upvalues: NewPage (upval)
			if VRComfortSetting == Enum.VRComfortSetting.Custom then
				NewPage.VRVignetteEnabledSelector:SetZIndex(2)
				NewPage.VRVignetteEnabledLabel.ZIndex = 2
				NewPage.VRVignetteEnabledSelector:SetInteractable(true)
				NewPage.VRSteppedRotationEnabledSelector:SetZIndex(2)
				NewPage.VRSteppedRotationEnabledLabel.ZIndex = 2
				NewPage.VRSteppedRotationEnabledSelector:SetInteractable(true)
				NewPage.VRThirdPersonFixedCamEnabledSelector:SetZIndex(2)
				NewPage.VRThirdPersonFixedCamEnabledLabel.ZIndex = 2
				NewPage.VRThirdPersonFixedCamEnabledSelector:SetInteractable(true)
			else
				NewPage.VRVignetteEnabledSelector:SetZIndex(1)
				NewPage.VRVignetteEnabledLabel.ZIndex = 1
				NewPage.VRVignetteEnabledSelector:SetInteractable(false)
				NewPage.VRSteppedRotationEnabledSelector:SetZIndex(1)
				NewPage.VRSteppedRotationEnabledLabel.ZIndex = 1
				NewPage.VRSteppedRotationEnabledSelector:SetInteractable(false)
				NewPage.VRThirdPersonFixedCamEnabledSelector:SetZIndex(1)
				NewPage.VRThirdPersonFixedCamEnabledLabel.ZIndex = 1
				NewPage.VRThirdPersonFixedCamEnabledSelector:SetInteractable(false)
			end
		end
		
		NewPage.VRComfortSettingSelector.IndexChanged:connect(function(p3)
			-- upvalues: EnumItems (copy), GameSettings (upval), v663 (copy)
			local EnumItem = EnumItems[p3]
			GameSettings.VRComfortSetting = EnumItem
			v663(EnumItem)
		end)
		v663(GameSettings.VRComfortSetting)
		NewPage.VRVignetteEnabledSelector.IndexChanged:connect(function(p3)
			-- upvalues: GameSettings (upval)
			if GameSettings.VRComfortSetting == Enum.VRComfortSetting.Custom then
				GameSettings.VignetteEnabledCustomOption = p3 == 1
			end
		end)
		NewPage.VRSteppedRotationEnabledSelector.IndexChanged:connect(function(p3)
			-- upvalues: GameSettings (upval)
			if GameSettings.VRComfortSetting == Enum.VRComfortSetting.Custom then
				GameSettings.VRSmoothRotationEnabledCustomOption = p3 == 2
			end
		end)
		NewPage.VRThirdPersonFixedCamEnabledSelector.IndexChanged:connect(function(p3)
			-- upvalues: GameSettings (upval)
			if GameSettings.VRComfortSetting == Enum.VRComfortSetting.Custom then
				GameSettings.VRThirdPersonFollowCamEnabledCustomOption = p3 == 2
			end
		end)
		GameSettings:GetPropertyChangedSignal("VRComfortSetting"):Connect(function()
			-- upvalues: EnumItems (copy), GameSettings (upval), NewPage (upval)
			local FoundIndex: number? = table.find(EnumItems, GameSettings.VRComfortSetting)
			
			if NewPage.VRComfortSettingSelector:GetSelectedIndex() ~= FoundIndex then
				NewPage.VRComfortSettingSelector:SetSelectionIndex(FoundIndex)
			end
		end)
		GameSettings:GetPropertyChangedSignal("VignetteEnabled"):Connect(function()
			-- upvalues: GameSettings (upval), NewPage (upval)
			local SelectedIndex: number = if GameSettings.VignetteEnabled then 1 else 2
			
			if NewPage.VRVignetteEnabledSelector:GetSelectedIndex() ~= SelectedIndex then
				NewPage.VRVignetteEnabledSelector:SetSelectionIndex(SelectedIndex)
			end
		end)
		GameSettings:GetPropertyChangedSignal("VRSmoothRotationEnabled"):Connect(function()
			-- upvalues: GameSettings (upval), NewPage (upval)
			local SelectedIndex: number = if GameSettings.VRSmoothRotationEnabled then 2 else 1
			
			if NewPage.VRSteppedRotationEnabledSelector:GetSelectedIndex() ~= SelectedIndex then
				NewPage.VRSteppedRotationEnabledSelector:SetSelectionIndex(SelectedIndex)
			end
		end)
		GameSettings:GetPropertyChangedSignal("VRThirdPersonFollowCamEnabled"):Connect(function()
			-- upvalues: GameSettings (upval), NewPage (upval)
			local SelectedIndex: number = if GameSettings.VRThirdPersonFollowCamEnabled then 2 else 1
			
			if NewPage.VRThirdPersonFixedCamEnabledSelector:GetSelectedIndex() ~= SelectedIndex then
				NewPage.VRThirdPersonFixedCamEnabledSelector:SetSelectionIndex(SelectedIndex)
			end
		end)
	end
	
	local function createVRSafetyBubbleModeOptions()
		-- upvalues: NewResult (upval), GameSettings (upval), NewPage (copy), UtilityModule (upval), SettingsMenuLayoutOrder (upval)
		local EnumItems = Enum.VRSafetyBubbleMode:GetEnumItems()
		local Map = {
			title = "CoreScripts.InGameMenu.GameSettings.SafetyBubbleModeTitle",
			description = "CoreScripts.InGameMenu.GameSettings.SafetyBubbleModeDescription",
			["Enum.VRSafetyBubbleMode.NoOne"] = "CoreScripts.InGameMenu.GameSettings.SafetyBubbleModeNoOne",
			["Enum.VRSafetyBubbleMode.OnlyFriends"] = "CoreScripts.InGameMenu.GameSettings.SafetyBubbleModeOnlyFriends",
			["Enum.VRSafetyBubbleMode.Anyone"] = "CoreScripts.InGameMenu.GameSettings.SafetyBubbleModeAnyone"
		}
		local FormatResults = {}
		
		for i, EnumItem in ipairs(EnumItems) do
			FormatResults[i] = NewResult:Format(Map[tostring(EnumItem)])
		end
		local FoundIndex: number? = table.find(EnumItems, GameSettings.VRSafetyBubbleMode)
		task.defer(function()
			-- upvalues: NewPage (upval), UtilityModule (upval), NewResult (upval), FormatResults (copy), FoundIndex (copy), SettingsMenuLayoutOrder (upval), EnumItems (copy), GameSettings (upval)
			NewPage.VRSafetyBubbleModeFrame, NewPage.VRSafetyBubbleModeLabel, NewPage.VRSafetyBubbleModeSelector = UtilityModule:AddNewRow(NewPage, NewResult:Format("CoreScripts.InGameMenu.GameSettings.SafetyBubbleModeTitle"), "DropDown", FormatResults, FoundIndex, nil, NewResult:Format("CoreScripts.InGameMenu.GameSettings.SafetyBubbleModeDescription"))
			NewPage.VRSafetyBubbleModeFrame.LayoutOrder = SettingsMenuLayoutOrder.VRSafetyBubbleModeFrame
			NewPage.VRSafetyBubbleModeSelector.IndexChanged:connect(function(p3)
				-- upvalues: EnumItems (upval), GameSettings (upval)
				GameSettings.VRSafetyBubbleMode = EnumItems[p3]
			end)
			GameSettings:GetPropertyChangedSignal("VRSafetyBubbleMode"):Connect(function()
				-- upvalues: EnumItems (upval), GameSettings (upval), NewPage (upval)
				local FoundIndex: number? = table.find(EnumItems, GameSettings.VRSafetyBubbleMode)
				
				if NewPage.VRSafetyBubbleModeSelector:GetSelectedIndex() ~= FoundIndex then
					NewPage.VRSafetyBubbleModeSelector:SetSelectionIndex(FoundIndex)
				end
			end)
		end)
	end
	
	NewPage.VoiceChatOptionsEnabled = false
	local EventConnection = nil
	local EventConnection1 = nil
	local Callback2: (() -> ())? = nil
	
	if game:GetEngineFeature("VoiceChatSupported") then
		spawn(function()
			-- upvalues: HideVoiceChatSelectorForFaeAegis2 (upval), Default2 (upval), createVoiceChatSelector (copy), IsVoiceFocusedFunction (upval), NewPage (copy), ObserveIsVoiceFocusedFunction (upval), FFlagVoiceVolumeControlsEnableVoiceChatVolumeSliderModule (upval), VoiceVolumeControlsFixSliderVisibilityOnEligibleGames (upval), VoiceVolumeControlsSuppressInExperienceUiForPartyVoice (upval), GetFFlagEnableCrossExpVoiceFunction (upval), GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoiceFunction (upval), VoiceVolumeControlsEligibility (upval), NewResult1 (upval), VoiceSelectorAvailableAfterFae (upval), GetFFlagEnableUniveralVoiceToastsModule (upval), FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToastModule (upval), FFlagAddFromUserToIndexChangedModule1 (upval), Config4 (upval), DifferentiateVoiceSelectorSystemAndUser (upval), DeferProgrammaticChange (upval), Flag4 (ref), GetFFlagVoiceChatUILoggingModule (upval), checkVoiceChatOptions (copy)
			if (not HideVoiceChatSelectorForFaeAegis2 and Default2:EligibleForFaeUpsell() or Default2:IsSeamlessVoice()) and Default2:verifyUniverseAndPlaceCanUseVoice() then
				createVoiceChatSelector()
				
				if IsVoiceFocusedFunction() and NewPage.VoiceConnectDisconnectFrame then
					NewPage.VoiceConnectDisconnectFrame.Visible = false
				end
				ObserveIsVoiceFocusedFunction(function(p3)
					-- upvalues: NewPage (upval)
					if p3 then
						if NewPage.VoiceConnectDisconnectFrame then
							NewPage.VoiceConnectDisconnectFrame.Visible = false
						end
					elseif NewPage.VoiceConnectDisconnectFrame then
						NewPage.VoiceConnectDisconnectFrame.Visible = true
					end
				end)
			end
			Default2:asyncInit():andThen(function()
				-- upvalues: Default2 (upval), NewPage (upval), FFlagVoiceVolumeControlsEnableVoiceChatVolumeSliderModule (upval), VoiceVolumeControlsFixSliderVisibilityOnEligibleGames (upval), VoiceVolumeControlsSuppressInExperienceUiForPartyVoice (upval), GetFFlagEnableCrossExpVoiceFunction (upval), GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoiceFunction (upval), IsVoiceFocusedFunction (upval), VoiceVolumeControlsEligibility (upval), NewResult1 (upval), ObserveIsVoiceFocusedFunction (upval), VoiceSelectorAvailableAfterFae (upval), createVoiceChatSelector (upval), GetFFlagEnableUniveralVoiceToastsModule (upval), FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToastModule (upval), FFlagAddFromUserToIndexChangedModule1 (upval), Config4 (upval), DifferentiateVoiceSelectorSystemAndUser (upval), DeferProgrammaticChange (upval), Flag4 (upval), checkVoiceChatOptions (upval)
				VoiceChatService = Default2:getService()
				checkVoiceChatOptions()
				if FFlagVoiceVolumeControlsEnableVoiceChatVolumeSliderModule and NewPage.VoiceChatVolumeFrame then
					local function updateVoiceChatVolumeVisibility(p3) --[[ Line: 4638 | Recovered 4 calls inlined by the compiler ]]
						-- upvalues: Default2 (upval), VoiceVolumeControlsFixSliderVisibilityOnEligibleGames (upval), VoiceVolumeControlsSuppressInExperienceUiForPartyVoice (upval), GetFFlagEnableCrossExpVoiceFunction (upval), GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoiceFunction (upval), IsVoiceFocusedFunction (upval), NewPage (upval), VoiceVolumeControlsEligibility (upval), NewResult1 (upval)
						local Success, Result = pcall(function()
							-- upvalues: Default2 (upval), VoiceVolumeControlsFixSliderVisibilityOnEligibleGames (upval), p3 (copy), VoiceVolumeControlsSuppressInExperienceUiForPartyVoice (upval), GetFFlagEnableCrossExpVoiceFunction (upval), GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoiceFunction (upval), IsVoiceFocusedFunction (upval), NewPage (upval), VoiceVolumeControlsEligibility (upval)
							local VoiceChatService1 = game:GetService("VoiceChatService")
							local Service = Default2:getService()
							local IsJoinedMatch = (VoiceVolumeControlsFixSliderVisibilityOnEligibleGames and p3 or Service and Service.VoiceChatState) == Enum.VoiceChatState.Joined
							local UseNewAudioApi = VoiceChatService1 and VoiceChatService1.UseNewAudioApi
							local IsVoiceFocused = VoiceVolumeControlsSuppressInExperienceUiForPartyVoice and (GetFFlagEnableCrossExpVoiceFunction() and (GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoiceFunction() and IsVoiceFocusedFunction()))
							NewPage.VoiceChatVolumeFrame.Visible = VoiceVolumeControlsEligibility.isVoiceChatVolumeSliderVisible(IsJoinedMatch, UseNewAudioApi) and not IsVoiceFocused
						end)
						
						if not Success then
							NewResult1:debug("[GameSettings] updateVoiceChatVolumeVisibility ERROR:", Result)
						end
					end
					
					local v5 = nil
					updateVoiceChatVolumeVisibility(v5)
					if VoiceVolumeControlsSuppressInExperienceUiForPartyVoice and GetFFlagEnableCrossExpVoiceFunction() and GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoiceFunction() then
						ObserveIsVoiceFocusedFunction(function()
							-- upvalues: Default2 (upval), VoiceVolumeControlsFixSliderVisibilityOnEligibleGames (upval), VoiceVolumeControlsSuppressInExperienceUiForPartyVoice (upval), GetFFlagEnableCrossExpVoiceFunction (upval), GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoiceFunction (upval), IsVoiceFocusedFunction (upval), NewPage (upval), VoiceVolumeControlsEligibility (upval), NewResult1 (upval), updateVoiceChatVolumeVisibility (copy)
							local v6 = nil
							updateVoiceChatVolumeVisibility(v6)
						end)
					end
					if VoiceVolumeControlsFixSliderVisibilityOnEligibleGames then
						Default2:subscribe("OnStateChanged", function(_, p3)
							-- upvalues: Default2 (upval), VoiceVolumeControlsFixSliderVisibilityOnEligibleGames (upval), VoiceVolumeControlsSuppressInExperienceUiForPartyVoice (upval), GetFFlagEnableCrossExpVoiceFunction (upval), GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoiceFunction (upval), IsVoiceFocusedFunction (upval), NewPage (upval), VoiceVolumeControlsEligibility (upval), NewResult1 (upval), updateVoiceChatVolumeVisibility (copy)
							updateVoiceChatVolumeVisibility(p3)
						end)
					else
						local Service = Default2:getService()
						
						if Service then
							Service.StateChanged:Connect(function()
								-- upvalues: Default2 (upval), VoiceVolumeControlsFixSliderVisibilityOnEligibleGames (upval), VoiceVolumeControlsSuppressInExperienceUiForPartyVoice (upval), GetFFlagEnableCrossExpVoiceFunction (upval), GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoiceFunction (upval), IsVoiceFocusedFunction (upval), NewPage (upval), VoiceVolumeControlsEligibility (upval), NewResult1 (upval), updateVoiceChatVolumeVisibility (copy)
								local v6 = nil
								updateVoiceChatVolumeVisibility(v6)
							end)
						end
					end
				end
				if VoiceSelectorAvailableAfterFae and Default2:UserVoiceEnabled() and Default2:verifyUniverseAndPlaceCanUseVoice() then
					createVoiceChatSelector()
				end
				if not GetFFlagEnableUniveralVoiceToastsModule() then
					Default2:CheckAndShowNotAudiblePrompt()
					local IsVoiceFocused = VoiceVolumeControlsSuppressInExperienceUiForPartyVoice and (GetFFlagEnableCrossExpVoiceFunction() and (GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoiceFunction() and IsVoiceFocusedFunction()))
					
					if FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToastModule and not IsVoiceFocused then
						Default2:ShowNotAudiblePromptVoiceChatVolume()
					end
				end
				if FFlagAddFromUserToIndexChangedModule1 then
					local VoiceConnectDisconnectSelector = NewPage.VoiceConnectDisconnectSelector
					
					if not VoiceConnectDisconnectSelector then return end
					local VoiceToggleDisplayState = Default2:GetVoiceToggleDisplayState(nil)
					local Setting = if VoiceToggleDisplayState then Config4[VoiceToggleDisplayState] else nil
					
					if Setting and VoiceConnectDisconnectSelector:GetSelectedIndex() ~= Setting then
						VoiceConnectDisconnectSelector:SetSelectionIndex(Setting)
					end
				elseif DifferentiateVoiceSelectorSystemAndUser and DeferProgrammaticChange then
					Flag4 = true
					NewPage.VoiceConnectDisconnectSelector:SetSelectionIndex(2)
					task.defer(function()
						-- upvalues: Flag4 (upval)
						Flag4 = false
					end)
				else
					NewPage.VoiceConnectDisconnectSelector:SetSelectionIndex(2)
				end
			end):catch(function()
				-- upvalues: GetFFlagVoiceChatUILoggingModule (upval), NewResult1 (upval), GetFFlagEnableUniveralVoiceToastsModule (upval), Default2 (upval)
				if GetFFlagVoiceChatUILoggingModule() then
					NewResult1:warning("Failed to init VoiceChatServiceManager")
				end
				if not GetFFlagEnableUniveralVoiceToastsModule() then
					Default2:CheckAndShowPermissionPrompt()
				end
			end)
		end)
	end
	if GetFFlagEnableCrossExpVoiceFunction() and (not IsInExperienceUIVREnabled or not IsSpatialFunction()) then
		EventConnection = Default3.ExperienceJoined.Event:Connect(function()
			-- upvalues: NewPage (copy), GetFFlagEnableCrossExpVoiceFunction (upval), Default3 (upval), Config1 (upval)
			local VoiceChatOptionsEnabled = NewPage.VoiceChatOptionsEnabled or GetFFlagEnableCrossExpVoiceFunction() and Default3:getIsConnected()
			
			if NewPage[Config1.Input .. "DeviceFrame"] then
				NewPage[Config1.Input .. "DeviceFrame"].Visible = VoiceChatOptionsEnabled
			end
		end)
		EventConnection1 = Default3.ExperienceLeft.Event:Connect(function()
			-- upvalues: NewPage (copy), GetFFlagEnableCrossExpVoiceFunction (upval), Default3 (upval), Config1 (upval)
			local VoiceChatOptionsEnabled = NewPage.VoiceChatOptionsEnabled or GetFFlagEnableCrossExpVoiceFunction() and Default3:getIsConnected()
			
			if NewPage[Config1.Input .. "DeviceFrame"] then
				NewPage[Config1.Input .. "DeviceFrame"].Visible = VoiceChatOptionsEnabled
			end
		end)
		
		Callback2 = function()
			-- upvalues: EventConnection (ref), EventConnection1 (ref)
			if EventConnection then
				EventConnection:Disconnect()
				EventConnection = nil
			end
			if EventConnection1 then
				EventConnection1:Disconnect()
				EventConnection1 = nil
			end
		end
	end
	NewPage.VideoOptionsEnabled = false
	local Connection2 = nil
	
	local function v252() --[[ Line: 4756 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Connection2 (ref)
		if Connection2 then
			Connection2:disconnect()
			Connection2 = nil
		end
	end
	
	if GetFFlagSelfViewCameraSettingsFunction() and (not IsInExperienceUIVREnabled or not IsSpatialFunction()) then
		local function v248(p3)
			-- upvalues: NewPage (copy)
			NewPage.VideoOptionsEnabled = p3.hasCameraPermissions
		end
		
		if IsCamEnabledForUserAndPlaceModule() then
			GetCamMicPermissionsModule(v248, { Default.Permissions.CAMERA_ACCESS }, true)
			
			if Connection2 then
				Connection2:disconnect()
			end
			Connection2 = CameraDevicePermissionGrantedSignalModule:connect(function()
				-- upvalues: NewPage (copy), updateCameraDevices (copy), VideoCaptureService (upval), DevicesChangedConnection (ref), setupVideoCameraDeviceChangedListener (copy)
				NewPage.VideoOptionsEnabled = true
				updateCameraDevices()
				setupVideoCameraDeviceChangedListener()
			end)
		end
	end
	if not IsInExperienceUIVREnabled then
		createCameraModeOptions(not IsEnabled and (UserInputService.TouchEnabled or (UserInputService.MouseEnabled or UserInputService.KeyboardEnabled)))
	end
	local function v253() --[[ Line: 4796 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: GameSettings (upval), createGamepadOptions (copy)
		if GameSettings.IsUsingGamepadCameraSensitivity then
			createGamepadOptions()
		else
			local Connection = nil
			Connection = GameSettings:GetPropertyChangedSignal("IsUsingGamepadCameraSensitivity"):connect(function()
				-- upvalues: GameSettings (upval), Connection (ref), createGamepadOptions (upval)
				if GameSettings.IsUsingGamepadCameraSensitivity then
					if Connection then
						Connection:disconnect()
					end
					createGamepadOptions()
				end
			end)
		end
	end
	
	if UserInputService.MouseEnabled then
		createMouseOptions()
	elseif UserInputService.GamepadEnabled then
		v253()
	else
		local GamepadConnectedConnection = nil
		GamepadConnectedConnection = UserInputService.GamepadConnected:connect(function()
			-- upvalues: GamepadConnectedConnection (ref), GameSettings (upval), createGamepadOptions (copy)
			if GamepadConnectedConnection then
				GamepadConnectedConnection:disconnect()
			end
			if GameSettings.IsUsingGamepadCameraSensitivity then
				createGamepadOptions()
			else
				local Connection = nil
				Connection = GameSettings:GetPropertyChangedSignal("IsUsingGamepadCameraSensitivity"):connect(function()
					-- upvalues: GameSettings (upval), Connection (ref), createGamepadOptions (upval)
					if GameSettings.IsUsingGamepadCameraSensitivity then
						if Connection then
							Connection:disconnect()
						end
						createGamepadOptions()
					end
				end)
			end
		end)
	end
	if not IsInExperienceUIVREnabled then
		if GameSettings.IsUsingCameraYInverted then
			createCameraInvertedOptions()
		else
			local ChangedConnection = nil
			ChangedConnection = GameSettings.Changed:connect(function(p3)
				-- upvalues: GameSettings (upval), ChangedConnection (ref), createCameraInvertedOptions (copy)
				if p3 == "IsUsingCameraYInverted" and GameSettings.IsUsingCameraYInverted then
					ChangedConnection:disconnect()
					createCameraInvertedOptions()
				end
			end)
		end
	end
	if IsInExperienceUIVREnabled then
		if IsSpatialFunction() then
			createVRComfortSettingOptions()
			createVRSafetyBubbleModeOptions()
		else
			createCameraModeOptions(not IsEnabled and (UserInputService.TouchEnabled or (UserInputService.MouseEnabled or UserInputService.KeyboardEnabled)))
			
			if GameSettings.IsUsingCameraYInverted then
				createCameraInvertedOptions()
			else
				local ChangedConnection1 = nil
				ChangedConnection1 = GameSettings.Changed:connect(function(p3)
					-- upvalues: GameSettings (upval), ChangedConnection1 (ref), createCameraInvertedOptions (copy)
					if p3 == "IsUsingCameraYInverted" and GameSettings.IsUsingCameraYInverted then
						ChangedConnection1:disconnect()
						createCameraInvertedOptions()
					end
				end)
			end
			createReducedMotionOptions()
			createPreferredTransparencyOptions()
		end
	end
	createVolumeOptions()
	
	if FFlagVoiceVolumeControlsEnableVoiceChatVolumeSliderModule then
		createVoiceChatVolumeOptions()
	end
	if FFlagVoiceVolumeControlsEnableVoiceVolumeImpressionsTelemetry and FFlagVoiceVolumeControlsEnableVoiceChatVolumeSliderModule then
		local Flag1 = false
		NewPage.Displayed.Event:Connect(function()
			-- upvalues: Flag1 (ref), NewPage (copy), Default2 (upval)
			Flag1 = true
			
			if NewPage.VoiceChatVolumeFrame and NewPage.VoiceChatVolumeFrame.Visible then
				Default2:RecordGameSettingsOpened()
			end
		end)
		NewPage.Hidden.Event:Connect(function()
			-- upvalues: Flag1 (ref)
			Flag1 = false
		end)
		NewPage.VoiceChatVolumeFrame:GetPropertyChangedSignal("Visible"):Connect(function()
			-- upvalues: NewPage (copy), Flag1 (ref), Default2 (upval)
			if NewPage.VoiceChatVolumeFrame.Visible and Flag1 then
				Default2:RecordGameSettingsOpened()
			end
		end)
	end
	if HasPartyVoiceVolume then
		createPartyVoiceVolumeOptions()
	end
	if FFlagFriendsCallingCallVolumeSliderModule then
		createCallVolumeOptions()
	end
	createHapticsToggle()
	createGraphicsOptions()
	
	if ShowAntiHarassmentSettings and GetFFlagEnablePlayerNamesEnabledSettingModule() then
		createPlayerNamesEnabledOptions()
	end
	if game:GetEngineFeature("InExperiencePlayerChoiceToggle") then
		PlayerChoiceTranslationSettingInitializerModule(NewPage, SettingsMenuLayoutOrder, reportSettingsChangeForAnalytics)
	end
	if not IsInExperienceUIVREnabled then
		createReducedMotionOptions()
		createPreferredTransparencyOptions()
	end
	createPreferredTextSizeOptions()
	
	if FFlagUIScaleEngineOptions then
		createUIScaleRows()
	elseif RUUserScalePreferenceAPIEngineFeature then
		createUIScaleOptions()
	end
	createUiNavigationKeyBindOptions()
	
	if not CachedPolicyServiceModule:IsSubjectToChinaPolicies() then
		createPerformanceStatsOptions()
	end
	if Inverted1 then
		createMicroProfilerOptions()
	end
	if IsEnabled and GetAppFeaturePoliciesFunction().getSupportsOverscan() then
		createOverscanOption()
	end
	if ShowAntiHarassmentSettings and FFlagBadgeVisibilitySettingEnabled then
		spawn(function()
			-- upvalues: PlayerPermissionsModule (upval), LocalPlayer (upval), RobloxTranslatorModule (upval), UpdateVisibilitySettingsCopy (upval), NewPage (copy), UtilityModule (upval), SettingsMenuLayoutOrder (upval), GameSettings (upval)
			local A: number = if PlayerPermissionsModule.IsPlayerInExperienceNameEnabledAsync(LocalPlayer) then 1 else 2
			local FeatureSettingsHubLabelShow = RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.Label.Show")
			local FeatureSettingsHubLabelHide = RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.Label.Hide")
			NewPage.badgeVisibleRow, NewPage.badgeVisibleFrame, NewPage.badgeVisibleSelector = UtilityModule:AddNewRow(NewPage, if UpdateVisibilitySettingsCopy then RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.GameSettings.MyBadges") else RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.GameSettings.DisplayBadges"), "Selector", { FeatureSettingsHubLabelHide, FeatureSettingsHubLabelShow }, A, nil, (RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.Description.PeoplesNames")))
			NewPage.badgeVisibleRow.LayoutOrder = SettingsMenuLayoutOrder.BadgeVisibilityFrame
			NewPage.badgeVisibleSelector.IndexChanged:connect(function(p3)
				-- upvalues: GameSettings (upval), PlayerPermissionsModule (upval), LocalPlayer (upval)
				GameSettings.BadgeVisible = p3 == 2
				PlayerPermissionsModule.SetPlayerInExperienceNameEnabled(LocalPlayer, p3 == 1)
			end)
		end)
	end
	if FFlagEnableModerateChatRemoteEvent then
		createChatModerationOptions()
	end
	if FFlagAIRephraseSettingEnabled then
		createAIRephraseSettingOptions()
	end
	if FFlagChatSummariesSettingEnabled then
		createChatSummariesSettingOptions()
	end
	if FFlagExpChatDictation then
		createVoiceTypingModeSettingOptions()
	end
	createChatNotificationsSettingOptions()
	createDeveloperConsoleOption()
	
	if AccountSectionInitializerModule then
		NewPage.AccountDivider = RenderSettingsDividerModule({
			layoutOrder = SettingsMenuLayoutOrder.AccountDivider,
			parent = NewPage.Page
		})
		NewPage.AccountHeader = RenderSettingsHeaderModule({
			headerText = "CoreScripts.InGameMenu.GameSettings.AccountHeader",
			layoutOrder = SettingsMenuLayoutOrder.AccountHeader,
			parent = NewPage.Page
		})
		AccountSectionInitializerModule(NewPage, SettingsMenuLayoutOrder, reportSettingsChangeForAnalytics)
	end
	GetHasGuiHidingPermissionModule(RunService:IsStudio(), LocalPlayer, PlayerPermissionsModule):andThen(function(Result)
		-- upvalues: createUiToggleOptions (copy)
		if Result then
			createUiToggleOptions()
		end
	end):catch(function(Err)
		warn(Err)
	end)
	Flag = true
	
	if VRService.VREnabled then
		onVRSettingsReady()
	end
	if RenderMoreSettingsBannerModule then
		NewPage.MoreSettingsBanner = RenderMoreSettingsBannerModule({
			layoutOrder = SettingsMenuLayoutOrder.MoreSettingsBanner,
			parent = NewPage.Page
		})
	end
	NewPage.AudioHeader = RenderSettingsHeaderModule({
		headerText = "CoreScripts.InGameMenu.GameSettings.AudioHeader",
		layoutOrder = SettingsMenuLayoutOrder.AudioHeader,
		parent = NewPage.Page
	})
	NewPage.AudioDivider = RenderSettingsDividerModule({
		layoutOrder = SettingsMenuLayoutOrder.AudioDivider,
		parent = NewPage.Page
	})
	NewPage.DisplayHeader = RenderSettingsHeaderModule({
		headerText = "CoreScripts.InGameMenu.GameSettings.DisplayHeader",
		layoutOrder = SettingsMenuLayoutOrder.DisplayHeader,
		parent = NewPage.Page
	})
	NewPage.DisplayDivider = RenderSettingsDividerModule({
		layoutOrder = SettingsMenuLayoutOrder.DisplayDivider,
		parent = NewPage.Page
	})
	
	if not IsSpatialFunction() then
		NewPage.LanguageHeader = RenderSettingsHeaderModule({
			headerText = "CoreScripts.InGameMenu.GameSettings.LanguageHeader",
			layoutOrder = SettingsMenuLayoutOrder.LanguageHeader,
			parent = NewPage.Page
		})
		NewPage.LanguageDivider = RenderSettingsDividerModule({
			layoutOrder = SettingsMenuLayoutOrder.LanguageDivider,
			parent = NewPage.Page
		})
	end
	NewPage.ViewAndControlsHeader = RenderSettingsHeaderModule({
		headerText = "CoreScripts.InGameMenu.GameSettings.ViewandControlsHeader",
		layoutOrder = SettingsMenuLayoutOrder.ViewAndControlsHeader,
		parent = NewPage.Page
	})
	NewPage.TabHeader.Name = "GameSettingsTab"
	local IconsCommonSettings = Migration.uiblox["icons/common/settings"]
	NewPage.TabHeader.TabLabel.Icon.Text = IconsCommonSettings.name
	NewPage.TabHeader.TabLabel.Icon.FontFace = BuilderIconsModule.Font[IconsCommonSettings.variant]
	NewPage.TabHeader.TabLabel.Title.Text = "Settings"
	NewPage.Page.ZIndex = 5
	
	if NewPage.PageListLayout then
		NewPage.PageListLayout.Padding = UDim.new(0, 0)
	end
	NewPage.PageOpen = false
	
	if game:GetEngineFeature("ExperienceStateCaptureMinMemEnabled") then
		NewPage.FeedbackEntryPointEnabled = true
	end
	local function staticFeedbackEntryPointChecksPassed(): boolean --[[ Line: 5063 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: RunService (upval), EnableTFFeedbackModeEntryCheck (upval), IsEnabled (upval)
		return not RunService:IsStudio() and (game:GetEngineFeature("CaptureModeEnabled") ~= false and (not EnableTFFeedbackModeEntryCheck or not IsEnabled))
	end
	
	function NewPage.OpenSettingsPage()
		-- upvalues: NewPage (copy), IsInExperienceUIVREnabled (upval), IsSpatialFunction (upval), FFlagUIScaleEngineOptions (upval), refreshUIScaleRows (copy), RUUserScalePreferenceAPIEngineFeature (upval), createUIScaleOptionsImpl (copy), GetFFlagLazyInitiateExperienceLanguageSwitcherModule (upval), GetFFlagEnableLocalesForExperienceLanguageSwitcherModule (upval), ExperienceLanguageSwitcherInitializerModule (upval), SettingsMenuLayoutOrder (upval), reportSettingsChangeForAnalytics (upval), updateAudioOptions (copy), SoundService (upval), DeviceListChangedConnection (ref), setupUIScaleViewportChangedListener (copy), GameSettings (upval), FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToastModule (upval), FFlagVoiceVolumeControlsEnableVoiceChatVolumeSliderModule (upval), GetFFlagSelfViewCameraSettingsFunction (upval), updateCameraDevices (copy), VideoCaptureService (upval), DevicesChangedConnection (ref), updateUiToggleSelection (copy), ExperienceStateCaptureService (upval), CoreScriptsFeedbackEntryPointButtonText (upval), ThemeModule (upval), FeatureSettingsHubLanguageSelectionUnavailable (upval), getLastValueChangerFrame (upval), FFlagIEMTabFocusNav (upval), getFirstValueChangerFrame (upval), createUIScaleOptions (copy), setupDeviceChangedListener (copy), setupVideoCameraDeviceChangedListener (copy)
		NewPage.PageOpen = true
		
		if IsInExperienceUIVREnabled and IsSpatialFunction() then return end
		if FFlagUIScaleEngineOptions then
			refreshUIScaleRows()
		elseif RUUserScalePreferenceAPIEngineFeature then
			createUIScaleOptions()
		end
		if GetFFlagLazyInitiateExperienceLanguageSwitcherModule() and not NewPage.LanguageSwitcherInitialized and isLangaugeSelectionDropdownEnabled() and GetFFlagEnableLocalesForExperienceLanguageSwitcherModule() then
			NewPage.LanguageSwitcherInitialized = true
			ExperienceLanguageSwitcherInitializerModule(NewPage, SettingsMenuLayoutOrder, reportSettingsChangeForAnalytics)
		end
		updateAudioOptions()
		setupDeviceChangedListener()
		if RUUserScalePreferenceAPIEngineFeature then
			setupUIScaleViewportChangedListener()
		end
		NewPage.startVolume = GameSettings.MasterVolume
		
		if FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToastModule and FFlagVoiceVolumeControlsEnableVoiceChatVolumeSliderModule then
			NewPage.maxVoiceChatVolumeDuringSession = GameSettings.VoiceChatVolume
		end
		if GetFFlagSelfViewCameraSettingsFunction() and NewPage.VideoOptionsEnabled and game:GetEngineFeature("VideoCaptureService") then
			updateCameraDevices()
			setupVideoCameraDeviceChangedListener()
		end
		updateUiToggleSelection()
		
		if game:GetEngineFeature("ExperienceStateCaptureMinMemEnabled") and NewPage.toggleFeedbackModeButton and NewPage.toggleFeedbackModeText then
			NewPage.FeedbackEntryPointEnabled = ExperienceStateCaptureService ~= nil and ExperienceStateCaptureService:CanEnterCaptureMode()
			
			if NewPage.FeedbackEntryPointEnabled then
				NewPage.toggleFeedbackModeButton.Active = true
				NewPage.toggleFeedbackModeButton.Enabled.Value = true
				NewPage.toggleFeedbackModeText.Text = CoreScriptsFeedbackEntryPointButtonText
			else
				NewPage.toggleFeedbackModeButton.Active = false
				NewPage.toggleFeedbackModeButton.Enabled.Value = false
				NewPage.toggleFeedbackModeText.TextColor3 = ThemeModule.color("ButtonNonInteractable", Color3.fromRGB(100, 100, 100))
				NewPage.toggleFeedbackModeText.Text = FeatureSettingsHubLanguageSelectionUnavailable
			end
		end
		table.insert(NewPage.LastSelectableObjects, (getLastValueChangerFrame(NewPage)))
		
		if FFlagIEMTabFocusNav then
			table.insert(NewPage.FirstSelectableObjects, getFirstValueChangerFrame(NewPage))
			NewPage.FirstSelectableObjectsUpdated:fire()
		end
	end
	
	function NewPage.CloseSettingsPage()
		-- upvalues: NewPage (copy), IsInExperienceUIVREnabled (upval), IsSpatialFunction (upval), SoundService (upval), DeviceListChangedConnection (ref), RUUserScalePreferenceAPIEngineFeature (upval), HeartbeatConnection (ref), Connection (ref), Connection1 (ref), ScaledCeiled (ref), ScaledFloored (ref), GetFFlagEnableCrossExpVoiceFunction (upval), Callback2 (ref), GetFFlagSelfViewCameraSettingsFunction (upval), VideoCaptureService (upval), DevicesChangedConnection (ref), Connection2 (ref), Default2 (upval), FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToastModule (upval), FFlagVoiceVolumeControlsEnableVoiceChatVolumeSliderModule (upval), teardownDeviceChangedListener (copy), teardownUIScaleViewportChangedListener (copy), v252 (copy)
		NewPage.PageOpen = false
		
		if IsInExperienceUIVREnabled and IsSpatialFunction() then return end
		teardownDeviceChangedListener()
		if RUUserScalePreferenceAPIEngineFeature then
			teardownUIScaleViewportChangedListener()
		end
		if GetFFlagEnableCrossExpVoiceFunction() and Callback2 then
			Callback2()
		end
		if GetFFlagSelfViewCameraSettingsFunction() then
			if game:GetEngineFeature("VideoCaptureService") and VideoCaptureService.DevicesChanged and DevicesChangedConnection then
				DevicesChangedConnection:Disconnect()
				DevicesChangedConnection = nil
			end
			v252()
		end
		if game:GetEngineFeature("VoiceChatSupported") and NewPage.VoiceChatOptionsEnabled and NewPage.startVolume ~= nil and NewPage.startVolume > 0 then
			Default2:CheckAndShowNotAudiblePrompt()
		end
		if game:GetEngineFeature("VoiceChatSupported") and NewPage.VoiceChatOptionsEnabled and FFlagVoiceVolumeControlsEnableNotAudibleVoiceChatVolumeToastModule and FFlagVoiceVolumeControlsEnableVoiceChatVolumeSliderModule and NewPage.maxVoiceChatVolumeDuringSession ~= nil and NewPage.maxVoiceChatVolumeDuringSession > 0 then
			Default2:ShowNotAudiblePromptVoiceChatVolume()
		end
	end
	
	function isLangaugeSelectionDropdownEnabled(): boolean
		-- upvalues: LocalPlayer (upval)
		if game:GetEngineFeature("EnableSetExperienceSettingsLocaleIdApi") ~= true then
			return false
		end
		if LocalPlayer.UserId % 1000 + 1 <= game:GetFastInt("V1MenuLanguageSelectionFeaturePerMillageRollout") then
			return true
		end
		for i in game:GetFastString("V1MenuLanguageSelectionFeatureForcedUserIds"):gmatch("%d+") do
			if tonumber(i) == LocalPlayer.UserId then
				return true
			end
		end
		return false
	end
	
	function NewPage:SetHub(HubRef)
		-- upvalues: NewPage (copy), IsInExperienceUIVREnabled (upval), IsSpatialFunction (upval), GetFFlagEnableLocalesForExperienceLanguageSwitcherModule (upval), GetFFlagLazyInitiateExperienceLanguageSwitcherModule (upval), ExperienceLanguageSwitcherInitializerModule (upval), SettingsMenuLayoutOrder (upval), reportSettingsChangeForAnalytics (upval), createTranslationOptions (copy), GetFFlagChatTranslationSettingEnabledModule (upval), GetFFlagChatTranslationHoldoutEnabledModule (upval), GetFStringChatTranslationLayerNameModule (upval), getChatTranslationLayerData (copy), TextChatServiceSettingsSavedEngineFeature (upval), GetFFlagChatTranslationNewDefaultsModule (upval), GameSettings (upval), TextChatService (upval), GetFFlagChatTranslationForceSettingModule (upval), ChatTranslationOptionsWithChatLanguageSwitcherInitializerModule (upval), RunService (upval), EnableTFFeedbackModeEntryCheck (upval), IsEnabled (upval), createFeedbackModeOptions (copy), staticFeedbackEntryPointChecksPassed (copy)
		NewPage.HubRef = HubRef
		
		if IsInExperienceUIVREnabled and IsSpatialFunction() then return end
		if isLangaugeSelectionDropdownEnabled() then
			if GetFFlagEnableLocalesForExperienceLanguageSwitcherModule() then
				if not GetFFlagLazyInitiateExperienceLanguageSwitcherModule() then
					ExperienceLanguageSwitcherInitializerModule(NewPage, SettingsMenuLayoutOrder, reportSettingsChangeForAnalytics)
				end
			else
				createTranslationOptions()
			end
		end
		if game:GetEngineFeature("EnableTCSChatTranslation") and GetFFlagChatTranslationSettingEnabledModule() then
			if GetFFlagChatTranslationHoldoutEnabledModule() then
				if getChatTranslationLayerData((GetFStringChatTranslationLayerNameModule())).ChatTranslationEnabled then
					if GetFFlagChatTranslationForceSettingModule() then
						GameSettings.ChatTranslationEnabled = true
					end
				elseif TextChatServiceSettingsSavedEngineFeature then
					if GetFFlagChatTranslationNewDefaultsModule() then
						if GameSettings.ChatTranslationLocale == "" then
							GameSettings.ChatTranslationEnabled = false
							GameSettings.ChatTranslationLocale = "en_us"
						end
					else
						GameSettings.ChatTranslationEnabled = false
					end
				else
					pcall(function()
						-- upvalues: TextChatService (upval)
						TextChatService.ChatTranslationEnabled = false
					end)
				end
			end
			ChatTranslationOptionsWithChatLanguageSwitcherInitializerModule(NewPage, SettingsMenuLayoutOrder, reportSettingsChangeForAnalytics)
		end
		if staticFeedbackEntryPointChecksPassed() then
			createFeedbackModeOptions()
		end
	end
	
	return NewPage
end

return (Initialize())