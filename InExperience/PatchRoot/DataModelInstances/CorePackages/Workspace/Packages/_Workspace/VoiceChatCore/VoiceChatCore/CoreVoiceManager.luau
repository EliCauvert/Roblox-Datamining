-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 84.5ms ]]

local RunService = game:GetService("RunService")
local Parent = script.Parent
local Parent1 = Parent.Parent
local Players = game:GetService("Players")
local CollectionService = game:GetService("CollectionService")
local SoundService = game:GetService("SoundService")
local VoiceChatService = game:GetService("VoiceChatService")
local HttpService = game:GetService("HttpService")
local FFlagUseAudioDeviceInputAddedSignal = require(Parent1.SharedFlags).FFlagUseAudioDeviceInputAddedSignal
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local AppStorageService = game:GetService("AppStorageService")
local NotificationService = game:GetService("NotificationService")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local IXPServiceWrapper = require(Parent1.IXPServiceWrapper).IXPServiceWrapper
local Players1 = game:GetService("Players")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local ThirdPartyUserService = game:GetService("ThirdPartyUserService")
local AdService = game:GetService("AdService")
local Chat = game:GetService("Chat")
local ConstantsModule = require(script.Parent.Constants)
local UtilsModule = require(script.Parent.Utils)
local Flags = script.Parent.Flags
local AnalyticsModule = require(script.Parent.Analytics)
local Requests = script.Parent.Requests
local PromiseModule = require(Parent1.Promise)
local CryoModule = require(Parent1.Cryo)
local Default = require(Parent1.CallProtocol).CallProtocol.default
local Enums = require(Parent1.CallProtocol).Enums
local PermissionsProtocol = require(Parent1.PermissionsProtocol).PermissionsProtocol
local BlockingUtilityModule = require(Parent1.BlockingUtility)
local CoreGui = game:GetService("CoreGui")
local NewResult = require(Parent1.CoreScriptsInitializer).CoreLogger:new(script.Name)
local StringKeyFixForParticipantsTable = game:DefineFastFlag("StringKeyFixForParticipantsTable", false)
local ConsoleVoiceIXPEnabled = game:DefineFastFlag("ConsoleVoiceIXPEnabled", false)
local FFlagExpChatDictation = require(Parent1.SharedFlags).FFlagExpChatDictation
local FFlagMicIndicatorRequiresVoiceDevice = require(Parent1.SharedFlags).FFlagMicIndicatorRequiresVoiceDevice
local FFlagFindVoiceChatDeviceByTagModule = require(Flags.FFlagFindVoiceChatDeviceByTag)
local FFlagFaeEnablesVoiceDevice = require(Parent1.SharedFlags).FFlagFaeEnablesVoiceDevice
local FFlagAgeCheckJoinIntentUnmutes = require(Parent1.SharedFlags).FFlagAgeCheckJoinIntentUnmutes
local FFlagHideMicWhileJoinVoiceShown = require(Parent1.SharedFlags).FFlagHideMicWhileJoinVoiceShown
local ConsoleVoiceIXPLayerName = game:DefineFastString("ConsoleVoiceIXPLayerName", "User.Communication.ConsoleVoice")
local ConsoleVoiceEnabledIXPLayerValue = game:DefineFastString("ConsoleVoiceEnabledIXPLayerValue", "ConsoleVoiceEnabled")
local SendVoiceCapturedDuringVideoCaptureEvent = game:DefineFastFlag("SendVoiceCapturedDuringVideoCaptureEvent", false)
game:DefineFastInt("VoiceRewarmReArmCount", 0)

local function findLocalVoiceChatAudioDeviceInput(Object)
	-- upvalues: UtilsModule (copy), VoiceChatService (copy)
	if UtilsModule.canFindVoiceChatAudioDeviceInputByTag(VoiceChatService) then
		return UtilsModule.findVoiceChatAudioDeviceInput(Object)
	else
		return Object:FindFirstChildOfClass("AudioDeviceInput")
	end
end

local function isLocalVoiceChatAudioDeviceInput(p1) --[[ Line: 72 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: Players (copy), UtilsModule (copy), VoiceChatService (copy)
	return p1.Player == Players.LocalPlayer and (not UtilsModule.canFindVoiceChatAudioDeviceInputByTag(VoiceChatService) or UtilsModule.isVoiceChatAudioDeviceInput(p1))
end

local GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoiceFunction = require(Parent1.SharedFlags).GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice
local GetFFlagLuaConsumePlayerModeratedModule = require(Flags.GetFFlagLuaConsumePlayerModerated)
local GetFFlagLocalMutedNilFixFunction = require(Parent1.SharedFlags).GetFFlagLocalMutedNilFix
local GetFFlagEnableVoiceReverseNudgeModule = require(Flags.GetFFlagEnableVoiceReverseNudge)
local GetFFlagClearUserFromRecentVoiceDataOnLeaveModule = require(Flags.GetFFlagClearUserFromRecentVoiceDataOnLeave)
local GetFIntVoiceUsersInteractionExpiryTimeSecondsModule = require(Flags.GetFIntVoiceUsersInteractionExpiryTimeSeconds)
local GetFFlagAvatarChatServiceEnabledFunction = require(Parent1.SharedFlags).GetFFlagAvatarChatServiceEnabled
local GetFFlagVoiceChatServiceManagerUseAvatarChatModule = require(Flags.GetFFlagVoiceChatServiceManagerUseAvatarChat)
local GetFFlagJoinWithoutMicPermissionsFunction = require(Parent1.SharedFlags).GetFFlagJoinWithoutMicPermissions
local GetFFlagBatchVoiceParticipantsUpdatesModule = require(Flags.GetFFlagBatchVoiceParticipantsUpdates)
local GetFIntThrottleParticipantsUpdateMsModule = require(Flags.GetFIntThrottleParticipantsUpdateMs)
local GetFFlagSeamlessVoiceFTUXFunction = require(Parent1.SharedFlags).GetFFlagSeamlessVoiceFTUX
local GetFFlagEnableFtuxExitOnMuteToggleModule = require(Flags.GetFFlagEnableFtuxExitOnMuteToggle)
local GetFFlagEnableSeamlessVoiceFeatureModule = require(Flags.GetFFlagEnableSeamlessVoiceFeature)
local GetFFlagFixGetPlayerByUserIdStringCastModule = require(Flags.GetFFlagFixGetPlayerByUserIdStringCast)
local FFlagDebugShowAudioDeviceInputDebugger = require(Parent1.SharedFlags).GetFFlagDebugShowAudioDeviceInputDebugger()
local VoicePerformanceThrottlingIXPLayerName = game:DefineFastString("VoicePerformanceThrottlingIXPLayerName", "Voice.Performance")
local ThrottleParticipantsUpdateIXPLayerValue = game:DefineFastString("ThrottleParticipantsUpdateIXPLayerValue", "ThrottleParticipantsUpdate")
local v1 = require(Flags.GetFFlagUseAudioAnalyzerForLocalMetering2)()
local StopModerationConnectionOnLeave = game:DefineFastFlag("StopModerationConnectionOnLeave", false)
local VoiceVolumeControlsApplyGameSettingsVoiceVolumeEngineFeature = game:GetEngineFeature("VoiceVolumeControlsApplyGameSettingsVoiceVolume")
local VoiceVolumeControlsEnableVoiceVolumeEligibilityTelemetry = game:DefineFastFlag("VoiceVolumeControlsEnableVoiceVolumeEligibilityTelemetry", false)
local v2 = require(Flags.GetFFlagVoiceVolumeControlsEnableVoiceVolumeImpressionsTelemetry)()
local VoiceVolumeControlsEligibilityModule = require(Parent.VoiceVolumeControlsEligibility)
local EnableMutedByLocalUserEngineFeature = game:GetEngineFeature("EnableMutedByLocalUser")
local VoiceChatMuteAllSyncMutedPlayers = game:DefineFastFlag("VoiceChatMuteAllSyncMutedPlayers", false)
local RbxAnalyticsServiceExposePlaySessionIdEngineFeature = game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId")
local GetFFlagEnableVoiceChatMuteForVideoCapturesFunction = require(Parent1.SharedFlags).GetFFlagEnableVoiceChatMuteForVideoCaptures
local FFlagEnableVoiceChatMuteForVideoCaptures = SendVoiceCapturedDuringVideoCaptureEvent and GetFFlagEnableVoiceChatMuteForVideoCapturesFunction()
local GetFFlagDebugVoiceChatMicPermissionCliBypassModule = require(Flags.GetFFlagDebugVoiceChatMicPermissionCliBypass)
local GetFFlagEnableVoiceSignalFunction = require(Parent1.SharedFlags).GetFFlagEnableVoiceSignal
local GetFFlagEnableInExpPhoneVoiceUpsellEntrypointsFunction = require(Parent1.SharedFlags).GetFFlagEnableInExpPhoneVoiceUpsellEntrypoints
local GetFFlagVoiceChatClientRewriteMasterLuaFunction = require(Parent1.SharedFlags).GetFFlagVoiceChatClientRewriteMasterLua
local GetFFlagCheckUniversePlaceBeforeSuspendingFunction = require(Parent1.SharedFlags).GetFFlagCheckUniversePlaceBeforeSuspending
local FFlagEnablePartyVoiceChangersInLua = require(Parent1.SharedFlags).FFlagEnablePartyVoiceChangersInLua
local FFlagReactiveVoiceRestrictionsUFR = require(Parent1.SharedFlags).FFlagReactiveVoiceRestrictionsUFR
local FFlagSkipVoiceInTeamCreateViewerModule = require(Flags.FFlagSkipVoiceInTeamCreateViewer)
local GetFFlagCoreMicManagerRefactorModule = require(Flags.GetFFlagCoreMicManagerRefactor)
local GetFFlagMicConsumerRegistryModule = require(Flags.GetFFlagMicConsumerRegistry)
local FFlagMicSyncVoiceDeviceAcrossRejoinModule = require(Flags.FFlagMicSyncVoiceDeviceAcrossRejoin)
local FFlagVoiceDeferJoinWhileAdPlayingModule = require(Flags.FFlagVoiceDeferJoinWhileAdPlaying)
local MicInputManagerModule = if GetFFlagCoreMicManagerRefactorModule() then require(script.Parent.MicInputManager) else nil
local WatchedNamespaces = ConstantsModule.WATCHED_NAMESPACES
local WatchedMessageTypes = ConstantsModule.WATCHED_MESSAGE_TYPES
local VoiceChatAvailability = ConstantsModule.VOICE_CHAT_AVAILABILITY
local MinVoiceChatApiVersionIsContextEnabled = ConstantsModule.MIN_VOICE_CHAT_API_VERSION_IS_CONTEXT_ENABLED
local MinVoiceChatApiVersionLocalMicActivity = ConstantsModule.MIN_VOICE_CHAT_API_VERSION_LOCAL_MIC_ACTIVITY
local PermissionState = ConstantsModule.PERMISSION_STATE
local VoiceJoinProgress = ConstantsModule.VOICE_JOIN_PROGRESS
local FaeEnabled = ConstantsModule.FAE_ENABLED
local FaeSettingsToast = ConstantsModule.FAE_SETTINGS_TOAST
local GetShowAgeVerificationOverlayModule = require(Requests.GetShowAgeVerificationOverlay)
local GetShowPhoneVerificationUpsellModule = require(Requests.GetShowPhoneVerificationUpsell)
local Data = {
	eventName = "VoiceCapturedDuringVideoCapture",
	description = "Event fired when a video capture has stopped logging if voice was captured",
	links = "",
	backends = { "EventIngest" },
	throttlingPercentage = game:DefineFastInt("VoiceCapturedDuringVideoCaptureThrottlingPercentage", 10000),
	lastUpdated = { 26, 1, 28 }
}
local Data1 = {
	available = nil,
	canUseServicePromise = nil,
	userEligible = false,
	participants = nil,
	localMuted = nil,
	isVoiceChangerActive = false,
	isVoiceChangerHearMyselfActive = false,
	currentVoicePack = nil,
	isTalking = false,
	previousGroupId = nil,
	muteAll = false,
	previousMutedState = nil,
	permissionPromise = nil,
	hasOptedToJoinVoiceOnAgeVerification = false,
	_ageCheckJoinIntentPending = false,
	permissionState = if GetFFlagJoinWithoutMicPermissionsFunction() then PermissionState.IDLE else nil,
	recentUsersInteractionData = nil,
	NotificationService = NotificationService,
	PermissionsService = PermissionsProtocol.default,
	ChatService = Chat,
	voiceEnabled = false,
	service = nil,
	SignalREventTable = {},
	isInCall = false,
	callMutedState = false,
	audioDeviceInputAdded = nil,
	muteChanged = Instance.new("BindableEvent"),
	voiceChangerChanged = Instance.new("BindableEvent"),
	voiceChangerHearMyselfChanged = Instance.new("BindableEvent"),
	muteAllChanged = Instance.new("BindableEvent"),
	participantLeft = Instance.new("BindableEvent"),
	participantJoined = Instance.new("BindableEvent"),
	participantsUpdate = Instance.new("BindableEvent"),
	talkingChanged = Instance.new("BindableEvent"),
	attemptVoiceRejoin = Instance.new("BindableEvent"),
	onPlayerMuteToggled = Instance.new("BindableEvent"),
	setVoiceUIVisibility = Instance.new("BindableEvent"),
	communicationPermissionsResult = nil,
	VoiceJoinProgress = VoiceJoinProgress.Idle,
	VoiceJoinProgressChanged = Instance.new("BindableEvent"),
	_voiceVolumeEligibilityReported = false,
	mutedPlayers = {},
	voiceChangerActivePlayers = {},
	BlockStatusChanged = nil,
	AvatarChatService = if GetFFlagAvatarChatServiceEnabledFunction() then game:GetService("AvatarChatService") else nil,
	HttpRbxApiService = HttpRbxApiService,
	ThirdPartyUserService = ThirdPartyUserService,
	CaptureService = if GetFFlagEnableVoiceChatMuteForVideoCapturesFunction() then game:GetService("CaptureService") else nil,
	TelemetryService = if FFlagEnableVoiceChatMuteForVideoCaptures then game:GetService("TelemetryService") else nil,
	SendMuteEvent = nil,
	SetVoicePackEvent = nil,
	VoiceChangerWasToggledEvent = nil,
	InputToModifierWire = nil,
	PartyVoiceDeviceInput = nil,
	_mutedAnyone = false,
	canUseServiceResult = nil,
	signalRConnectionChanged = nil,
	signalRConnection = nil,
	AdService = AdService,
	isPlayerWatchingAd = false,
	options = {
		allowSeamlessVoice = true,
		passInitErrorInPromiseReject = false,
		forceVoiceEnabled = false
	},
	initializedPostSuspension = false,
	voiceCapturedDuringVideoCapture = false,
	_voiceJoinTimestampMs = nil,
	_voiceVolumeSliderEligibleAtJoin = false,
	_gameSettingsOpenedTimestampMs = nil,
	_userAudioEnabledConnection = nil,
	_voiceConsumerAwaitingDevice = false,
	_voiceConsumerDevice = nil
}
local Set = {
	localMuted = true,
	isTalking = true,
	permissionState = true
}

function Data1.__index(p1, p2)
	-- upvalues: GetFFlagCoreMicManagerRefactorModule (copy), Set (copy), Data1 (copy)
	if GetFFlagCoreMicManagerRefactorModule() then
		local RawValue = rawget(p1, "micManager")
		
		if RawValue and Set[p2] then
			return RawValue[p2]
		end
	end
	return Data1[p2]
end

function Data1.__newindex(p1, Key, p2)
	-- upvalues: GetFFlagCoreMicManagerRefactorModule (copy), Set (copy)
	if GetFFlagCoreMicManagerRefactorModule() then
		local RawValue = rawget(p1, "micManager")
		
		if RawValue and Set[Key] then
			RawValue[Key] = p2
			
			return
		end
	end
	rawset(p1, Key, p2)
end

function Data1.new(BlockStatusChanged, PermissionsService, HttpRbxApiService, Service, BlockStatusChanged1, NotificationService, AvatarChatService, p1, ThirdPartyUserService, CaptureService, AdService)
	-- upvalues: UtilsModule (copy), AnalyticsModule (copy), AppStorageService (copy), Data1 (copy), WatchedMessageTypes (copy), GetFIntThrottleParticipantsUpdateMsModule (copy), Players1 (copy), NewResult (copy), IXPServiceWrapper (copy), VoicePerformanceThrottlingIXPLayerName (copy), ThrottleParticipantsUpdateIXPLayerValue (copy), GetFFlagCoreMicManagerRefactorModule (copy), MicInputManagerModule (copy), FFlagEnableVoiceChatMuteForVideoCaptures (copy), GetFFlagMicConsumerRegistryModule (copy)
	local Meta = setmetatable({
		previousSessionId = nil,
		HttpRbxApiService = HttpRbxApiService,
		eventEmitter = UtilsModule.EventEmitter.new(),
		service = Service,
		PermissionsService = PermissionsService,
		NotificationService = NotificationService,
		AvatarChatService = AvatarChatService,
		Analytics = AnalyticsModule.new(BlockStatusChanged1),
		SequenceNumbers = {},
		SignalREventTable = {},
		audioDevices = {},
		_localAudioDevices = {},
		BlockStatusChanged = BlockStatusChanged,
		AppStorageService = p1 or AppStorageService,
		ThirdPartyUserService = ThirdPartyUserService,
		CaptureService = CaptureService,
		AdService = AdService
	}, Data1)
	
	for _, WatchedMessageType in WatchedMessageTypes do
		Meta.SignalREventTable[WatchedMessageType] = Instance.new("BindableEvent")
	end
	Meta.shouldThrottleParticipantUpdate = false
	Meta.participantsStateThrottleTime = 0
	Meta.lastParticipantsStateUpdate = 0
	Meta.lastStateUpdateCounter = 0
	
	if GetFIntThrottleParticipantsUpdateMsModule() > 0 then
		task.spawn(function()
			-- upvalues: Players1 (upval), Service (copy), NewResult (upval), IXPServiceWrapper (upval), VoicePerformanceThrottlingIXPLayerName (upval)
			local Success, Result = pcall(function()
				-- upvalues: Players1 (upval), Service (upval)
				if Players1.LocalPlayer then
					return Service:IsVoiceEnabledForUserIdAsync(Players1.LocalPlayer.UserId)
				else
					return false
				end
			end)
			
			if not Success then
				NewResult:debug("Unable to get voice enabled status: ", Result)
				
				return
			end
			if Result then
				IXPServiceWrapper:LogUserLayerExposure(VoicePerformanceThrottlingIXPLayerName)
			end
		end)
		Meta.participantsStateThrottleTime = GetFIntThrottleParticipantsUpdateMsModule() / 1000
		local Success, Result = pcall(function()
			-- upvalues: IXPServiceWrapper (upval), VoicePerformanceThrottlingIXPLayerName (upval)
			return IXPServiceWrapper:GetLayerData(VoicePerformanceThrottlingIXPLayerName)
		end)
		
		if Success and Result and Result[ThrottleParticipantsUpdateIXPLayerValue] then
			Meta.shouldThrottleParticipantUpdate = true
		end
	end
	if GetFFlagCoreMicManagerRefactorModule() then
		Meta.micManager = MicInputManagerModule.new({
			log = NewResult,
			callbacks = {
				emitGetPermissions = function(p2, p3, p4, p5)
					-- upvalues: Meta (copy)
					Meta:emit("GetPermissions", p2, p3, p4, p5)
				end,
				emitOnPermissionRequested = function()
					-- upvalues: Meta (copy)
					Meta:emit("OnPermissionRequested")
				end,
				emitOnRequestMicPermissionResolved = function()
					-- upvalues: Meta (copy)
					Meta:emit("OnRequestMicPermissionResolved")
				end,
				emitOnRequestMicPermissionRejected = function()
					-- upvalues: Meta (copy)
					Meta:emit("OnRequestMicPermissionRejected")
				end,
				emitOnShowDataConsentToast = function()
					-- upvalues: Meta (copy)
					Meta:emit("OnShowDataConsentToast")
				end,
				emitOnMicPermissionDeniedToast = function()
					-- upvalues: Meta (copy)
					Meta:emit("OnMicPermissionDeniedToast")
				end,
				emitOnMicFirstUnmutePrivacy = function()
					-- upvalues: Meta (copy)
					Meta:emit("OnMicFirstUnmutePrivacy")
				end,
				getAudioDevices = function()
					-- upvalues: Meta (copy)
					return Meta.audioDevices
				end,
				getSendMuteEvent = function()
					-- upvalues: Meta (copy)
					return Meta:GetSendMuteEvent()
				end,
				isSignalActive = function(UserId)
					-- upvalues: Meta (copy)
					return Meta:IsSignalActive(UserId)
				end,
				reportVoiceMuteSelf = function(p2)
					-- upvalues: Meta (copy)
					Meta.Analytics:reportVoiceMuteSelf(p2)
				end,
				getJoinWithVoiceMuteData = function(p2)
					-- upvalues: Meta (copy)
					return Meta:JoinWithVoiceMuteData(p2)
				end,
				recordExperienceJoinMicPerm = function(p2)
					-- upvalues: Meta (copy)
					Meta:RecordExperienceJoinMicPermissionStatus(p2)
				end,
				reportJoinFailed = function(p2, p3)
					-- upvalues: Meta (copy), AnalyticsModule (upval)
					Meta:_reportJoinFailed(p2, p3 or AnalyticsModule.ERROR)
				end,
				requestPermissions = function(p2)
					-- upvalues: Meta (copy)
					return Meta.PermissionsService:requestPermissions(p2)
				end,
				getPassInitErrorInPromiseReject = function()
					-- upvalues: Meta (copy)
					return Meta.options.passInitErrorInPromiseReject
				end,
				onVoiceCapturedDuringVideoCapture = function(p2)
					-- upvalues: FFlagEnableVoiceChatMuteForVideoCaptures (upval), Meta (copy)
					if FFlagEnableVoiceChatMuteForVideoCaptures and Meta.CaptureService:IsCapturingVideo() then
						Meta.voiceCapturedDuringVideoCapture = Meta.voiceCapturedDuringVideoCapture or p2
					end
				end,
				getService = function()
					-- upvalues: Meta (copy)
					return Meta.service
				end
			}
		})
		Meta.muteChanged = Meta.micManager.muteChanged
		Meta.talkingChanged = Meta.micManager.talkingChanged
		
		if GetFFlagMicConsumerRegistryModule() then
			Meta.hasConsumersChanged = Meta.micManager.hasConsumersChanged
			Meta.micManager:SetupDeveloperDeviceTracking()
		end
	end
	return Meta
end

function Data1:emit(p2, ...)
	self.eventEmitter:emit(p2, ...)
end

function Data1:subscribe(p2, p3)
	self.eventEmitter:addListener(p2, p3)
end

function Data1:unsubscribe(p2, p3)
	self.eventEmitter:removeListener(p2, p3)
end

function Data1:unsubscribeAll()
	self.eventEmitter:removeAllListeners()
end

function Data1.CheckCallStateWithPromise(p2)
	-- upvalues: Default (copy), NewResult (copy), Enums (copy)
	return Default:getCallState():andThen(function(Result)
		-- upvalues: NewResult (upval), Enums (upval), p2 (copy)
		NewResult:trace("Got user call state")
		
		if Result.status ~= Enums.CallStatus.Idle.rawValue() and Result.status ~= Enums.CallStatus.Ringing.rawValue() then
			p2.isInCall = true
			p2.callMutedState = Result.muted
			NewResult:trace("Changing call muted state to {}", Result.muted)
		end
	end):catch(function(Err)
		-- upvalues: NewResult (upval)
		NewResult:trace("User not in call {}", Err)
	end)
end

function Data1.CheckCallState(p2)
	-- upvalues: NewResult (copy), Default (copy), Enums (copy)
	NewResult:trace("Checking user call state")
	local Success, Result = pcall(function()
		-- upvalues: Default (upval), NewResult (upval), Enums (upval), p2 (copy)
		Default:getCallState():andThen(function(Result)
			-- upvalues: NewResult (upval), Enums (upval), p2 (upval)
			NewResult:trace("Got user call state")
			
			if Result.status ~= Enums.CallStatus.Idle.rawValue() and Result.status ~= Enums.CallStatus.Ringing.rawValue() then
				p2.isInCall = true
				p2.callMutedState = Result.muted
				NewResult:trace("Changing call muted state to {}", Result.muted)
			end
		end):catch(function(Err)
			-- upvalues: NewResult (upval)
			NewResult:trace("User not in call {}", Err)
		end)
	end)
	
	if not Success then
		NewResult:debug("Error checking user call state {}", Result)
	end
end

function Data1._GetShowAgeVerificationOverlay(p2, p3)
	-- upvalues: GetShowAgeVerificationOverlayModule (copy), UtilsModule (copy)
	return GetShowAgeVerificationOverlayModule(UtilsModule.bind(p2, "GetRequest"), tostring(game.GameId), tostring(game.PlaceId), p3)
end

function Data1:FetchAgeVerificationOverlay(p2)
	-- upvalues: PromiseModule (copy)
	if not self._getShowAgeVerificationOverlayResult then
		if not self._getShowAgeVerificationOverlayPromise then
			self._getShowAgeVerificationOverlayPromise = PromiseModule.new(function(Callback: (any) -> (), _)
				-- upvalues: self (copy), p2 (copy)
				self._getShowAgeVerificationOverlayResult = self:_GetShowAgeVerificationOverlay(p2)
				Callback(self._getShowAgeVerificationOverlayResult)
			end)
		end
		self._getShowAgeVerificationOverlayPromise:await()
	end
	return self._getShowAgeVerificationOverlayResult
end

function Data1._GetShowPhoneVerificationUpsell(p2, p3, p4)
	-- upvalues: GetShowPhoneVerificationUpsellModule (copy), UtilsModule (copy)
	return (GetShowPhoneVerificationUpsellModule(UtilsModule.bind(p2, "GetRequest"), tostring(game.GameId), p3, p4))
end

function Data1:FetchPhoneVerificationUpsell(ExitConfirmationPhoneUpsellIxpLayer, Timestamp, p2)
	-- upvalues: PromiseModule (copy), ConstantsModule (copy)
	if not self._getShowPhoneVerificationUpsellResult then
		self._getShowPhoneVerificationUpsellResult = {}
		self._getShowPhoneVerificationUpsellPromise = {}
	end
	if not self._getShowPhoneVerificationUpsellResult[ExitConfirmationPhoneUpsellIxpLayer] or p2 then
		if not self._getShowPhoneVerificationUpsellPromise[ExitConfirmationPhoneUpsellIxpLayer] or p2 then
			self._getShowPhoneVerificationUpsellPromise[ExitConfirmationPhoneUpsellIxpLayer] = PromiseModule.new(function(Callback: () -> (), _)
				-- upvalues: self (copy), ExitConfirmationPhoneUpsellIxpLayer (copy), Timestamp (copy), ConstantsModule (upval)
				local ShowPhoneVerificationUpsell = self:_GetShowPhoneVerificationUpsell(ExitConfirmationPhoneUpsellIxpLayer, Timestamp)
				self._getShowPhoneVerificationUpsellResult[ExitConfirmationPhoneUpsellIxpLayer] = if type(ShowPhoneVerificationUpsell) == "table" and ShowPhoneVerificationUpsell.valueProp ~= nil then ShowPhoneVerificationUpsell.valueProp else ConstantsModule.PHONE_UPSELL_VOICE_CHAT_PROP.None
				Callback()
			end)
		end
		self._getShowPhoneVerificationUpsellPromise[ExitConfirmationPhoneUpsellIxpLayer]:await()
	end
	return self._getShowPhoneVerificationUpsellResult[ExitConfirmationPhoneUpsellIxpLayer]
end

function Data1:DisablePhoneVerificationUpsell()
	-- upvalues: CryoModule (copy), ConstantsModule (copy)
	self._getShowPhoneVerificationUpsellResult = CryoModule.Dictionary.map(self._getShowPhoneVerificationUpsellResult, function()
		-- upvalues: ConstantsModule (upval)
		return ConstantsModule.PHONE_UPSELL_VOICE_CHAT_PROP.None
	end)
end

function Data1:GetNudgeAnalyticsData()
	-- upvalues: Players (copy)
	return Players.LocalPlayer.UserId, self:GetSessionId()
end

function Data1:avatarChatUserAndPlaceSettingsValueOfClientFeatures(p2)
	-- upvalues: GetFFlagEnableVoiceSignalFunction (copy)
	return {
		universePlaceVoiceEnabledSettings = {
			isUniverseEnabledForVoice = self.AvatarChatService:IsEnabled(p2, Enum.AvatarChatServiceFeature.UniverseAudio),
			isPlaceEnabledForVoice = self.AvatarChatService:IsEnabled(p2, Enum.AvatarChatServiceFeature.PlaceAudio),
			isUniverseEnabledForAvatarVideo = self.AvatarChatService:IsEnabled(p2, Enum.AvatarChatServiceFeature.UniverseVideo),
			isPlaceEnabledForAvatarVideo = self.AvatarChatService:IsEnabled(p2, Enum.AvatarChatServiceFeature.PlaceVideo)
		},
		voiceSettings = {
			bannedUntil = nil,
			isUserEligible = self.AvatarChatService:IsEnabled(p2, Enum.AvatarChatServiceFeature.UserAudioEligible),
			isVoiceEnabled = self.AvatarChatService:IsEnabled(p2, Enum.AvatarChatServiceFeature.UserAudio),
			isAvatarVideoEligible = self.AvatarChatService:IsEnabled(p2, Enum.AvatarChatServiceFeature.UserVideoEligible),
			isAvatarVideoEnabled = self.AvatarChatService:IsEnabled(p2, Enum.AvatarChatServiceFeature.UserVideo),
			isUserVerifiedForVoice = if GetFFlagEnableVoiceSignalFunction() then self.AvatarChatService:IsEnabled(p2, Enum.AvatarChatServiceFeature.UserVerifiedForVoice) else nil,
			isBanned = self.AvatarChatService:IsEnabled(p2, Enum.AvatarChatServiceFeature.UserBanned)
		}
	}
end

function Data1:resolveAvatarChatUserAndPlaceSettings()
	local Success, Result = pcall(self.AvatarChatService.GetClientFeaturesAsync, self.AvatarChatService)
	
	if Success then
		return self:avatarChatUserAndPlaceSettingsValueOfClientFeatures(Result)
	else
		return nil
	end
end

function Data1.GetRequest(p2, ApiUrl, _)
	-- upvalues: HttpService (copy)
	local Success, Result = pcall(function()
		-- upvalues: p2 (copy), ApiUrl (copy), HttpService (upval)
		return HttpService:JSONDecode((p2.HttpRbxApiService:GetAsyncFullUrl(ApiUrl, Enum.ThrottlingPriority.Default, Enum.HttpRequestType.Players)))
	end)
	
	return Success and Result
end

function Data1.PostUserVoiceConnectionStatus(p2, IsUserVoiceConnected)
	-- upvalues: HttpService (copy), ConstantsModule (copy)
	local Success, _ = pcall(function()
		-- upvalues: HttpService (upval), IsUserVoiceConnected (copy), p2 (copy), ConstantsModule (upval)
		return HttpService:JSONDecode((p2.HttpRbxApiService:PostAsyncFullUrl(ConstantsModule.VOICE_URL .. "/v1/user-voice-connection-state", (HttpService:JSONEncode({ IsUserVoiceConnected = IsUserVoiceConnected })))))
	end)
	
	return Success
end

function Data1.GetVoiceAnalyticsData(p2)
	-- upvalues: RbxAnalyticsServiceExposePlaySessionIdEngineFeature (copy), RbxAnalyticsService (copy)
	return {
		micAvailability = "",
		universeId = game.GameId,
		placeId = game.PlaceId,
		playSessionId = if RbxAnalyticsServiceExposePlaySessionIdEngineFeature then RbxAnalyticsService:GetPlaySessionId() else "",
		voiceSessionId = if p2.service then p2:GetSessionId() else ""
	}
end

function Data1:RecordExperienceJoinMicPermissionStatus(p2)
	-- upvalues: PermissionsProtocol (copy), PermissionState (copy)
	local VoiceAnalyticsData = self:GetVoiceAnalyticsData()
	
	if p2 == nil or typeof(p2) ~= "table" then
		if self.permissionState then
			if self.permissionState == PermissionState.LISTEN_AND_TALK then
				VoiceAnalyticsData.micAvailability = "Granted"
			else
				VoiceAnalyticsData.micAvailability = "Denied"
			end
		end
	elseif p2.status == PermissionsProtocol.Status.AUTHORIZED then
		VoiceAnalyticsData.micAvailability = "Granted"
	else
		VoiceAnalyticsData.micAvailability = "Denied"
	end
	self.Analytics:reportVoiceEvents("experienceJoinDeviceMicPermissionEvent", VoiceAnalyticsData)
end

function Data1:CheckCaptureMute()
	-- upvalues: GetFFlagEnableVoiceChatMuteForVideoCapturesFunction (copy)
	if GetFFlagEnableVoiceChatMuteForVideoCapturesFunction() then
		return self.CaptureService:IsCapturingVideo()
	else
		return false
	end
end

function Data1:ToggleMuteSome(List, p2, GroupType, Context)
	-- upvalues: VoiceChatService (copy), EnableMutedByLocalUserEngineFeature (copy), Players (copy)
	self:ensureInitialized("mute some players")
	self._mutedAnyone = true
	local T = {}
	local p3 = p2 or self:CheckCaptureMute()
	
	for i, Value in List do
		if VoiceChatService.UseNewAudioApi then
			T[Value] = true
			self.mutedPlayers[Value] = p3
		else
			self.service:SubscribePause(Value, p3)
		end
		local Participant = self.participants[tostring(Value)]
		
		if Participant then
			Participant.isMutedLocally = p3
			self.participantsUpdate:Fire(self.participants)
		end
	end
	if VoiceChatService.UseNewAudioApi then
		for i in self.audioDevices do
			if i.Player and T[i.Player.UserId] then
				if EnableMutedByLocalUserEngineFeature and i.Player ~= Players.LocalPlayer then
					i.MutedByLocalUser = p3
				else
					i.Active = not p3
				end
			end
		end
	end
	if GroupType and Context then
		self.Analytics:reportVoiceMuteGroup((self:JoinWithVoiceMuteData({ groupType = GroupType, context = Context, muted = p3 })))
	end
end

function Data1:GetMutedAnyone()
	return self._mutedAnyone
end

function Data1:RecordGameSettingsOpened()
	-- upvalues: v2 (copy), VoiceVolumeControlsApplyGameSettingsVoiceVolumeEngineFeature (copy)
	if v2 and VoiceVolumeControlsApplyGameSettingsVoiceVolumeEngineFeature and self._voiceJoinTimestampMs and not self._gameSettingsOpenedTimestampMs then
		self._gameSettingsOpenedTimestampMs = DateTime.now().UnixTimestampMillis
	end
end

function Data1:ResetVoiceVolumeImpressionsSession()
	-- upvalues: v2 (copy), VoiceVolumeControlsApplyGameSettingsVoiceVolumeEngineFeature (copy)
	if v2 and VoiceVolumeControlsApplyGameSettingsVoiceVolumeEngineFeature then
		self._voiceJoinTimestampMs = nil
		self._voiceVolumeSliderEligibleAtJoin = false
		self._gameSettingsOpenedTimestampMs = nil
	end
end

function Data1:ReportVoiceVolumeImpressionsIfNeeded()
	-- upvalues: v2 (copy), VoiceVolumeControlsApplyGameSettingsVoiceVolumeEngineFeature (copy)
	if v2 and VoiceVolumeControlsApplyGameSettingsVoiceVolumeEngineFeature and self._voiceJoinTimestampMs and self._voiceVolumeSliderEligibleAtJoin then
		local HasGameSettingsOpenedTimestampMs = self._gameSettingsOpenedTimestampMs ~= nil
		local VoiceAnalyticsData = self:GetVoiceAnalyticsData()
		self.Analytics:reportVoiceVolumeImpressions({
			playSessionId = VoiceAnalyticsData.playSessionId,
			voiceSessionId = VoiceAnalyticsData.voiceSessionId,
			sliderSeen = HasGameSettingsOpenedTimestampMs,
			voiceJoinTimestampMs = self._voiceJoinTimestampMs,
			sliderSeenTimestampMs = self._gameSettingsOpenedTimestampMs
		})
		self:ResetVoiceVolumeImpressionsSession()
	end
end

function Data1:ToggleMutePlayer(UserId, Context)
	-- upvalues: VoiceChatService (copy), NewResult (copy), UtilsModule (copy), GetFFlagEnableFtuxExitOnMuteToggleModule (copy), EnableMutedByLocalUserEngineFeature (copy), Players (copy)
	self:ensureInitialized("mute player " .. UserId)
	self._mutedAnyone = true
	local Inverted = (if VoiceChatService.UseNewAudioApi then not self.mutedPlayers[UserId] else not self.service:IsSubscribePaused(UserId)) or self:CheckCaptureMute()
	NewResult:trace("Setting mute for {} to {}", UtilsModule.shorten(UserId), Inverted)
	
	if GetFFlagEnableFtuxExitOnMuteToggleModule() then
		self.onPlayerMuteToggled:Fire()
	end
	if VoiceChatService.UseNewAudioApi then
		self.mutedPlayers[UserId] = Inverted
		
		for AudioDevice in self.audioDevices do
			if AudioDevice.Player and AudioDevice.Player.UserId == UserId then
				if EnableMutedByLocalUserEngineFeature and AudioDevice.Player ~= Players.LocalPlayer then
					AudioDevice.MutedByLocalUser = Inverted
				else
					local Participant = self.participants[tostring(UserId)]
					local NoIsMuted: boolean = Participant and not Participant.isMuted
					AudioDevice.Active = not Inverted and NoIsMuted
				end
			end
		end
		self:emit("OnPlayerMuted")
	else
		self.service:SubscribePause(UserId, Inverted)
	end
	for _, Participant in pairs(self.participants) do
		if Participant.userId == UserId then
			Participant.isMutedLocally = Inverted
			self.participantsUpdate:Fire(self.participants)
		end
	end
	if Context then
		self.Analytics:reportVoiceMuteIndividual((self:JoinWithVoiceMuteData({
			targetUserId = tonumber(UserId),
			context = Context,
			muted = Inverted
		})))
	end
end

function Data1:MuteAll(p4, Context)
	-- upvalues: VoiceChatService (copy), NewResult (copy), VoiceChatMuteAllSyncMutedPlayers (copy), Players (copy), EnableMutedByLocalUserEngineFeature (copy), ConstantsModule (copy)
	self:ensureInitialized("mute all")
	self._mutedAnyone = true
	local p5 = p4 or self:CheckCaptureMute()
	
	if VoiceChatService.UseNewAudioApi then
		self.muteAll = p5
		NewResult:trace("Setting self mute all to {} context: {}", p5, Context)
		
		if VoiceChatMuteAllSyncMutedPlayers and not p5 then
			table.clear(self.mutedPlayers)
		end
		for AudioDevice in self.audioDevices do
			if AudioDevice.Player and AudioDevice.Player ~= Players.LocalPlayer then
				NewResult:debug("Local muting {} to '{} = {}'", AudioDevice.Player.Name, AudioDevice.Active, p5)
				
				if EnableMutedByLocalUserEngineFeature then
					AudioDevice.MutedByLocalUser = p5
					
					if VoiceChatMuteAllSyncMutedPlayers then
						self.mutedPlayers[AudioDevice.Player.UserId] = p5
					end
				else
					local UserId = AudioDevice.Player.UserId
					self.mutedPlayers[UserId] = p5
					local Participant = self.participants[tostring(UserId)]
					local NoIsMuted: boolean = Participant and not Participant.isMuted
					AudioDevice.Active = not p5 and NoIsMuted
				end
			end
		end
	else
		self.service:SubscribePauseAll(p5)
	end
	for _, Participant in pairs(self.participants) do
		Participant.isMutedLocally = p5
		self.participantsUpdate:Fire(self.participants)
	end
	self.muteAllChanged:Fire(p5)
	
	if Context then
		self.Analytics:reportVoiceMuteGroup((self:JoinWithVoiceMuteData({
			groupType = ConstantsModule.VOICE_GROUP_TYPE.ALL,
			context = Context,
			muted = p5
		})))
	end
end

function Data1:FetchVoicePermissions()
	if not self.communicationPermissionsResult then
		self.communicationPermissionsResult = self:resolveAvatarChatUserAndPlaceSettings()
	end
	return self.communicationPermissionsResult
end

function Data1:verifyUniverseAndPlaceCanUseVoice()
	-- upvalues: GetFFlagAvatarChatServiceEnabledFunction (copy), GetFFlagVoiceChatServiceManagerUseAvatarChatModule (copy), AnalyticsModule (copy)
	local ResolveAvatarChatUserAndPlaceSettingsResult = if GetFFlagAvatarChatServiceEnabledFunction() and GetFFlagVoiceChatServiceManagerUseAvatarChatModule() then self:resolveAvatarChatUserAndPlaceSettings() else self:FetchAgeVerificationOverlay()
	
	if ResolveAvatarChatUserAndPlaceSettingsResult then
		local UniversePlaceVoiceEnabledSettings = ResolveAvatarChatUserAndPlaceSettingsResult.universePlaceVoiceEnabledSettings
		
		return UniversePlaceVoiceEnabledSettings and (UniversePlaceVoiceEnabledSettings.isPlaceEnabledForVoice and UniversePlaceVoiceEnabledSettings.isUniverseEnabledForVoice)
	else
		self:_reportJoinFailed("invalidResponse", AnalyticsModule.ERROR)
		
		return false
	end
end

function Data1:IsUserInFTUX(): boolean
	-- upvalues: GetFFlagSeamlessVoiceFTUXFunction (copy), GetFFlagCheckUniversePlaceBeforeSuspendingFunction (copy), NewResult (copy)
	if not GetFFlagSeamlessVoiceFTUXFunction() then
		return false
	elseif GetFFlagCheckUniversePlaceBeforeSuspendingFunction() and not self:verifyUniverseAndPlaceCanUseVoice() then
		return false
	else
		local AppStorageService = game:GetService("AppStorageService")
		local IsTrue = nil
		
		if not pcall(function()
			-- upvalues: AppStorageService (copy), IsTrue (ref)
			IsTrue = AppStorageService:GetItem("SeamlessVoiceFTUX") == "true"
		end) then
			NewResult:warning("Failed to read FTUX/STUX from AppStorage")
			
			return false
		end
		local AgeVerificationOverlay = self:FetchAgeVerificationOverlay()
		
		if type(AgeVerificationOverlay) == "table" and AgeVerificationOverlay.voiceSettings and AgeVerificationOverlay.voiceSettings.seamlessVoiceStatus ~= 3 then
			NewResult:debug("User not eligible for FTUX/STUX")
			
			return false
		else
			return not IsTrue
		end
	end
end

function Data1:isEnableDefaultVoiceOnForPlace()
	-- upvalues: VoiceChatService (copy)
	if not game:IsLoaded() then
		game.Loaded:Wait()
	end
	return VoiceChatService.UseNewAudioApi or VoiceChatService.EnableDefaultVoice
end

function Data1:verifyPlaceCanUseVoice(UniversePlaceVoiceEnabledSettings, VoiceSettings): boolean
	-- upvalues: AnalyticsModule (copy)
	if not UniversePlaceVoiceEnabledSettings or not VoiceSettings then
		self:_reportJoinFailed("invalidResponse", AnalyticsModule.ERROR)
		
		return false
	elseif not UniversePlaceVoiceEnabledSettings.isUniverseEnabledForVoice then
		self:_reportJoinFailed("universeNotEnabled")
		
		return false
	else
		self:emit("OnUserAndPlaceCanUseVoiceResolved", VoiceSettings, UniversePlaceVoiceEnabledSettings)
		
		if UniversePlaceVoiceEnabledSettings.isPlaceEnabledForVoice then
			return if self:isEnableDefaultVoiceOnForPlace() then true else false
		else
			self:_reportJoinFailed("placeNotEnabled")
			
			return false
		end
	end
end

function Data1:EligibleForFaeUpsell()
	-- upvalues: FaeEnabled (copy)
	local AgeVerificationOverlay = self:FetchAgeVerificationOverlay()
	
	if AgeVerificationOverlay and type(AgeVerificationOverlay) == "table" then
		local IsPlaceEnabledForVoice = AgeVerificationOverlay.universePlaceVoiceEnabledSettings.isPlaceEnabledForVoice
		
		return AgeVerificationOverlay.inExperienceFaeUpsell == FaeEnabled and IsPlaceEnabledForVoice
	else
		return false
	end
end

function Data1:OptUserToJoinVoice()
	-- upvalues: NewResult (copy)
	NewResult:debug("Opting user to join voice on age verification")
	self.hasOptedToJoinVoiceOnAgeVerification = true
end

function Data1:SetupFAECompleteListener()
	-- upvalues: NewResult (copy), FFlagAgeCheckJoinIntentUnmutes (copy), FFlagFaeEnablesVoiceDevice (copy)
	NewResult:debug("Setting up FAE complete listener")
	
	if game:GetEngineFeature("ChatReconcileAccess") then
		NewResult:debug("Using ChatService ReconcileCommunicationAccessCompleted event")
		self.ChatService.ReconcileCommunicationAccessCompleted:Connect(function()
			-- upvalues: NewResult (upval), self (copy), FFlagAgeCheckJoinIntentUnmutes (upval), FFlagFaeEnablesVoiceDevice (upval)
			NewResult:debug("FAE complete listener triggered, re-fetching voice permissions")
			self.communicationPermissionsResult = nil
			self:FetchVoicePermissions()
			self._getShowAgeVerificationOverlayResult = self:_GetShowAgeVerificationOverlay()
			
			if self.hasOptedToJoinVoiceOnAgeVerification then
				NewResult:debug("FAE complete listener triggered, attempting voice rejoin")
				
				if not FFlagAgeCheckJoinIntentUnmutes or self:IsSeamlessVoice() then
					if self:IsSeamlessVoice() then
						NewResult:debug("Opting-in user to voice")
						
						if FFlagAgeCheckJoinIntentUnmutes then
							self.hasOptedToJoinVoiceOnAgeVerification = false
							self._ageCheckJoinIntentPending = true
						end
						if FFlagFaeEnablesVoiceDevice then
							self:_enableVoiceThenRejoinWhenUserAudioEnabled()
							
							return
						end
						self.AvatarChatService:EnableVoice()
						self.attemptVoiceRejoin:Fire()
					end
				elseif self:_isValidAgeVerificationOverlayData(self._getShowAgeVerificationOverlayResult) then
					self:emit("OnAgeCheckCompletedWithoutVoice")
				end
			end
		end)
	end
end

function Data1:ConsumeAgeCheckJoinIntent()
	local AgeCheckJoinIntentPending = self._ageCheckJoinIntentPending
	self._ageCheckJoinIntentPending = false
	
	return AgeCheckJoinIntentPending
end

function Data1:_enableVoiceThenRejoinWhenUserAudioEnabled()
	-- upvalues: NewResult (copy)
	local AvatarChatService = self.AvatarChatService
	
	local function isUserAudioEnabled()
		-- upvalues: AvatarChatService (copy)
		return AvatarChatService:IsEnabled(AvatarChatService.ClientFeatures, Enum.AvatarChatServiceFeature.UserAudio)
	end
	
	if self._userAudioEnabledConnection then
		self._userAudioEnabledConnection:Disconnect()
		self._userAudioEnabledConnection = nil
	end
	local Flag = false
	
	local function rejoin() --[[ Line: 1148 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Flag (ref), self (copy), NewResult (upval)
		if Flag then return end
		Flag = true
		
		if self._userAudioEnabledConnection then
			self._userAudioEnabledConnection:Disconnect()
			self._userAudioEnabledConnection = nil
		end
		NewResult:debug("UserAudio enabled, attempting voice rejoin")
		self.attemptVoiceRejoin:Fire()
	end
	
	self._userAudioEnabledConnection = AvatarChatService:GetPropertyChangedSignal("ClientFeatures"):Connect(function()
		-- upvalues: AvatarChatService (copy), NewResult (upval), Flag (ref), self (copy)
		local IsEnabled = AvatarChatService:IsEnabled(AvatarChatService.ClientFeatures, Enum.AvatarChatServiceFeature.UserAudio)
		NewResult:debug("ClientFeatures changed while waiting for UserAudio. UserAudio enabled: {}", IsEnabled)
		
		if IsEnabled then
			if Flag then return end
			Flag = true
			
			if self._userAudioEnabledConnection then
				self._userAudioEnabledConnection:Disconnect()
				self._userAudioEnabledConnection = nil
			end
			NewResult:debug("UserAudio enabled, attempting voice rejoin")
			self.attemptVoiceRejoin:Fire()
		end
	end)
	AvatarChatService:EnableVoice()
	
	if AvatarChatService:IsEnabled(AvatarChatService.ClientFeatures, Enum.AvatarChatServiceFeature.UserAudio) then
		rejoin()
	else
		NewResult:debug("Waiting for UserAudio before voice rejoin")
	end
end

function Data1:EligibleForAgeCheckToast(): boolean
	-- upvalues: FaeSettingsToast (copy)
	local AgeVerificationOverlay = self:FetchAgeVerificationOverlay()
	
	if AgeVerificationOverlay and type(AgeVerificationOverlay) == "table" then
		local IsInExperienceFaeUpsellMatch = AgeVerificationOverlay.inExperienceFaeUpsell == FaeSettingsToast
		
		return AgeVerificationOverlay.universePlaceVoiceEnabledSettings.isPlaceEnabledForVoice and (self:isEnableDefaultVoiceOnForPlace() and IsInExperienceFaeUpsellMatch)
	else
		return false
	end
end

function Data1:userAndPlaceCanUseVoice()
	-- upvalues: GetFFlagAvatarChatServiceEnabledFunction (copy), GetFFlagVoiceChatServiceManagerUseAvatarChatModule (copy), GetShowAgeVerificationOverlayModule (copy), UtilsModule (copy), AnalyticsModule (copy), NewResult (copy), GetFFlagEnableVoiceSignalFunction (copy), GetFFlagEnableInExpPhoneVoiceUpsellEntrypointsFunction (copy), ConstantsModule (copy), VoiceJoinProgress (copy), FFlagReactiveVoiceRestrictionsUFR (copy)
	if self.ThirdPartyUserService ~= nil and self.ThirdPartyUserService:IsChatRestrictionSupported() and self.ThirdPartyUserService:GetVoiceChatRestrictionStatus() ~= Enum.ChatRestrictionStatus.NotRestricted then
		return false
	end
	local ResolveAvatarChatUserAndPlaceSettingsResult = if GetFFlagAvatarChatServiceEnabledFunction() and GetFFlagVoiceChatServiceManagerUseAvatarChatModule() then self:resolveAvatarChatUserAndPlaceSettings() else GetShowAgeVerificationOverlayModule(UtilsModule.bind(self, "GetRequest"), tostring(game.GameId), (tostring(game.PlaceId)))
	
	if not ResolveAvatarChatUserAndPlaceSettingsResult then
		self:_reportJoinFailed("invalidResponse", AnalyticsModule.ERROR)
		
		return false
	end
	if self.options.forceVoiceEnabled then
		ResolveAvatarChatUserAndPlaceSettingsResult.voiceSettings.isVoiceEnabled = true
		NewResult:debug("bypassing voice permissions check")
	end
	local UniversePlaceVoiceEnabledSettings = ResolveAvatarChatUserAndPlaceSettingsResult.universePlaceVoiceEnabledSettings
	local VoiceSettings = ResolveAvatarChatUserAndPlaceSettingsResult.voiceSettings
	NewResult:trace("Voice settings endpoint returned {}", ResolveAvatarChatUserAndPlaceSettingsResult)
	
	if not self:verifyPlaceCanUseVoice(UniversePlaceVoiceEnabledSettings, VoiceSettings) then
		return false
	end
	if GetFFlagEnableVoiceSignalFunction() then
		self.communicationPermissionsResult = ResolveAvatarChatUserAndPlaceSettingsResult
		local Timestamp = GetFFlagEnableInExpPhoneVoiceUpsellEntrypointsFunction() and os.time()
		local IsPhoneVerificationUpsellMatch: boolean = GetFFlagEnableInExpPhoneVoiceUpsellEntrypointsFunction() and (not self:UserVoiceEnabled() and (not VoiceSettings.isUserVerifiedForVoice and (self:FetchPhoneVerificationUpsell(ConstantsModule.IN_EXP_PHONE_UPSELL_IXP_LAYER) == ConstantsModule.PHONE_UPSELL_VOICE_CHAT_PROP.VoiceChat or Timestamp and self:FetchPhoneVerificationUpsell(ConstantsModule.EXIT_CONFIRMATION_PHONE_UPSELL_IXP_LAYER, Timestamp) == ConstantsModule.PHONE_UPSELL_VOICE_CHAT_PROP.VoiceChat)))
		
		if self:UserEligibleForInExperienceUpsell() or IsPhoneVerificationUpsellMatch then
			self:ChangeVoiceJoinProgress(VoiceJoinProgress.Suspended)
		end
		local VoiceConnectCookie = self:GetVoiceConnectCookie()
		local IsVoiceConnectCookieMatch: boolean = self:HasSeamlessVoiceFeature(ConstantsModule.SeamlessVoiceFeatures.DeferConnection) and VoiceConnectCookie == ""
		local IsFalse: boolean = self:IsSeamlessVoice() and VoiceConnectCookie == "false"
		
		if IsVoiceConnectCookieMatch or IsFalse then
			self:ChangeVoiceJoinProgress(VoiceJoinProgress.Suspended)
		elseif self:EligibleForFaeUpsell() then
			NewResult:debug("Suspending voice join for FAE Eligible user")
			self:ChangeVoiceJoinProgress(VoiceJoinProgress.Suspended)
			self:SetupFAECompleteListener()
		end
		task.spawn(function()
			-- upvalues: self (copy), FFlagReactiveVoiceRestrictionsUFR (upval)
			local AgeVerificationOverlay = self:FetchAgeVerificationOverlay()
			
			if FFlagReactiveVoiceRestrictionsUFR then
				self:emit("OnJoinAgeVerificationOverlayFetched", AgeVerificationOverlay)
			end
		end)
	end
	if not VoiceSettings.isVoiceEnabled then
		self:_reportJoinFailed("userNotEnabled")
	end
	return VoiceSettings.isVoiceEnabled
end

function Data1:voicePermissionGranted(Authorized): boolean
	-- upvalues: PermissionsProtocol (copy), CryoModule (copy)
	return if typeof(Authorized) == "table" then Authorized.status == PermissionsProtocol.Status.AUTHORIZED or not CryoModule.List.find(Authorized.missingPermissions, PermissionsProtocol.Permissions.MICROPHONE_ACCESS) else Authorized == PermissionsProtocol.Status.AUTHORIZED
end

function Data1.RawGetPermissions(p6, p7)
	-- upvalues: PromiseModule (copy)
	return PromiseModule.new(function(Callback, _)
		-- upvalues: p6 (copy), p7 (copy)
		p6:emit("GetPermissions", function(p8)
			-- upvalues: Callback (copy)
			Callback(p8)
		end, p7, true, true)
	end)
end

function Data1:requestMicPermission()
	-- upvalues: GetFFlagCoreMicManagerRefactorModule (copy), GetFFlagDebugVoiceChatMicPermissionCliBypassModule (copy), PermissionState (copy), PromiseModule (copy), NewResult (copy), PermissionsProtocol (copy), AnalyticsModule (copy)
	if GetFFlagCoreMicManagerRefactorModule() then
		return self.micManager:RequestMicPermission()
	elseif GetFFlagDebugVoiceChatMicPermissionCliBypassModule() then
		self.permissionState = PermissionState.LISTEN_AND_TALK
		
		return PromiseModule.resolve()
	elseif self.permissionPromise then
		NewResult:trace("PermissionProtocol already invoked")
		
		return self.permissionPromise
	else
		self.permissionPromise = self.PermissionsService:requestPermissions({ PermissionsProtocol.Permissions.MICROPHONE_ACCESS }):andThen(function(Result)
			-- upvalues: self (copy), NewResult (upval), AnalyticsModule (upval), PromiseModule (upval), PermissionsProtocol (upval)
			self:RecordExperienceJoinMicPermissionStatus(Result)
			
			if Result or Result.status then
				NewResult:debug("Permission status {}", Result.status)
				local IsStatusMatch = Result.status == PermissionsProtocol.Status.AUTHORIZED
				
				if self.options.passInitErrorInPromiseReject and not IsStatusMatch then
					return PromiseModule.reject({ code = "INIT_ERROR_PERM_NOT_GRANTED" })
				else
					return IsStatusMatch and PromiseModule.resolve() or PromiseModule.reject()
				end
			else
				NewResult:debug("No permission response, rejecting access")
				self:_reportJoinFailed("noPermissionResponse", AnalyticsModule.ERROR)
				
				if self.options.passInitErrorInPromiseReject then
					return PromiseModule.reject({ code = "INIT_ERROR_NO_PERM_RESPONSE" })
				else
					return PromiseModule.reject()
				end
			end
		end):andThen(function()
			-- upvalues: self (copy), PromiseModule (upval)
			self:emit("OnRequestMicPermissionResolved")
			
			return PromiseModule.resolve()
		end):catch(function()
			-- upvalues: self (copy), PromiseModule (upval)
			self:emit("OnRequestMicPermissionRejected")
			
			if self.options.passInitErrorInPromiseReject then
				return PromiseModule.reject({ code = "INIT_ERROR_MIC_PERM_REJECTED" })
			else
				return PromiseModule.reject()
			end
		end)
		
		return self.permissionPromise
	end
end

function Data1:JoinByGroupIdToken(PreviousGroupId, PreviousMutedState)
	self.previousGroupId = PreviousGroupId
	self.previousMutedState = PreviousMutedState
	
	return self.service:JoinByGroupIdToken(PreviousGroupId, PreviousMutedState)
end

function Data1:EnableVoice()
	-- upvalues: NewResult (copy)
	NewResult:trace("Enabling voice")
	self.AvatarChatService:GetPropertyChangedSignal("ClientFeatures"):Once(function()
		-- upvalues: self (copy)
		self.attemptVoiceRejoin:Fire()
	end)
	self.AvatarChatService:EnableVoice()
end

function Data1:ChangeVoiceJoinProgress(Suspended)
	self.VoiceJoinProgress = Suspended
	self.VoiceJoinProgressChanged:Fire(self.VoiceJoinProgress)
end

function Data1:setOptions(Options)
	self.options = Options
end

function Data1:ShouldShowJoinVoiceOnDisconnect(): boolean
	-- upvalues: VoiceJoinProgress (copy)
	return self:IsSeamlessVoice() and self.VoiceJoinProgress == VoiceJoinProgress.Suspended
end

function Data1:IsSeamlessVoice(): boolean
	-- upvalues: GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoiceFunction (copy), GetFFlagCheckUniversePlaceBeforeSuspendingFunction (copy), ConstantsModule (copy)
	if GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoiceFunction() and not self.options.allowSeamlessVoice then
		return false
	end
	local AgeVerificationOverlay = self:FetchAgeVerificationOverlay()
	
	if type(AgeVerificationOverlay) ~= "table" or not AgeVerificationOverlay or not AgeVerificationOverlay.voiceSettings then
		return false
	elseif GetFFlagCheckUniversePlaceBeforeSuspendingFunction() and not self:verifyUniverseAndPlaceCanUseVoice() then
		return false
	else
		local SeamlessVoiceStatus = AgeVerificationOverlay.voiceSettings.seamlessVoiceStatus
		
		return SeamlessVoiceStatus == ConstantsModule.SeamlessVoiceStatus.EnabledExistingUser or SeamlessVoiceStatus == ConstantsModule.SeamlessVoiceStatus.EnabledNewUser
	end
end

function Data1:HasSeamlessVoiceFeature(Entry)
	-- upvalues: GetFFlagEnableSeamlessVoiceFeatureModule (copy), UtilsModule (copy), ConstantsModule (copy)
	if not self.options.allowSeamlessVoice or not self:verifyUniverseAndPlaceCanUseVoice() then
		return false
	end
	local AgeVerificationOverlay = self:FetchAgeVerificationOverlay()
	
	if not self:_isValidAgeVerificationOverlayData(AgeVerificationOverlay) then
		return false
	end
	local SeamlessVoiceVariant = AgeVerificationOverlay.voiceSettings.seamlessVoiceVariant
	
	if not SeamlessVoiceVariant then
		return false
	end
	if GetFFlagEnableSeamlessVoiceFeatureModule() then
		if type(Entry) == "string" then
			Entry = { Entry }
		end
		if GetFFlagEnableSeamlessVoiceFeatureModule(Entry) then
			local T = {}
			
			for _, Value in pairs((UtilsModule.jsonDecode(SeamlessVoiceVariant))) do
				T[Value] = true
			end
			if #Entry == 1 and Entry[1] == ConstantsModule.SeamlessVoiceFeatures.ConnectDisconnect and SeamlessVoiceVariant == ConstantsModule.SeamlessVoiceVariants.OnlyConnectDisconnect then
				return true
			end
			for _, Value1 in pairs(Entry) do
				if not T[Value1] then
					return false
				end
			end
			return true
		end
	else
		local Method = ({
			[ConstantsModule.SeamlessVoiceFeatures.ConnectDisconnect] = function(Control): boolean
				-- upvalues: ConstantsModule (upval)
				return Control ~= ConstantsModule.SeamlessVoiceVariants.Control
			end,
			[ConstantsModule.SeamlessVoiceFeatures.HearingWithoutMicPermissions] = function(HearingWithoutMicPermissions): boolean
				-- upvalues: ConstantsModule (upval)
				return HearingWithoutMicPermissions == ConstantsModule.SeamlessVoiceVariants.HearingWithoutMicPermissions
			end
		})[Entry]
		
		if Method then
			return Method(SeamlessVoiceVariant)
		end
	end
	return false
end

function Data1:IsNewSeamlessVoiceUserDisconnect(): boolean
	-- upvalues: ConstantsModule (copy)
	if not self.options.allowSeamlessVoice or not self:verifyUniverseAndPlaceCanUseVoice() then
		return false
	end
	local AgeVerificationOverlay = self:FetchAgeVerificationOverlay()
	
	if not self:_isValidAgeVerificationOverlayData(AgeVerificationOverlay) then
		return false
	elseif AgeVerificationOverlay.voiceSettings.seamlessVoiceStatus == ConstantsModule.SeamlessVoiceStatus.EnabledNewUser then
		local Success, Result = pcall(function()
			-- upvalues: self (copy), ConstantsModule (upval)
			return self.AppStorageService:GetItem(ConstantsModule.SEAMLESS_VOICE_FTUX_KEY)
		end)
		
		return Success and Result == "false"
	else
		return false
	end
end

function Data1:_isValidAgeVerificationOverlayData(AgeVerificationOverlay)
	return type(AgeVerificationOverlay) == "table" and (AgeVerificationOverlay and AgeVerificationOverlay.voiceSettings)
end

function Data1:UserInInExperienceUpsellTreatment(): boolean
	-- upvalues: ConstantsModule (copy)
	local AgeVerificationOverlay = self:FetchAgeVerificationOverlay()
	
	if AgeVerificationOverlay then
		local ShowVoiceInExperienceUpsellVariant = AgeVerificationOverlay.showVoiceInExperienceUpsellVariant
		
		return ShowVoiceInExperienceUpsellVariant == ConstantsModule.IN_EXP_UPSELL_VARIANT.VARIANT1 or (ShowVoiceInExperienceUpsellVariant == ConstantsModule.IN_EXP_UPSELL_VARIANT.VARIANT2 or ShowVoiceInExperienceUpsellVariant == ConstantsModule.IN_EXP_UPSELL_VARIANT.VARIANT3)
	else
		return false
	end
end

function Data1:UserOnlyEligibleForVoice()
	local CommunicationPermissionsResult = self.communicationPermissionsResult
	
	if not CommunicationPermissionsResult or not CommunicationPermissionsResult.voiceSettings or not CommunicationPermissionsResult.universePlaceVoiceEnabledSettings then
		self:FetchVoicePermissions()
		CommunicationPermissionsResult = self.communicationPermissionsResult
	end
	return CommunicationPermissionsResult.voiceSettings.isUserVerifiedForVoice and (not CommunicationPermissionsResult.voiceSettings.isVoiceEnabled and CommunicationPermissionsResult.universePlaceVoiceEnabledSettings.isPlaceEnabledForVoice)
end

function Data1:UserOnlyEligibleForVoiceViaOverlay()
	local AgeVerificationOverlay = self:FetchAgeVerificationOverlay()
	
	return if self:_isValidAgeVerificationOverlayData(AgeVerificationOverlay) then AgeVerificationOverlay.voiceSettings.isVerifiedForVoice and (not AgeVerificationOverlay.voiceSettings.isVoiceEnabled and AgeVerificationOverlay.universePlaceVoiceEnabledSettings.isPlaceEnabledForVoice) else false
end

function Data1:UserVoiceEnabled()
	local CommunicationPermissionsResult = self.communicationPermissionsResult
	
	return if CommunicationPermissionsResult and CommunicationPermissionsResult.voiceSettings and CommunicationPermissionsResult.universePlaceVoiceEnabledSettings then CommunicationPermissionsResult.voiceSettings.isVoiceEnabled and CommunicationPermissionsResult.universePlaceVoiceEnabledSettings.isPlaceEnabledForVoice else false
end

function Data1:UserEligibleForInExperienceUpsell()
	-- upvalues: GetFFlagEnableVoiceSignalFunction (copy)
	local UserOnlyEligibleForVoiceResult = self:UserOnlyEligibleForVoice()
	
	if not UserOnlyEligibleForVoiceResult then
		return false
	elseif GetFFlagEnableVoiceSignalFunction() then
		local UserInInExperienceUpsellTreatmentResult = self:UserInInExperienceUpsellTreatment()
		
		return UserOnlyEligibleForVoiceResult and UserInInExperienceUpsellTreatmentResult
	else
		local AgeVerificationOverlay = self:FetchAgeVerificationOverlay()
		
		return UserOnlyEligibleForVoiceResult and (AgeVerificationOverlay and AgeVerificationOverlay.showVoiceInExperienceUpsell)
	end
end

function Data1:canUseServiceAsync()
	-- upvalues: FFlagSkipVoiceInTeamCreateViewerModule (copy), RunService (copy), PromiseModule (copy), NewResult (copy), GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoiceFunction (copy), GetFFlagEnableVoiceSignalFunction (copy), VoiceJoinProgress (copy), VoiceChatAvailability (copy), VoiceChatService (copy), ConsoleVoiceIXPEnabled (copy), IXPServiceWrapper (copy), ConsoleVoiceIXPLayerName (copy), ConsoleVoiceEnabledIXPLayerValue (copy)
	if not FFlagSkipVoiceInTeamCreateViewerModule or not RunService:IsTeamCreateViewer() then
		if self.available == nil and game:GetEngineFeature("VoiceChatSupported") then
			if not self.canUseServicePromise then
				self.canUseServicePromise = PromiseModule.defer(function(Callback: () -> (), Callback1: (any) -> ())
					-- upvalues: self (copy), GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoiceFunction (upval), GetFFlagEnableVoiceSignalFunction (upval), VoiceJoinProgress (upval), NewResult (upval), VoiceChatAvailability (upval), VoiceChatService (upval), ConsoleVoiceIXPEnabled (upval), IXPServiceWrapper (upval), ConsoleVoiceIXPLayerName (upval), ConsoleVoiceEnabledIXPLayerValue (upval)
					local UserAndPlaceCanUseVoiceResult = self:userAndPlaceCanUseVoice()
					
					if GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoiceFunction() then
						self.canUseServiceResult = UserAndPlaceCanUseVoiceResult
						self:emit("OnCanUseServiceResult", UserAndPlaceCanUseVoiceResult)
					end
					if GetFFlagEnableVoiceSignalFunction() and self.VoiceJoinProgress == VoiceJoinProgress.Suspended then
						NewResult:debug("Place is voice enabled but user is not, delaying voice rejection")
						self.attemptVoiceRejoin.Event:Wait()
						NewResult:debug("Attempting voice rejoin")
						self.communicationPermissionsResult.voiceSettings.isVoiceEnabled = true
						self.userEligible = true
						self.initializedPostSuspension = true
						Callback()
						self:ChangeVoiceJoinProgress(VoiceJoinProgress.Joining)
						
						return
					end
					if UserAndPlaceCanUseVoiceResult then
						if game:GetEngineFeature("VoiceChatEnabledRccProperties") and (not VoiceChatService.VoiceChatEnabledForUniverseOnRcc or not VoiceChatService.VoiceChatEnabledForPlaceOnRcc) then
							NewResult:debug("Disabling voice chat due to RCC Response. Universe: {}, Place: {}", VoiceChatService.VoiceChatEnabledForUniverseOnRcc, VoiceChatService.VoiceChatEnabledForPlaceOnRcc)
							
							if VoiceChatService.VoiceChatEnabledForUniverseOnRcc then
								if not VoiceChatService.VoiceChatEnabledForPlaceOnRcc then
									self:_reportJoinFailed("placeNotEnabled")
								end
							else
								self:_reportJoinFailed("universeNotEnabled")
							end
							self.available = VoiceChatAvailability.PlaceNotAvailable
							
							if self.options.passInitErrorInPromiseReject then
								Callback1({ code = "INIT_ERROR_PLACE_NOT_AVAILABLE" })
							else
								Callback1()
							end
						else
							if not ConsoleVoiceIXPEnabled then
								self.userEligible = true
								Callback()
								
								return
							end
							IXPServiceWrapper:WaitForInitialization()
							local Success, Result = pcall(function()
								-- upvalues: IXPServiceWrapper (upval), ConsoleVoiceIXPLayerName (upval)
								return IXPServiceWrapper:GetLayerData(ConsoleVoiceIXPLayerName)
							end)
							
							if Success and Result and Result[ConsoleVoiceEnabledIXPLayerValue] ~= nil then
								self.userEligible = Result[ConsoleVoiceEnabledIXPLayerValue]
								IXPServiceWrapper:LogUserLayerExposure(ConsoleVoiceIXPLayerName)
							end
							if self.userEligible then
								Callback()
								
								return
							end
							if self.options.passInitErrorInPromiseReject then
								Callback1({ code = "INIT_ERROR_IXP_NOT_ELIGIBLE" })
							else
								Callback1()
							end
						end
					else
						NewResult:info("Voice access denied")
						self.available = VoiceChatAvailability.UserNotAvailable
						
						if self.options.passInitErrorInPromiseReject then
							Callback1({ code = "INIT_ERROR_USER_NOT_AVAILABLE" })
						else
							Callback1()
						end
					end
				end):andThen(function()
					-- upvalues: self (copy)
					return self:requestMicPermission()
				end)
			end
			return self.canUseServicePromise
		else
			NewResult:debug("Voice Chat is not Available, rejecting canUseService promise")
			
			if self.options.passInitErrorInPromiseReject then
				return PromiseModule.reject({ code = "INIT_ERROR_VOICE_NOT_SUPPORTED" })
			else
				return PromiseModule.reject()
			end
		end
	elseif self.options.passInitErrorInPromiseReject then
		return PromiseModule.reject({ code = "INIT_ERROR_CONTEXT_NOT_ENABLED" })
	else
		return PromiseModule.reject()
	end
end

function Data1:_setRecentUserState(UserId, p6)
	-- upvalues: CryoModule (copy)
	self.recentUsersInteractionData = CryoModule.Dictionary.join(self.recentUsersInteractionData, {
		[tostring(UserId)] = CryoModule.Dictionary.join(self.recentUsersInteractionData[tostring(UserId)] or {}, p6)
	})
end

function Data1:getRecentUsersInteractionData()
	self:_updateRecentUsersInteractionData()
	
	return self.recentUsersInteractionData
end

function Data1:GetSignalREvent(p6)
	return self.SignalREventTable[p6].Event
end

function Data1:StartModerationSignal()
	-- upvalues: NewResult (copy), GetFFlagVoiceChatClientRewriteMasterLuaFunction (copy), VoiceChatService (copy)
	if not self.playerModeratedConnection then
		self.playerModeratedConnection = self:GetSignalREvent("ParticipantModeratedFromVoice"):Connect(function()
			-- upvalues: NewResult (upval), self (copy), GetFFlagVoiceChatClientRewriteMasterLuaFunction (upval), VoiceChatService (upval)
			NewResult:debug("User Moderated")
			self.previousSessionId = self.service:GetSessionId()
			self:emit("OnPlayerModerated")
			
			if GetFFlagVoiceChatClientRewriteMasterLuaFunction() then
				VoiceChatService:notifyServerACSCleanup()
				VoiceChatService:leaveVoice()
			else
				VoiceChatService:notifyServerACSCleanup()
				self.service:Leave()
			end
		end)
	end
end

function Data1:LeaveVoiceForRestriction()
	-- upvalues: VoiceChatService (copy), GetFFlagVoiceChatClientRewriteMasterLuaFunction (copy)
	if not self.service then return end
	self.previousSessionId = self.service:GetSessionId()
	VoiceChatService:notifyServerACSCleanup()
	
	if GetFFlagVoiceChatClientRewriteMasterLuaFunction() then
		VoiceChatService:leaveVoice()
	else
		self.service:Leave()
	end
end

function Data1:StopModerationSignal()
	if self.playerModeratedConnection then
		self.playerModeratedConnection:Disconnect()
		self.playerModeratedConnection = nil
	end
end

function Data1:_updateRecentUsersInteractionData()
	-- upvalues: StringKeyFixForParticipantsTable (copy), GetFFlagClearUserFromRecentVoiceDataOnLeaveModule (copy), Players (copy), GetFIntVoiceUsersInteractionExpiryTimeSecondsModule (copy), CryoModule (copy)
	local Timestamp = os.time()
	local Nones = {}
	
	if self.recentUsersInteractionData then
		for i, Value in pairs(self.recentUsersInteractionData) do
			local Participant = if StringKeyFixForParticipantsTable then self.participants[tostring(i)] else self.participants[i]
			local Inverted: boolean = GetFFlagClearUserFromRecentVoiceDataOnLeaveModule() and not Players:GetPlayerByUserId((tonumber(i)))
			local NoParticipant = not Participant or Participant.isMuted
			
			if GetFIntVoiceUsersInteractionExpiryTimeSecondsModule() <= Timestamp - Value.lastHeardTime and NoParticipant or Inverted then
				Nones[i] = CryoModule.None
			end
		end
		self.recentUsersInteractionData = CryoModule.Dictionary.join(self.recentUsersInteractionData, Nones)
	end
end

function Data1:SetupParticipantListeners()
	-- upvalues: NewResult (copy), GetFFlagClearUserFromRecentVoiceDataOnLeaveModule (copy), StringKeyFixForParticipantsTable (copy), GetFFlagFixGetPlayerByUserIdStringCastModule (copy), Players (copy), VoiceChatService (copy), FFlagEnablePartyVoiceChangersInLua (copy), GetFFlagBatchVoiceParticipantsUpdatesModule (copy), FFlagEnableVoiceChatMuteForVideoCaptures (copy), GetFFlagMicConsumerRegistryModule (copy), GetFFlagCoreMicManagerRefactorModule (copy), FFlagMicSyncVoiceDeviceAcrossRejoinModule (copy), GetFFlagVoiceChatClientRewriteMasterLuaFunction (copy), StopModerationConnectionOnLeave (copy), FFlagMicIndicatorRequiresVoiceDevice (copy), VoiceVolumeControlsEnableVoiceVolumeEligibilityTelemetry (copy), v2 (copy), VoiceVolumeControlsApplyGameSettingsVoiceVolumeEngineFeature (copy), GetFFlagEnableVoiceSignalFunction (copy), VoiceJoinProgress (copy), VoiceVolumeControlsEligibilityModule (copy), FFlagFindVoiceChatDeviceByTagModule (copy), UtilsModule (copy), v1 (copy), MinVoiceChatApiVersionLocalMicActivity (copy), GetFFlagLocalMutedNilFixFunction (copy), GetFFlagLuaConsumePlayerModeratedModule (copy), GetFFlagEnableVoiceReverseNudgeModule (copy), Data (copy)
	self:ensureInitialized("setup participant listeners")
	
	if not self.participants then
		self.participants = {}
		self.recentUsersInteractionData = {}
		self.updatedParticipants = {}
		self.participantConnection = self.service.ParticipantsStateChanged:Connect(function(ParticipantsLeft, ParticipantsJoined, UpdatedStates)
			-- upvalues: NewResult (upval), GetFFlagClearUserFromRecentVoiceDataOnLeaveModule (upval), self (copy), StringKeyFixForParticipantsTable (upval), GetFFlagFixGetPlayerByUserIdStringCastModule (upval), Players (upval), VoiceChatService (upval), FFlagEnablePartyVoiceChangersInLua (upval), GetFFlagBatchVoiceParticipantsUpdatesModule (upval), FFlagEnableVoiceChatMuteForVideoCaptures (upval)
			NewResult:trace("Participants state changed")
			
			for _, Value in ipairs(ParticipantsLeft) do
				if not GetFFlagClearUserFromRecentVoiceDataOnLeaveModule() and not self.participants[tostring(Value)].isMuted then
					self:_setRecentUserState(Value, { lastHeardTime = os.time() })
				end
				self.participants[tostring(Value)] = nil
				self.participantLeft:Fire(self.participants, Value)
				self:emit("OnVoiceParticipantRemoved", Value)
			end
			for _, Value in ipairs(ParticipantsJoined) do
				self.participantJoined:Fire(self.participants, Value)
				self:emit("OnVoiceParticipantAdded", Value)
			end
			for _, UpdatedState in pairs(UpdatedStates) do
				local UserId = UpdatedState.userId
				local Participant = if StringKeyFixForParticipantsTable then self.participants[tostring(UserId)] else self.participants[UserId]
				
				if not UpdatedState.isMuted or Participant and not Participant.isMuted then
					self:_setRecentUserState(UserId, {
						lastHeardTime = os.time(),
						player = if GetFFlagFixGetPlayerByUserIdStringCastModule() then Players:GetPlayerByUserId((tonumber(UserId))) else Players:GetPlayerByUserId(UserId)
					})
				end
				if not Participant or Participant.isMuted ~= UpdatedState.isMuted then
					self:emit("OnVoiceParticipantToggleMuted", UserId, UpdatedState.isMuted)
				end
				if VoiceChatService.UseNewAudioApi then
					UpdatedState.isMutedLocally = not not self.mutedPlayers[UserId]
				end
				if VoiceChatService.UseNewAudioApi then
					UpdatedState.isMutedLocally = if self.mutedPlayers[UserId] then not not self.mutedPlayers[UserId] else UpdatedState.isMutedLocally
				end
				if FFlagEnablePartyVoiceChangersInLua and VoiceChatService.UseNewAudioApi then
					UpdatedState.isVoiceChangerActive = if self.voiceChangerActivePlayers[UserId] then self.voiceChangerActivePlayers[UserId] else UpdatedState.isVoiceChangerActive
				end
				if self.muteAll then
					UpdatedState.isMutedLocally = true
				end
				self.participants[tostring(UserId)] = UpdatedState
				
				if GetFFlagBatchVoiceParticipantsUpdatesModule() then
					self.updatedParticipants[tostring(UserId)] = UpdatedState
				end
				if FFlagEnableVoiceChatMuteForVideoCaptures and self.CaptureService:IsCapturingVideo() then
					self.voiceCapturedDuringVideoCapture = self.voiceCapturedDuringVideoCapture or UpdatedState.isSignalActive
				end
			end
			self:_updateRecentUsersInteractionData()
			
			if self.shouldThrottleParticipantUpdate then
				local CurrentTime = tick()
				
				if self.participantsStateThrottleTime <= CurrentTime - self.lastParticipantsStateUpdate and #UpdatedStates > 0 then
					self.lastParticipantsStateUpdate = CurrentTime
					self.participantsUpdate:Fire(if GetFFlagBatchVoiceParticipantsUpdatesModule() then self.updatedParticipants else self.participants)
					self.updatedParticipants = {}
					
					return
				end
				if #UpdatedStates > 0 then
					local ParticipantsStateThrottleTimeDelta = self.participantsStateThrottleTime - (CurrentTime - self.lastParticipantsStateUpdate)
					self.lastStateUpdateCounter = (self.lastStateUpdateCounter + 1) % 100
					local LastStateUpdateCounter = self.lastStateUpdateCounter
					task.wait(ParticipantsStateThrottleTimeDelta)
					
					if LastStateUpdateCounter == self.lastStateUpdateCounter then
						self.participantsUpdate:Fire(if GetFFlagBatchVoiceParticipantsUpdatesModule() then self.updatedParticipants else self.participants)
						self.updatedParticipants = {}
					end
				end
			elseif #UpdatedStates > 0 then
				self.participantsUpdate:Fire(if GetFFlagBatchVoiceParticipantsUpdatesModule() then self.updatedParticipants else self.participants)
				self.updatedParticipants = {}
			end
		end)
		local FFlagCoreMicManagerRefactorModule = GetFFlagMicConsumerRegistryModule() and GetFFlagCoreMicManagerRefactorModule()
		
		local function onStateChanged(OldState, NewState)
			-- upvalues: self (copy), FFlagMicSyncVoiceDeviceAcrossRejoinModule (upval), GetFFlagVoiceChatClientRewriteMasterLuaFunction (upval), NewResult (upval), StopModerationConnectionOnLeave (upval), FFlagCoreMicManagerRefactorModule (copy), FFlagMicIndicatorRequiresVoiceDevice (upval), VoiceVolumeControlsEnableVoiceVolumeEligibilityTelemetry (upval), v2 (upval), VoiceVolumeControlsApplyGameSettingsVoiceVolumeEngineFeature (upval), GetFFlagEnableVoiceSignalFunction (upval), VoiceJoinProgress (upval), VoiceVolumeControlsEligibilityModule (upval), VoiceChatService (upval)
			self:emit("OnStateChanged", OldState, NewState)
			local IsNewStateMatch = NewState == Enum.VoiceChatState.Failed
			local IsNewStateMatch1 = NewState == Enum.VoiceChatState.Joining
			local IsNewStateMatch2 = NewState == Enum.VoiceChatState.Leaving
			local IsNewStateMatch3 = NewState == Enum.VoiceChatState.Ended
			local IsPublishPaused = self.service:IsPublishPaused()
			
			if FFlagMicSyncVoiceDeviceAcrossRejoinModule then
				self:_registerVoiceChatConsumerOnJoined(NewState)
				IsNewStateMatch1, IsPublishPaused = self:_applyVoiceRejoinMicState(NewState, IsNewStateMatch1, IsPublishPaused)
			end
			if IsPublishPaused == self.localMuted or IsNewStateMatch or IsNewStateMatch1 or IsNewStateMatch2 or IsNewStateMatch3 then
				if IsNewStateMatch1 or IsNewStateMatch2 or IsNewStateMatch3 then
					self.localMuted = nil
				end
			else
				self.localMuted = IsPublishPaused
				self.muteChanged:Fire(IsPublishPaused)
			end
			if GetFFlagVoiceChatClientRewriteMasterLuaFunction() and NewState == Enum.VoiceChatState.Joined and self.isInCall and IsPublishPaused ~= self.callMutedState then
				NewResult:debug("In call, setting local muted to call muted state {}", self.callMutedState)
				self:ToggleMic("InitInCall")
			end
			if StopModerationConnectionOnLeave and NewState == Enum.VoiceChatState.Joined then
				self:StartModerationSignal()
			end
			if NewState == Enum.VoiceChatState.Joined then
				self:_syncLocalAudioDeviceActive()
			end
			if NewState == Enum.VoiceChatState.Leaving then
				if not self.previousGroupId then
					self.previousGroupId = self.service:GetGroupId()
				end
				self.previousMutedState = self.service:IsPublishPaused()
			end
			if NewState == Enum.VoiceChatState.Ended or IsNewStateMatch then
				self.participants = {}
				self.localMuted = nil
				
				if FFlagCoreMicManagerRefactorModule then
					self.micManager:UnregisterConsumer("voice_chat")
				end
				if FFlagMicIndicatorRequiresVoiceDevice then
					self:_clearVoiceConsumerDevice()
				end
				if VoiceVolumeControlsEnableVoiceVolumeEligibilityTelemetry then
					self._voiceVolumeEligibilityReported = false
				end
				self.participantsUpdate:Fire(self.participants)
				
				if StopModerationConnectionOnLeave then
					self:StopModerationSignal()
				end
				self:_syncLocalAudioDeviceActive()
				
				if IsNewStateMatch then
					NewResult:debug("State Changed to Failed. Reason: {}", self.service:GetAndClearCallFailureMessage())
				end
				if OldState == Enum.VoiceChatState.Joining or OldState == Enum.VoiceChatState.JoiningRetry or OldState == Enum.VoiceChatState.Joined then
					if NewState == Enum.VoiceChatState.Ended then
						NewResult:debug("State Changed to Ended from {}", OldState)
					end
					if not self:IsSeamlessVoice() or self:GetVoiceConnectCookieValue() then
						self:emit("OnRetryRequested")
					end
				end
				if v2 and VoiceVolumeControlsApplyGameSettingsVoiceVolumeEngineFeature then
					self:ReportVoiceVolumeImpressionsIfNeeded()
				end
			end
			if GetFFlagEnableVoiceSignalFunction() and self.VoiceJoinProgress == VoiceJoinProgress.Joining and NewState == Enum.VoiceChatState.Joined then
				self:ChangeVoiceJoinProgress(VoiceJoinProgress.Joined)
				self:emit("OnVoiceJoin")
			end
			if v2 and VoiceVolumeControlsApplyGameSettingsVoiceVolumeEngineFeature and NewState == Enum.VoiceChatState.Joined then
				self._voiceJoinTimestampMs = DateTime.now().UnixTimestampMillis
				self._voiceVolumeSliderEligibleAtJoin = VoiceVolumeControlsEligibilityModule.isVoiceChatVolumeSliderVisible(true, VoiceChatService.UseNewAudioApi)
			end
			if VoiceVolumeControlsEnableVoiceVolumeEligibilityTelemetry and VoiceVolumeControlsApplyGameSettingsVoiceVolumeEngineFeature and NewState == Enum.VoiceChatState.Joined and not self._voiceVolumeEligibilityReported then
				local Success, Result = pcall(function()
					return UserSettings():GetService("UserGameSettings").VoiceChatVolume
				end)
				local UseNewAudioApi = VoiceChatService.UseNewAudioApi
				local IsCreatorVoiceVolumeControlsEnabled = VoiceVolumeControlsEligibilityModule.isCreatorVoiceVolumeControlsEnabled()
				local VoiceAnalyticsData = self:GetVoiceAnalyticsData()
				self.Analytics:reportVoiceVolumeEligibility({
					playSessionId = VoiceAnalyticsData.playSessionId,
					voiceSessionId = VoiceAnalyticsData.voiceSessionId,
					voiceChatVolume = if Success then Result else nil,
					usesNewAudioApi = UseNewAudioApi,
					enablesVoiceVolumeControls = IsCreatorVoiceVolumeControlsEnabled,
					isEligible = VoiceVolumeControlsEligibilityModule.isVoiceChatVolumeSliderVisible(true, UseNewAudioApi)
				})
				self._voiceVolumeEligibilityReported = true
			end
		end
		
		if self.service.VoiceChatState and self.service.VoiceChatState == Enum.VoiceChatState.Joined then
			NewResult:debug("Joined voice chat {}", self.service.VoiceChatState)
			onStateChanged(nil, Enum.VoiceChatState.Joined)
		end
		self.stateConnection = self.service.StateChanged:Connect(onStateChanged)
		
		if GetFFlagCoreMicManagerRefactorModule() then
			self.micManager:SetupMicActivityListener(self.service)
			
			if GetFFlagMicConsumerRegistryModule() and FFlagMicIndicatorRequiresVoiceDevice then
				self:_registerVoiceConsumerWhenDeviceReady()
			elseif GetFFlagMicConsumerRegistryModule() then
				local LocalPlayer = Players.LocalPlayer
				local VoiceChatAudioDeviceInput = if LocalPlayer then if FFlagFindVoiceChatDeviceByTagModule and UtilsModule.canFindVoiceChatAudioDeviceInputByTag(VoiceChatService) then UtilsModule.findVoiceChatAudioDeviceInput(LocalPlayer) else LocalPlayer:FindFirstChildOfClass("AudioDeviceInput") else nil
				self.micManager:RegisterConsumer({
					id = "voice_chat",
					consumerType = "VoiceChat",
					device = VoiceChatAudioDeviceInput
				})
			end
		elseif v1 and VoiceChatService.UseNewAudioApi then
			if not self.localMeteringTask then
				self.localMeteringTask = task.spawn(function()
					-- upvalues: self (copy)
					while true do
						self:UpdateLocalMetering()
						task.wait()
					end
				end)
			end
		elseif MinVoiceChatApiVersionLocalMicActivity <= self.service:GetVoiceChatApiVersion() then
			self.micConnection = self.service.PlayerMicActivitySignalChange:Connect(function(ActivityInfo)
				-- upvalues: FFlagEnableVoiceChatMuteForVideoCaptures (upval), self (copy), GetFFlagLocalMutedNilFixFunction (upval)
				if FFlagEnableVoiceChatMuteForVideoCaptures and self.CaptureService:IsCapturingVideo() then
					self.voiceCapturedDuringVideoCapture = self.voiceCapturedDuringVideoCapture or ActivityInfo.isActive
				end
				self.isTalking = ActivityInfo.isActive
				
				if GetFFlagLocalMutedNilFixFunction() then
					if self.localMuted == false then
						self.talkingChanged:Fire(self.isTalking)
					end
				elseif not self.localMuted then
					self.talkingChanged:Fire(self.isTalking)
				end
			end)
		end
		if GetFFlagLuaConsumePlayerModeratedModule() then
			self:StartModerationSignal()
		elseif game:GetEngineFeature("VoiceChatServicePlayerModeratedEvent") then
			self.playerModeratedConnection = self.service.LocalPlayerModerated:connect(function()
				-- upvalues: NewResult (upval), self (copy), GetFFlagVoiceChatClientRewriteMasterLuaFunction (upval), VoiceChatService (upval)
				NewResult:debug("User Moderated old")
				self.previousSessionId = self.service:GetSessionId()
				self:emit("OnPlayerModerated")
				
				if GetFFlagVoiceChatClientRewriteMasterLuaFunction() then
					VoiceChatService:leaveVoice()
				else
					self.service:Leave()
				end
			end)
		end
		NewResult:trace("Setting up voice nudge handlers")
		self.voiceToxicityModalConnection = self:GetSignalREvent("VoiceToxicityModal"):Connect(function(p6)
			-- upvalues: self (copy)
			self.Analytics:reportReceivedNudge(p6, self:GetNudgeAnalyticsData())
			self:emit("OnVoiceToxicityModal")
		end)
		self.VoiceToxicityToastConnection = self:GetSignalREvent("VoiceToxicityToast"):Connect(function(p6)
			-- upvalues: self (copy)
			self.Analytics:reportReceivedNudge(p6, self:GetNudgeAnalyticsData())
			self:emit("OnVoiceToxicityToast")
		end)
		
		if GetFFlagEnableVoiceReverseNudgeModule() then
			NewResult:trace("Setting up voice reverse nudge handlers")
			self.voiceReverseNudgeConnection = self:GetSignalREvent("VoiceReverseNudgeIconColorChange"):Connect(function(p6)
				-- upvalues: self (copy)
				self:emit("OnVoiceReverseNudgeIconColorChange", p6)
			end)
		end
		self.blockConnection = self.BlockStatusChanged:Connect(function(UserId, p6)
			-- upvalues: self (copy), NewResult (upval), UtilsModule (upval)
			if not p6 then
				NewResult:debug("UnBlocking {}", UtilsModule.shorten(UserId))
				self.service:SubscribeUnblock(UserId)
			elseif self.participants[tostring(UserId)] then
				NewResult:debug("Blocking {}", UtilsModule.shorten(UserId))
				self.service:SubscribeBlock(UserId)
			end
		end)
		
		if VoiceChatService.UseNewAudioApi then
			self:hookupAudioDeviceInputListener()
		end
		if self.service.TempSetMicMutedToggleMic then
			self.tempSetMicMutedToggleMicConnection = self.service.TempSetMicMutedToggleMic:connect(function()
				-- upvalues: self (copy)
				self:ToggleMic("TempSetMicMutedToggleMic")
			end)
		end
		if FFlagEnableVoiceChatMuteForVideoCaptures then
			self.videoCaptureInProgressConnection = self.CaptureService.VideoCaptureInProgress:connect(function(IsInProgress)
				-- upvalues: self (copy), Data (upval)
				if IsInProgress then
					self.voiceCapturedDuringVideoCapture = false
				else
					self.TelemetryService:LogEvent(Data, {
						customFields = { voiceCaptured = self.voiceCapturedDuringVideoCapture }
					})
				end
			end)
		end
	end
end

local NewResult1 = nil

function Data1.CheckAudioInputExists(p6)
	-- upvalues: NewResult (copy), NewResult1 (ref), PromiseModule (copy), CryoModule (copy)
	NewResult:trace("Checking for AudioDeviceInput")
	
	if not NewResult1 then
		NewResult1 = PromiseModule.new(function(Callback: () -> (), _)
			-- upvalues: CryoModule (upval), p6 (copy), NewResult (upval)
			if #CryoModule.Dictionary.keys(p6.audioDevices) > 0 then
				NewResult:trace("Found existing AudioDeviceInput")
				Callback()
			else
				p6.audioDeviceInputAdded.Event:Connect(function()
					-- upvalues: NewResult (upval), Callback (copy)
					NewResult:trace("Found new AudioDeviceInput")
					Callback()
				end)
			end
		end)
	end
	return NewResult1
end

function Data1:checkAndUpdateSequence(Namespace, SequenceNumber): number
	if not SequenceNumber then
		return 0
	end
	if not self.SequenceNumbers[Namespace] then
		self.SequenceNumbers[Namespace] = SequenceNumber
		
		return 0
	end
	local SequenceNumberDelta = SequenceNumber - self.SequenceNumbers[Namespace]
	
	if SequenceNumberDelta > 0 then
		self.SequenceNumbers[Namespace] = SequenceNumber
	end
	return SequenceNumberDelta - 1
end

local function isIgnoredAudioInput(Object)
	-- upvalues: CoreGui (copy)
	return Object:IsDescendantOf(CoreGui)
end

function Data1:_onAudioDeviceInputAdded(AudioDeviceInput)
	-- upvalues: FFlagExpChatDictation (copy), CoreGui (copy), NewResult (copy), FFlagMicIndicatorRequiresVoiceDevice (copy), FFlagFindVoiceChatDeviceByTagModule (copy), Players (copy), UtilsModule (copy), VoiceChatService (copy), isLocalVoiceChatAudioDeviceInput (copy)
	if FFlagExpChatDictation and AudioDeviceInput:IsDescendantOf(CoreGui) then return end
	NewResult:debug("Found new audio device instance for {}", AudioDeviceInput.Player and AudioDeviceInput.Player.Name)
	self.audioDevices[AudioDeviceInput] = self:CreateAudioDeviceData(AudioDeviceInput)
	
	if FFlagMicIndicatorRequiresVoiceDevice then
		self:_setLocalAudioDevice(AudioDeviceInput, if FFlagFindVoiceChatDeviceByTagModule then isLocalVoiceChatAudioDeviceInput(AudioDeviceInput) else AudioDeviceInput.Player == Players.LocalPlayer)
	end
	self:emit("OnAudioDeviceInputAdded")
	self:StartAnalysis(AudioDeviceInput)
end

function Data1:_registerVoiceConsumerWhenDeviceReady()
	-- upvalues: Players (copy), FFlagFindVoiceChatDeviceByTagModule (copy), UtilsModule (copy), VoiceChatService (copy), NewResult (copy)
	local LocalPlayer = Players.LocalPlayer
	local VoiceChatAudioDeviceInput = if LocalPlayer then if FFlagFindVoiceChatDeviceByTagModule and UtilsModule.canFindVoiceChatAudioDeviceInputByTag(VoiceChatService) then UtilsModule.findVoiceChatAudioDeviceInput(LocalPlayer) else LocalPlayer:FindFirstChildOfClass("AudioDeviceInput") else nil
	
	if VoiceChatAudioDeviceInput or not VoiceChatService.UseNewAudioApi then
		self:_registerVoiceConsumer(VoiceChatAudioDeviceInput)
	else
		NewResult:debug("No local AudioDeviceInput yet, registering voice consumer once it's added")
		self._voiceConsumerAwaitingDevice = true
	end
end

function Data1:_registerVoiceConsumerForLocalDevice(Device)
	-- upvalues: NewResult (copy)
	self._voiceConsumerAwaitingDevice = false
	NewResult:debug("Local AudioDeviceInput added, registering voice consumer")
	self:_registerVoiceConsumer(Device)
end

function Data1:_registerVoiceConsumer(Device)
	-- upvalues: FFlagMicIndicatorRequiresVoiceDevice (copy)
	local RegisterConsumerResult = self.micManager:RegisterConsumer({
		id = "voice_chat",
		consumerType = "VoiceChat",
		device = Device
	})
	
	if FFlagMicIndicatorRequiresVoiceDevice and RegisterConsumerResult then
		self._voiceConsumerDevice = Device
	end
end

function Data1:_clearVoiceConsumerDevice()
	self._voiceConsumerAwaitingDevice = false
	self._voiceConsumerDevice = nil
end

function Data1:_setLocalAudioDevice(AudioDeviceInput, IsPlayerMatch)
	-- upvalues: NewResult (copy)
	if IsPlayerMatch == (self._localAudioDevices[AudioDeviceInput] ~= nil) then return end
	if IsPlayerMatch then
		self._localAudioDevices[AudioDeviceInput] = true
		
		if self._voiceConsumerAwaitingDevice then
			self:_registerVoiceConsumerForLocalDevice(AudioDeviceInput)
		end
	else
		self._localAudioDevices[AudioDeviceInput] = nil
		
		if self._voiceConsumerDevice == AudioDeviceInput then
			NewResult:debug("Voice consumer's AudioDeviceInput removed, registering voice consumer once a new one is added")
			self.micManager:UnregisterConsumer("voice_chat", true)
			self._voiceConsumerDevice = nil
			self._voiceConsumerAwaitingDevice = true
		end
	end
	self:emit("OnLocalAudioDeviceChanged")
end

function Data1:HasLocalVoiceDevice(): boolean
	-- upvalues: VoiceChatService (copy)
	return not VoiceChatService.UseNewAudioApi or next(self._localAudioDevices) ~= nil
end

function Data1:onInstanceAdded(AudioDeviceInput)
	if AudioDeviceInput:IsA("AudioDeviceInput") then
		self:_onAudioDeviceInputAdded(AudioDeviceInput)
	end
end

function Data1:GetSendMuteEvent()
	-- upvalues: RobloxReplicatedStorage (copy)
	if not self.SendMuteEvent then
		self.SendMuteEvent = RobloxReplicatedStorage:WaitForChild("SetUserActive", 10)
	end
	return self.SendMuteEvent
end

function Data1:GetToggleVoiceChangerEvent()
	-- upvalues: ReplicatedStorage (copy)
	if not self.SendVoiceChangerEvent then
		self.SendVoiceChangerEvent = ReplicatedStorage:WaitForChild("ToggleUserVoiceChanger", 10)
	end
	return self.SendVoiceChangerEvent
end

function Data1:GetInputToModifierWire()
	-- upvalues: Players (copy)
	if not self.InputToModifierWire then
		self.InputToModifierWire = Players.LocalPlayer:FindFirstChild("InputToModifier")
	end
	return self.InputToModifierWire
end

function Data1:GetPartyVoiceDeviceInput()
	-- upvalues: Players (copy)
	if not self.PartyVoiceDeviceInput then
		self.PartyVoiceDeviceInput = Players.LocalPlayer:FindFirstChild("PartyVoiceDeviceInput")
	end
	return self.PartyVoiceDeviceInput
end

function Data1:GetSetVoicePackEvent()
	-- upvalues: ReplicatedStorage (copy)
	if not self.SetVoicePackEvent then
		self.SetVoicePackEvent = ReplicatedStorage:WaitForChild("SetVoicePack", 10)
	end
	return self.SetVoicePackEvent
end

function Data1:GetVoiceChangerWasToggledEvent()
	-- upvalues: ReplicatedStorage (copy)
	if not self.VoiceChangerWasToggledEvent then
		self.VoiceChangerWasToggledEvent = ReplicatedStorage:WaitForChild("VoiceChangerWasToggled", 3)
	end
	return self.VoiceChangerWasToggledEvent
end

local function WireUp(SourceInstance, Parent) --[[ Line: 2351 | Recovered 1 call inlined by the compiler ]]
	local Wire = Instance.new("Wire")
	Wire.SourceInstance = SourceInstance
	Wire.TargetInstance = Parent
	Wire.Parent = Parent
	
	return Wire
end

local function GetAnalysisHost()
	-- upvalues: RobloxReplicatedStorage (copy)
	return RobloxReplicatedStorage
end

function Data1:GetAnalyzer(Player)
	-- upvalues: RobloxReplicatedStorage (copy)
	local Text = Player.Name .. "_Analyzer"
	local Text1 = RobloxReplicatedStorage:FindFirstChild(Text)
	
	if not Text1 then
		Text1 = Instance.new("AudioAnalyzer")
		Text1.SpectrumEnabled = false
		Text1.Name = Text
		Text1.Parent = RobloxReplicatedStorage
	end
	return Text1
end

local function toDecibels(PeakLevel: number): number --[[ Line: 2377 | Recovered 1 call inlined by the compiler ]]
	return math.log10(PeakLevel) * 20
end

function Data1.IsSignalActive(p6, UserId): boolean
	-- upvalues: v1 (copy), Players (copy), toDecibels (copy)
	if v1 then
		local Player = Players:GetPlayerByUserId(UserId)
		
		return if Player then toDecibels(p6:GetAnalyzer(Player).PeakLevel) > -36 else false
	else
		return false
	end
end

function Data1:StopAnalysis(AudioDeviceInput)
	-- upvalues: v1 (copy), RobloxReplicatedStorage (copy)
	if not v1 then return end
	for _, ConnectedWire in AudioDeviceInput:GetConnectedWires("Output") do
		local TargetInstance = ConnectedWire.TargetInstance
		
		if TargetInstance and TargetInstance:IsDescendantOf(RobloxReplicatedStorage) then
			ConnectedWire:Destroy()
		end
	end
end

function Data1:StartAnalysis(SourceInstance)
	-- upvalues: v1 (copy), WireUp (copy)
	if not v1 then return end
	self:StopAnalysis(SourceInstance)
	local Player = SourceInstance.Player
	
	if Player then
		local Analyzer = self:GetAnalyzer(Player)
		local _ = WireUp(SourceInstance, Analyzer)
	end
end

function Data1.GetVoiceConnectCookie(p6)
	-- upvalues: ConstantsModule (copy)
	local Success, Result = pcall(function()
		-- upvalues: p6 (copy), ConstantsModule (upval)
		return p6.AppStorageService:GetItem(ConstantsModule.VOICE_CONNECT_DISCONNECT_KEY_V3)
	end)
	
	return if Success and Result then Result else ""
end

function Data1.GetVoiceConnectCookieValue(p6): boolean
	-- upvalues: ConstantsModule (copy)
	local Success, Result = pcall(function()
		-- upvalues: p6 (copy), ConstantsModule (upval)
		return p6.AppStorageService:GetItem(ConstantsModule.VOICE_CONNECT_DISCONNECT_KEY_V3)
	end)
	
	return not Success or Result == "true"
end

function Data1.SetVoiceConnectCookieValue(p6, p7)
	-- upvalues: ConstantsModule (copy)
	return (pcall(function()
		-- upvalues: p6 (copy), ConstantsModule (upval), p7 (copy)
		p6.AppStorageService:SetItem(ConstantsModule.VOICE_CONNECT_DISCONNECT_KEY_V3, (tostring(p7)))
		p6.AppStorageService:Flush()
	end))
end

function Data1.GetVoiceRewarmCookie(p6)
	-- upvalues: ConstantsModule (copy), NewResult (copy)
	local Success, Result = pcall(function()
		-- upvalues: p6 (copy), ConstantsModule (upval)
		return p6.AppStorageService:GetItem(ConstantsModule.VOICE_REWARM_KEY)
	end)
	
	if Success and Result then
		NewResult:debug("Got voice re-warm cookie: {}", Result)
		
		return Result
	else
		NewResult:debug("Voice re-warm cookie not set, returning empty string")
		
		return ""
	end
end

function Data1.SetVoiceRewarmCookie(p6, p7)
	-- upvalues: NewResult (copy), ConstantsModule (copy)
	NewResult:debug("Setting voice re-warm cookie to {}", p7)
	pcall(function()
		-- upvalues: p6 (copy), ConstantsModule (upval), p7 (copy)
		p6.AppStorageService:SetItem(ConstantsModule.VOICE_REWARM_KEY, (tostring(p7)))
		p6.AppStorageService:Flush()
	end)
end

function Data1:ShouldRewarmUser(): boolean
	local VoiceRewarmCookie = self:GetVoiceRewarmCookie()
	
	return VoiceRewarmCookie == "" or (tonumber(VoiceRewarmCookie) or 0) < game:GetFastInt("VoiceRewarmReArmCount")
end

function Data1:ConsumeVoiceRewarm()
	self:SetVoiceRewarmCookie((tostring(game:GetFastInt("VoiceRewarmReArmCount"))))
end

function Data1.SetNewUserFTUXCookieValue(p6, p7)
	-- upvalues: ConstantsModule (copy)
	return (pcall(function()
		-- upvalues: p6 (copy), ConstantsModule (upval), p7 (copy)
		p6.AppStorageService:SetItem(ConstantsModule.SEAMLESS_VOICE_FTUX_KEY, (tostring(p7)))
		p6.AppStorageService:Flush()
	end))
end

function Data1:SetAndSyncActive(p6, ShouldLocalAudioDeviceBeActive)
	-- upvalues: GetFFlagCoreMicManagerRefactorModule (copy), Players (copy)
	if GetFFlagCoreMicManagerRefactorModule() then
		return self.micManager:SetAndSyncActive(p6, ShouldLocalAudioDeviceBeActive)
	end
	p6.Active = ShouldLocalAudioDeviceBeActive
	local SendMuteEvent = self:GetSendMuteEvent()
	
	if SendMuteEvent and p6.Player == Players.LocalPlayer then
		SendMuteEvent:FireServer(ShouldLocalAudioDeviceBeActive)
	end
end

function Data1:CreateAudioDeviceData(Object)
	-- upvalues: Players (copy), EnableMutedByLocalUserEngineFeature (copy), FFlagHideMicWhileJoinVoiceShown (copy), GetFFlagCoreMicManagerRefactorModule (copy), NewResult (copy), FFlagMicIndicatorRequiresVoiceDevice (copy), FFlagFindVoiceChatDeviceByTagModule (copy), UtilsModule (copy), VoiceChatService (copy), FFlagDebugShowAudioDeviceInputDebugger (copy), isLocalVoiceChatAudioDeviceInput (copy)
	local T = {}
	local IsPlayerMatch = Object.Player == Players.LocalPlayer
	
	if EnableMutedByLocalUserEngineFeature then
		if not Object.MutedByLocalUser then
			if self.muteAll and not IsPlayerMatch then
				Object.MutedByLocalUser = true
			end
			if Object.Player and self.mutedPlayers[Object.Player.UserId] then
				Object.MutedByLocalUser = true
			end
		end
	elseif Object.Active then
		if self.muteAll and not IsPlayerMatch then
			Object.Active = false
		end
		if Object.Player and self.mutedPlayers[Object.Player.UserId] then
			Object.Active = false
		end
	end
	if Object.Active and IsPlayerMatch and self.localMuted == nil then
		self:SetAndSyncActive(Object, false)
	end
	local FFlagCoreMicManagerRefactorModule = FFlagHideMicWhileJoinVoiceShown and GetFFlagCoreMicManagerRefactorModule()
	
	if FFlagCoreMicManagerRefactorModule and IsPlayerMatch and self.localMuted ~= nil and not self.isInCall then
		local ShouldLocalAudioDeviceBeActive = self.micManager:_shouldLocalAudioDeviceBeActive()
		
		if Object.Active ~= ShouldLocalAudioDeviceBeActive then
			NewResult:debug("Mismatch between the mic state and device.Active")
			self:SetAndSyncActive(Object, ShouldLocalAudioDeviceBeActive)
		end
	elseif IsPlayerMatch and self.localMuted ~= nil and self.localMuted ~= not Object.Active and not self.isInCall then
		NewResult:debug("Mismatch between LocalMuted and device.Active")
		local NoLocalMuted = not self.localMuted
		Object.Active = NoLocalMuted
		local SendMuteEvent = self:GetSendMuteEvent()
		
		if SendMuteEvent then
			SendMuteEvent:FireServer(NoLocalMuted)
		end
	elseif self.isInCall and IsPlayerMatch then
		local NoCallMutedState = not self.callMutedState
		NewResult:debug("Overwriting Active State to match Iris call. .Active = {}", NoCallMutedState)
		Object.Active = NoCallMutedState
		local SendMuteEvent = self:GetSendMuteEvent()
		
		if SendMuteEvent then
			SendMuteEvent:FireServer(NoCallMutedState)
		end
	end
	T.onPlayerChanged = Object:GetPropertyChangedSignal("Player"):Connect(function()
		-- upvalues: IsPlayerMatch (ref), Object (copy), Players (upval), self (copy), NewResult (upval), FFlagCoreMicManagerRefactorModule (copy), EnableMutedByLocalUserEngineFeature (upval), FFlagMicIndicatorRequiresVoiceDevice (upval), FFlagFindVoiceChatDeviceByTagModule (upval), UtilsModule (upval), VoiceChatService (upval), isLocalVoiceChatAudioDeviceInput (upval)
		IsPlayerMatch = Object.Player == Players.LocalPlayer
		
		if IsPlayerMatch then
			if Object.Active and self.localMuted == nil then
				NewResult:debug("Player is still in connecting state, setting Active to false")
				self:SetAndSyncActive(Object, false)
			elseif FFlagCoreMicManagerRefactorModule and self.localMuted ~= nil then
				local ShouldLocalAudioDeviceBeActive = self.micManager:_shouldLocalAudioDeviceBeActive()
				
				if Object.Active ~= ShouldLocalAudioDeviceBeActive then
					NewResult:debug("Mismatch between the mic state and device.Active")
					self:SetAndSyncActive(Object, ShouldLocalAudioDeviceBeActive)
				end
			elseif self.localMuted ~= nil and self.localMuted ~= not Object.Active then
				NewResult:debug("Mismatch between LocalMuted and device.Active")
				self:SetAndSyncActive(Object, not self.localMuted)
			end
		elseif self.muteAll or Object.Player and self.mutedPlayers[Object.Player.UserId] then
			if EnableMutedByLocalUserEngineFeature then
				Object.MutedByLocalUser = true
			else
				Object.Active = false
			end
		end
		if FFlagMicIndicatorRequiresVoiceDevice then
			self:_setLocalAudioDevice(Object, if FFlagFindVoiceChatDeviceByTagModule then isLocalVoiceChatAudioDeviceInput(Object) else IsPlayerMatch)
		end
		self:emit("OnDevicePlayerChanged")
		self:StartAnalysis(Object)
	end)
	T.onMutedChanged = Object:GetPropertyChangedSignal("Muted"):Connect(function()
		-- upvalues: self (copy)
		self:emit("OnDeviceMuteChanged")
	end)
	
	if EnableMutedByLocalUserEngineFeature then
		if FFlagDebugShowAudioDeviceInputDebugger then
			T.onActiveChanged = Object:GetPropertyChangedSignal("Active"):Connect(function()
				-- upvalues: self (copy)
				self:emit("OnDeviceActiveChanged")
			end)
			T.onMutedByLocalUserChanged = Object:GetPropertyChangedSignal("MutedByLocalUser"):Connect(function()
				-- upvalues: self (copy)
				self:emit("OnDeviceMutedByLocalUserChanged")
			end)
		end
	else
		T.onActiveChanged = Object:GetPropertyChangedSignal("Active"):Connect(function()
			-- upvalues: self (copy), IsPlayerMatch (ref), Object (copy)
			self:emit("OnDeviceActiveChanged")
			
			if self.muteAll and not IsPlayerMatch then
				Object.Active = false
			end
			if Object.Player and self.mutedPlayers[Object.Player.UserId] then
				Object.Active = false
			end
		end)
	end
	if VoiceChatService.UseNewAudioApi then
		T.onActiveChangedDisconnectGuard = Object:GetPropertyChangedSignal("Active"):Connect(function()
			-- upvalues: Object (copy), Players (upval), self (copy)
			if Object.Active and Object.Player == Players.LocalPlayer and self.localMuted == nil then
				self:SetAndSyncActive(Object, false)
			end
		end)
	end
	return T
end

function Data1:onInstanceRemove(AudioDeviceInput)
	-- upvalues: FFlagExpChatDictation (copy), CoreGui (copy), NewResult (copy), EnableMutedByLocalUserEngineFeature (copy), FFlagDebugShowAudioDeviceInputDebugger (copy), FFlagMicIndicatorRequiresVoiceDevice (copy), v1 (copy)
	if AudioDeviceInput:IsA("AudioDeviceInput") then
		if FFlagExpChatDictation and AudioDeviceInput:IsDescendantOf(CoreGui) then return end
		self:StopAnalysis(AudioDeviceInput)
		NewResult:trace("Removing AudioDeviceInput {} {} {}", AudioDeviceInput, "for user", AudioDeviceInput.Player and AudioDeviceInput.Player.UserId)
		local AudioDevice = self.audioDevices[AudioDeviceInput]
		
		if AudioDevice then
			if EnableMutedByLocalUserEngineFeature then
				if FFlagDebugShowAudioDeviceInputDebugger then
					if AudioDevice.onActiveChanged then
						AudioDevice.onActiveChanged:Disconnect()
					end
					if AudioDevice.onMutedByLocalUserChanged then
						AudioDevice.onMutedByLocalUserChanged:Disconnect()
					end
				end
			else
				AudioDevice.onActiveChanged:Disconnect()
			end
			AudioDevice.onMutedChanged:Disconnect()
			AudioDevice.onPlayerChanged:Disconnect()
			
			if AudioDevice.onActiveChangedDisconnectGuard then
				AudioDevice.onActiveChangedDisconnectGuard:Disconnect()
			end
		end
		self.audioDevices[AudioDeviceInput] = nil
		
		if FFlagMicIndicatorRequiresVoiceDevice then
			self:_setLocalAudioDevice(AudioDeviceInput, false)
		end
		self:emit("OnAudioDeviceInputRemoved")
		
		if v1 and AudioDeviceInput.Player then
			self:GetAnalyzer(AudioDeviceInput.Player):Destroy()
		end
	end
end

function Data1:hookupAudioDeviceInputListener()
	-- upvalues: NewResult (copy), Players (copy), FFlagUseAudioDeviceInputAddedSignal (copy), SoundService (copy), VoiceChatService (copy), CollectionService (copy), UtilsModule (copy)
	NewResult:debug("Hooking up audio device listeners")
	local LocalPlayer = Players.LocalPlayer
	
	if FFlagUseAudioDeviceInputAddedSignal then
		SoundService.AudioDeviceInputAdded:Connect(function(p6)
			-- upvalues: self (copy)
			self:_onAudioDeviceInputAdded(p6)
		end)
	else
		SoundService.AudioInstanceAdded:Connect(function(AudioDeviceInput)
			-- upvalues: self (copy)
			self:onInstanceAdded(AudioDeviceInput)
		end)
	end
	local AudioDeviceInput = LocalPlayer:FindFirstChildOfClass("AudioDeviceInput")
	NewResult:debug("Found local user audio device {}", AudioDeviceInput)
	
	if AudioDeviceInput then
		self:onInstanceAdded(AudioDeviceInput)
	end
	if VoiceChatService.EnableDefaultVoice then
		NewResult:debug("Creating default voice listener")
		
		if not game:GetEngineFeature("SoundServiceControlsDefaultListenerLocation") then
			local AudioListener = Instance.new("AudioListener")
			AudioListener.Parent = workspace.CurrentCamera
			local Wire = Instance.new("Wire")
			Wire.Parent = AudioListener
			local AudioDeviceOutput = Instance.new("AudioDeviceOutput")
			AudioDeviceOutput.Parent = Wire
			Wire.SourceInstance = AudioListener
			Wire.TargetInstance = AudioDeviceOutput
		end
		for _, Value in CollectionService:GetTagged("RbxDefaultVoiceEmitter") do
			UtilsModule.destroyDefaultEmitter(Value)
		end
		CollectionService:GetInstanceAddedSignal("RbxDefaultVoiceEmitter"):Connect(UtilsModule.destroyDefaultEmitter)
		LocalPlayer.CharacterAdded:Connect(UtilsModule.avoidEmitting)
		
		if LocalPlayer.Character then
			UtilsModule.avoidEmitting(LocalPlayer.Character)
		end
	end
	game.DescendantRemoving:Connect(function(Descendant)
		-- upvalues: self (copy)
		self:onInstanceRemove(Descendant)
	end)
	
	for _, Descendant in game:GetDescendants() do
		self:onInstanceAdded(Descendant)
	end
	Players.PlayerRemoving:Connect(function(Player)
		-- upvalues: self (copy)
		for AudioDevice in self.audioDevices do
			if AudioDevice.Player and AudioDevice.Player == Player then
				self:onInstanceRemove(AudioDevice)
			end
		end
	end)
end

function Data1.RejoinCurrentChannel(p6)
	-- upvalues: NewResult (copy)
	pcall(function()
		-- upvalues: p6 (copy), NewResult (upval)
		local GroupId = p6.service:GetGroupId()
		
		if GroupId and GroupId ~= "" then
			local IsPublishPaused = p6.service:IsPublishPaused()
			p6.service:Leave()
			NewResult:debug("Rejoining current channel {}", GroupId)
			p6.participants = {}
			p6.participantsUpdate:Fire(p6.participants)
			
			if not p6.service:JoinByGroupIdToken(GroupId, IsPublishPaused, true) then
				p6:emit("OnInitialJoinFailed")
			end
		end
	end)
end

function Data1.RejoinChannel(p6, GroupId, IsMicMuted)
	-- upvalues: NewResult (copy)
	NewResult:debug("Rejoining previous channel {} with mute status {}", GroupId, IsMicMuted)
	
	if GroupId and GroupId ~= "" then
		pcall(function()
			-- upvalues: p6 (copy), GroupId (copy), IsMicMuted (copy)
			p6.service:Leave()
			p6.participants = {}
			p6.participantsUpdate:Fire(p6.participants)
			
			if not p6.service:JoinByGroupIdToken(GroupId, IsMicMuted, true) then
				p6:emit("OnInitialJoinFailed")
			end
		end)
	end
end

function Data1:RejoinVoice()
	-- upvalues: GetFFlagVoiceChatClientRewriteMasterLuaFunction (copy), NewResult (copy), VoiceChatService (copy)
	if GetFFlagVoiceChatClientRewriteMasterLuaFunction() then
		NewResult:debug("Rejoining voice")
		self.participants = {}
		self.participantsUpdate:Fire(self.participants)
		VoiceChatService:rejoinVoice()
	end
end

function Data1:watchSignalR()
	-- upvalues: WatchedNamespaces (copy), UtilsModule (copy), NewResult (copy)
	self.signalRConnection = self.NotificationService.RobloxEventReceived:Connect(function(EventData)
		-- upvalues: WatchedNamespaces (upval), UtilsModule (upval), self (copy), NewResult (upval)
		local Namespace = EventData.namespace
		
		if not WatchedNamespaces[Namespace] then return end
		local JsonDecodeResult = UtilsModule.jsonDecode(EventData.detail)
		local SignalREvent = self.SignalREventTable[JsonDecodeResult.type]
		
		if SignalREvent then
			SignalREvent:Fire(JsonDecodeResult)
		end
		local SequenceNumber = JsonDecodeResult.SequenceNumber
		NewResult:trace("SignalR message {}: {}", Namespace, SequenceNumber)
		local CheckAndUpdateSequenceResult: number = self:checkAndUpdateSequence(Namespace, SequenceNumber)
		
		if CheckAndUpdateSequenceResult > 0 then
			self.Analytics:reportReconnectDueToMissedSequence()
			
			return
		end
		if CheckAndUpdateSequenceResult < -1 then
			self.Analytics:reportOutOfOrderSequence()
		end
	end)
	self.signalRConnectionChanged = self.NotificationService.RobloxConnectionChanged:Connect(function(ConnectionName, ConnectionState, _, NamespaceSequenceNumbers)
		-- upvalues: NewResult (upval), UtilsModule (upval), WatchedNamespaces (upval), self (copy)
		if ConnectionName == "signalR" then
			if ConnectionState ~= Enum.ConnectionState.Connected then
				NewResult:info("SignalR disconnected")
				
				return
			end
			for i, Value in pairs(UtilsModule.jsonDecode(NamespaceSequenceNumbers)) do
				if WatchedNamespaces[i] then
					NewResult:trace("SignalR message {}: {}", i, Value)
					local CheckAndUpdateSequenceResult: number = self:checkAndUpdateSequence(i, Value)
					
					if CheckAndUpdateSequenceResult > 0 then
						self.Analytics:reportReconnectDueToMissedSequence()
					elseif CheckAndUpdateSequenceResult < -1 then
						self.Analytics:reportOutOfOrderSequence()
					end
				end
			end
		end
	end)
end

function Data1:StopSignalRConnection()
	if self.signalRConnectionChanged then
		self.signalRConnectionChanged:Disconnect()
		self.signalRConnectionChanged = nil
	end
	if self.signalRConnection then
		self.signalRConnection:Disconnect()
		self.signalRConnection = nil
	end
end

function Data1:getService()
	return self.service
end

function Data1:ToggleMic(Context)
	-- upvalues: GetFFlagCoreMicManagerRefactorModule (copy), NewResult (copy), GetFFlagJoinWithoutMicPermissionsFunction (copy), PermissionState (copy), PermissionsProtocol (copy), VoiceChatService (copy), Players (copy)
	self:ensureInitialized("toggle mic")
	
	if GetFFlagCoreMicManagerRefactorModule() then
		return self.micManager:SetMicActive(self.micManager.localMuted, Context)
	end
	if self.localMuted == nil then
		NewResult:trace("ToggleMic context: {} - Voice not connected yet", Context)
		
		return
	end
	NewResult:trace("ToggleMic context: {}", Context)
	
	if GetFFlagJoinWithoutMicPermissionsFunction() then
		if self.permissionState == PermissionState.PENDING_MIC then
			NewResult:debug("In pending mic mode, requesting permission")
			self:emit("GetPermissions", function(p6)
				-- upvalues: self (copy), PermissionState (upval), NewResult (upval), Context (copy)
				self.permissionState = if p6.hasMicPermissions then PermissionState.LISTEN_AND_TALK else PermissionState.LISTEN_ONLY
				NewResult:debug("Got permissions, setting state to {}", self.permissionState)
				self:ToggleMic(Context)
			end, { PermissionsProtocol.Permissions.MICROPHONE_ACCESS }, false)
			
			return
		end
		if self.permissionState == PermissionState.LISTEN_ONLY then
			NewResult:debug("User tried to unmute despite being in listen only mode")
			self:emit("OnPermissionRequested")
			
			return
		end
	end
	if self.isPlayerWatchingAd then
		NewResult:trace("User is watching an ad, skipping toggling mic")
		
		return
	end
	if VoiceChatService.UseNewAudioApi then
		self.localMuted = not self.localMuted
		local NoLocalMuted = not self.localMuted
		NewResult:trace("Setting self mute to {} context: {}", NoLocalMuted, Context)
		local SendMuteEvent = self:GetSendMuteEvent()
		
		if SendMuteEvent then
			SendMuteEvent:FireServer(NoLocalMuted)
			
			for AudioDevice in self.audioDevices do
				if AudioDevice.Player and AudioDevice.Player == Players.LocalPlayer then
					AudioDevice.Active = NoLocalMuted
				end
			end
			self.muteChanged:Fire(self.localMuted)
		else
			NewResult:error("Could not find SendMuteEvent")
		end
	else
		local Inverted = not self.service:IsPublishPaused()
		NewResult:trace("Setting self mute to {} context: {}", Inverted, Context)
		self.service:PublishPause(Inverted)
		self.localMuted = Inverted
		self.muteChanged:Fire(Inverted)
	end
	if not self.localMuted then
		self.talkingChanged:Fire(self.isTalking)
		self:emit("OnShowDataConsentToast")
	end
	if Context then
		self.Analytics:reportVoiceMuteSelf((self:JoinWithVoiceMuteData({ context = Context, muted = self.localMuted })))
	end
end

function Data1:ToggleVoiceChanger(_)
	-- upvalues: VoiceChatService (copy), NewResult (copy)
	self:ensureInitialized("toggle voice changer")
	
	if self.localMuted == nil then return end
	if VoiceChatService.UseNewAudioApi then
		self.isVoiceChangerActive = not self.isVoiceChangerActive
		NewResult:trace("setting voice changer active to {}", self.isVoiceChangerActive)
		local ToggleVoiceChangerEvent = self:GetToggleVoiceChangerEvent()
		
		if ToggleVoiceChangerEvent then
			ToggleVoiceChangerEvent:FireServer(self.isVoiceChangerActive)
			self.voiceChangerChanged:Fire(self.isVoiceChangerActive)
		else
			NewResult:error("Could not find ToggleVoiceChangerEvent")
		end
	else
		self.isVoiceChangerActive = false
		NewResult:trace("forcibly disabling voice changer since using old audio api", self.isVoiceChangerActive)
		local ToggleVoiceChangerEvent1 = self:GetToggleVoiceChangerEvent()
		
		if ToggleVoiceChangerEvent1 then
			ToggleVoiceChangerEvent1:FireServer(self.isVoiceChangerActive)
			self.voiceChangerChanged:Fire(self.isVoiceChangerActive)
		else
			NewResult:error("Could not find ToggleVoiceChangerEvent")
		end
	end
end

function Data1:ToggleVoiceChangerHearMyself(_)
	-- upvalues: VoiceChatService (copy), NewResult (copy)
	if self.localMuted == nil then return end
	if VoiceChatService.UseNewAudioApi then
		self.isVoiceChangerHearMyselfActive = not self.isVoiceChangerHearMyselfActive
		local InputToModifierWire = self:GetInputToModifierWire()
		local PartyVoiceDeviceInput = self:GetPartyVoiceDeviceInput()
		
		if InputToModifierWire and PartyVoiceDeviceInput then
			NewResult:trace("setting voice changer hear myself active to {}", self.isVoiceChangerHearMyselfActive)
			
			if self.isVoiceChangerHearMyselfActive then
				InputToModifierWire.SourceInstance = PartyVoiceDeviceInput
			else
				InputToModifierWire.SourceInstance = nil
			end
			self.voiceChangerHearMyselfChanged:Fire(self.isVoiceChangerHearMyselfActive)
		else
			NewResult:error("Could not find InputToModifierWire or PartyVoiceDeviceInput")
		end
	end
end

function Data1:SetVoicePack(CurrentVoicePack)
	-- upvalues: VoiceChatService (copy), NewResult (copy)
	self:ensureInitialized("set voice pack")
	
	if self.localMuted == nil then return end
	if VoiceChatService.UseNewAudioApi then
		self.currentVoicePack = CurrentVoicePack
		NewResult:trace("setting current voice pack to {}", self.currentVoicePack)
		local SetVoicePackEvent = self:GetSetVoicePackEvent()
		
		if SetVoicePackEvent then
			SetVoicePackEvent:FireServer("VoicePack_" .. self.currentVoicePack)
			
			return
		end
		NewResult:error("Could not find SetVoicePackEvent")
	end
end

function Data1:JoinWithVoiceMuteData(p6)
	-- upvalues: Players (copy), CryoModule (copy)
	return CryoModule.Dictionary.join({
		userId = Players.LocalPlayer.UserId,
		clientSessionId = self:GetSessionId(),
		channelId = self:GetChannelId()
	}, p6)
end

function Data1:_reportJoinFailed(p6, Error1)
	self.Analytics:reportVoiceChatJoinResult(false, p6, Error1)
	self:emit("OnReportJoinFailed", p6)
end

function Data1:_registerVoiceChatConsumerOnJoined(VoiceChatState)
	-- upvalues: GetFFlagMicConsumerRegistryModule (copy), GetFFlagCoreMicManagerRefactorModule (copy), FFlagMicIndicatorRequiresVoiceDevice (copy), Players (copy), FFlagFindVoiceChatDeviceByTagModule (copy), UtilsModule (copy), VoiceChatService (copy)
	if not GetFFlagMicConsumerRegistryModule() or not GetFFlagCoreMicManagerRefactorModule() or VoiceChatState ~= Enum.VoiceChatState.Joined then return end
	if FFlagMicIndicatorRequiresVoiceDevice then
		self:_registerVoiceConsumerWhenDeviceReady()
	else
		local LocalPlayer = Players.LocalPlayer
		self.micManager:RegisterConsumer({
			id = "voice_chat",
			consumerType = "VoiceChat",
			device = if LocalPlayer then if FFlagFindVoiceChatDeviceByTagModule and UtilsModule.canFindVoiceChatAudioDeviceInputByTag(VoiceChatService) then UtilsModule.findVoiceChatAudioDeviceInput(LocalPlayer) else LocalPlayer:FindFirstChildOfClass("AudioDeviceInput") else nil
		})
	end
end

function Data1:_applyVoiceRejoinMicState(VoiceChatState, IsJoiningMatch: boolean, Enabled)
	-- upvalues: GetFFlagCoreMicManagerRefactorModule (copy), VoiceChatService (copy)
	if self.localMuted ~= nil then
		self._mutedBeforeRejoin = self.localMuted
	end
	if VoiceChatState == Enum.VoiceChatState.JoiningRetry then
		IsJoiningMatch = true
	end
	if IsJoiningMatch then
		self.localMuted = nil
		self:_syncLocalAudioDeviceActive()
		
		return IsJoiningMatch, Enabled
	end
	if VoiceChatState ~= Enum.VoiceChatState.Joined then
		return IsJoiningMatch, Enabled
	end
	local IsMutedBeforeRejoin = self._mutedBeforeRejoin == true
	self._mutedBeforeRejoin = nil
	
	if not IsMutedBeforeRejoin or Enabled ~= false or not GetFFlagCoreMicManagerRefactorModule() then
		return IsJoiningMatch, Enabled
	end
	if not VoiceChatService.UseNewAudioApi then
		self.service:PublishPause(true)
	end
	self.localMuted = true
	self.muteChanged:Fire(true)
	self:_syncLocalAudioDeviceActive()
	
	return IsJoiningMatch, true
end

function Data1:_syncLocalAudioDeviceActive()
	-- upvalues: GetFFlagCoreMicManagerRefactorModule (copy), VoiceChatService (copy), Players (copy)
	if GetFFlagCoreMicManagerRefactorModule() then
		return self.micManager:SyncLocalAudioDeviceActive()
	end
	if not VoiceChatService.UseNewAudioApi then return end
	local NoLocalMuted: boolean = self.localMuted ~= nil and not self.localMuted
	
	for AudioDevice in self.audioDevices do
		if AudioDevice.Player and AudioDevice.Player == Players.LocalPlayer then
			AudioDevice.Active = NoLocalMuted
		end
	end
end

function Data1:_setupEarlyAudioDeviceGuard()
	-- upvalues: GetFFlagCoreMicManagerRefactorModule (copy), VoiceChatService (copy), FFlagExpChatDictation (copy), CoreGui (copy), Players (copy), FFlagUseAudioDeviceInputAddedSignal (copy), SoundService (copy)
	if GetFFlagCoreMicManagerRefactorModule() then
		return self.micManager:SetupEarlyAudioDeviceGuard()
	end
	local function shouldDeactivate(Object): boolean --[[ Line: 3099 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: VoiceChatService (upval), FFlagExpChatDictation (upval), CoreGui (upval), Players (upval), self (copy)
		return VoiceChatService.UseNewAudioApi and (not (FFlagExpChatDictation and Object:IsDescendantOf(CoreGui)) and (Object.Player == Players.LocalPlayer and (Object.Active and self.localMuted == nil)))
	end
	
	local function guardDevice(AudioDeviceInput)
		-- upvalues: VoiceChatService (upval), FFlagExpChatDictation (upval), CoreGui (upval), Players (upval), self (copy), shouldDeactivate (copy)
		if shouldDeactivate(AudioDeviceInput) then
			AudioDeviceInput.Active = false
		end
		AudioDeviceInput:GetPropertyChangedSignal("Player"):Connect(function()
			-- upvalues: AudioDeviceInput (copy), VoiceChatService (upval), FFlagExpChatDictation (upval), CoreGui (upval), Players (upval), self (upval), shouldDeactivate (upval)
			if shouldDeactivate(AudioDeviceInput) then
				AudioDeviceInput.Active = false
			end
		end)
		AudioDeviceInput:GetPropertyChangedSignal("Active"):Connect(function()
			-- upvalues: AudioDeviceInput (copy), VoiceChatService (upval), FFlagExpChatDictation (upval), CoreGui (upval), Players (upval), self (upval), shouldDeactivate (upval)
			if shouldDeactivate(AudioDeviceInput) then
				AudioDeviceInput.Active = false
			end
		end)
	end
	
	if FFlagUseAudioDeviceInputAddedSignal then
		SoundService.AudioDeviceInputAdded:Connect(function(p6)
			-- upvalues: guardDevice (copy)
			guardDevice(p6)
		end)
	else
		SoundService.AudioInstanceAdded:Connect(function(AudioDeviceInput)
			-- upvalues: guardDevice (copy)
			if AudioDeviceInput:IsA("AudioDeviceInput") then
				guardDevice(AudioDeviceInput)
			end
		end)
	end
	for _, AudioDeviceInput in game:GetDescendants() do
		if AudioDeviceInput:IsA("AudioDeviceInput") then
			guardDevice(AudioDeviceInput)
		end
	end
end

function Data1:_waitForAdToStopPlaying(Players)
	-- upvalues: PromiseModule (copy), NewResult (copy)
	if Players:IsAdPlaying() then
		NewResult:debug("Holding the voice join until the ad is done playing")
		
		return PromiseModule.new(function(Callback1, _, Callback: (any) -> ())
			-- upvalues: Players (copy)
			local Connection = nil
			Connection = Players.AdPlayingChanged:Connect(function(p6)
				-- upvalues: Connection (ref), Callback1 (copy)
				if not p6 then
					Connection:Disconnect()
					Callback1()
				end
			end)
			Callback(function()
				-- upvalues: Connection (ref)
				Connection:Disconnect()
			end)
		end)
	else
		return PromiseModule.resolve()
	end
end

function Data1:_asyncInit()
	-- upvalues: FFlagVoiceDeferJoinWhileAdPlayingModule (copy), Players (copy), NewResult (copy), MinVoiceChatApiVersionIsContextEnabled (copy), GetFFlagVoiceChatClientRewriteMasterLuaFunction (copy), VoiceChatService (copy), AnalyticsModule (copy), PromiseModule (copy)
	self:CheckCallState()
	self:_setupEarlyAudioDeviceGuard()
	local CanUseServiceAsync = self:canUseServiceAsync()
	
	if FFlagVoiceDeferJoinWhileAdPlayingModule then
		CanUseServiceAsync = CanUseServiceAsync:andThen(function(Result)
			-- upvalues: self (copy), Players (upval)
			return self:_waitForAdToStopPlaying(Players):andThen(function()
				-- upvalues: Result (copy)
				return Result
			end)
		end)
	end
	return CanUseServiceAsync:andThen(function(_)
		-- upvalues: NewResult (upval), MinVoiceChatApiVersionIsContextEnabled (upval), self (copy), GetFFlagVoiceChatClientRewriteMasterLuaFunction (upval), VoiceChatService (upval), AnalyticsModule (upval), PromiseModule (upval)
		local ServiceName = "VoiceChatService"
		
		if game:GetEngineFeature("UseNewVoiceChatService") then
			ServiceName = "VoiceChatInternal"
			NewResult:debug("Using VoiceChatInternal")
		end
		local Success, Result = pcall(function()
			-- upvalues: ServiceName (ref), MinVoiceChatApiVersionIsContextEnabled (upval), self (upval)
			local ServiceName1 = game:GetService(ServiceName)
			
			if ServiceName1 and (ServiceName1:GetVoiceChatApiVersion() < MinVoiceChatApiVersionIsContextEnabled or ServiceName1:IsContextVoiceEnabled()) then
				self.voiceEnabled = true
				self.service = ServiceName1
				self:SetupParticipantListeners()
			end
		end)
		
		if GetFFlagVoiceChatClientRewriteMasterLuaFunction() then
			VoiceChatService:joinVoice()
			NewResult:debug("Starting Voice Chat Client Join Operation")
		else
			local VoiceChatService1 = game:GetService("VoiceChatService")
			
			if VoiceChatService1 then
				VoiceChatService1:joinVoice()
				NewResult:debug("Starting Voice Chat Client Join Operation")
			end
		end
		if not Success then
			NewResult:warning("EnableVoiceChat flag is enabled but GetService panicked {}", Result)
			self:_reportJoinFailed("getServiceFailed", AnalyticsModule.ERROR)
			
			if self.options.passInitErrorInPromiseReject then
				return PromiseModule.reject({ code = "INIT_ERROR_GET_SERVICE_FAILED" })
			else
				return PromiseModule.reject()
			end
		elseif self.service then
			self:emit("OnVoiceChatServiceInitialized")
			self:watchSignalR()
			
			return PromiseModule.resolve()
		else
			NewResult:debug("VoiceChatService is not set after init")
			self:_reportJoinFailed("contextNotEnabled")
			
			if self.options.passInitErrorInPromiseReject then
				return PromiseModule.reject({ code = "INIT_ERROR_CONTEXT_NOT_ENABLED" })
			else
				return PromiseModule.reject()
			end
		end
	end)
end

function Data1:UpdateLocalMetering()
	-- upvalues: GetFFlagCoreMicManagerRefactorModule (copy), Players (copy)
	if GetFFlagCoreMicManagerRefactorModule() then
		return self.micManager:UpdateLocalMetering()
	end
	self.isTalking = self:IsSignalActive(Players.LocalPlayer.UserId)
	
	if self.localMuted == false then
		self.talkingChanged:Fire(self.isTalking)
	end
end

function Data1:asyncInit()
	-- upvalues: NewResult (copy), PromiseModule (copy), ConstantsModule (copy), GetFFlagCoreMicManagerRefactorModule (copy), FFlagEnablePartyVoiceChangersInLua (copy), StringKeyFixForParticipantsTable (copy)
	if self.service then
		NewResult:trace("Manager already initialized")
		
		return PromiseModule.resolve()
	end
	if not self.initPromise then
		self.initPromise = self:_asyncInit()
		
		if self.AdService then
			local function setupRewardedAdMuting(p6)
				-- upvalues: ConstantsModule (upval), GetFFlagCoreMicManagerRefactorModule (upval)
				local LocalMuted = false
				p6.AdService.RewardedVideoAdStarted:Connect(function()
					-- upvalues: p6 (copy), LocalMuted (ref), ConstantsModule (upval), GetFFlagCoreMicManagerRefactorModule (upval)
					if p6.localMuted == nil then return end
					LocalMuted = p6.localMuted
					
					if not p6.localMuted then
						p6:ToggleMic(ConstantsModule.REWARDED_VIDEO_AD_STARTED)
					end
					p6.isPlayerWatchingAd = true
					
					if GetFFlagCoreMicManagerRefactorModule() then
						p6.micManager:SetAdMuteBlocked(true)
					end
				end)
				p6.AdService.RewardedVideoAdEnded:Connect(function()
					-- upvalues: p6 (copy), GetFFlagCoreMicManagerRefactorModule (upval), LocalMuted (ref), ConstantsModule (upval)
					if p6.localMuted == nil then return end
					p6.isPlayerWatchingAd = false
					
					if GetFFlagCoreMicManagerRefactorModule() then
						p6.micManager:SetAdMuteBlocked(false)
					end
					if LocalMuted ~= p6.localMuted then
						p6:ToggleMic(ConstantsModule.REWARDED_VIDEO_AD_ENDED)
					end
				end)
			end
			
			setupRewardedAdMuting(self)
		end
		if FFlagEnablePartyVoiceChangersInLua and not self.voiceChangerWasToggledEvent then
			task.spawn(function()
				-- upvalues: self (copy), StringKeyFixForParticipantsTable (upval)
				local VoiceChangerWasToggledEvent = self:GetVoiceChangerWasToggledEvent()
				
				if VoiceChangerWasToggledEvent then
					VoiceChangerWasToggledEvent.OnClientEvent:Connect(function(p6, IsVoiceChangerActive)
						-- upvalues: StringKeyFixForParticipantsTable (upval), self (upval)
						local Participant = if StringKeyFixForParticipantsTable then self.participants[tostring(p6)] else self.participants[p6]
						
						if Participant then
							Participant.isVoiceChangerActive = IsVoiceChangerActive
							self.voiceChangerActivePlayers[p6] = IsVoiceChangerActive
							self.participantsUpdate:Fire(self.participants)
						end
					end)
				end
			end)
		end
	end
	return self.initPromise
end

function Data1.IsInitialized(p6): boolean
	return if p6.service then true else false
end

function Data1:ensureInitialized(Text)
	if not self.service then
		error("[corescripts VCS Manager] " .. "Attempting to " .. Text .. " before calling init")
	end
end

function Data1:GetSessionId()
	self:ensureInitialized("get session id")
	
	return self.service:GetSessionId()
end

function Data1:GetChannelId()
	self:ensureInitialized("get channel id")
	
	return self.service:GetChannelId()
end

function Data1:Disconnect()
	-- upvalues: FFlagFaeEnablesVoiceDevice (copy), FFlagMicIndicatorRequiresVoiceDevice (copy), GetFFlagCoreMicManagerRefactorModule (copy), GetFFlagMicConsumerRegistryModule (copy), FFlagEnableVoiceChatMuteForVideoCaptures (copy)
	if FFlagFaeEnablesVoiceDevice and self._userAudioEnabledConnection then
		self._userAudioEnabledConnection:Disconnect()
		self._userAudioEnabledConnection = nil
	end
	if FFlagMicIndicatorRequiresVoiceDevice then
		self:_clearVoiceConsumerDevice()
	end
	if GetFFlagCoreMicManagerRefactorModule() then
		if GetFFlagMicConsumerRegistryModule() then
			self.micManager:UnregisterConsumer("voice_chat")
		end
		self.micManager:Disconnect()
	end
	if self.participantConnection then
		self.participantConnection:Disconnect()
		self.participantConnection = nil
	end
	if self.stateConnection then
		self.stateConnection:Disconnect()
		self.stateConnection = nil
	end
	if self.micConnection then
		self.micConnection:Disconnect()
		self.micConnection = nil
	end
	if self.blockConnection then
		self.blockConnection:Disconnect()
		self.blockConnection = nil
	end
	if self.playerModeratedConnection then
		self.playerModeratedConnection:Disconnect()
		self.playerModeratedConnection = nil
	end
	if self.voiceToxicityModalConnection then
		self.voiceToxicityModalConnection:Disconnect()
		self.voiceToxicityModalConnection = nil
	end
	if self.VoiceToxicityToastConnection then
		self.VoiceToxicityToastConnection:Disconnect()
		self.VoiceToxicityToastConnection = nil
	end
	if self.voiceReverseNudgeConnection then
		self.voiceReverseNudgeConnection:Disconnect()
		self.voiceReverseNudgeConnection = nil
	end
	if self.tempSetMicMutedToggleMicConnection then
		self.tempSetMicMutedToggleMicConnection:Disconnect()
		self.tempSetMicMutedToggleMicConnection = nil
	end
	if FFlagEnableVoiceChatMuteForVideoCaptures and self.videoCaptureInProgressConnection then
		self.videoCaptureInProgressConnection:Disconnect()
		self.videoCaptureInProgressConnection = nil
	end
end

function Data1.RequestHidePublicVoiceUI(p6)
	task.defer(function()
		-- upvalues: p6 (copy)
		p6.setVoiceUIVisibility:Fire(false)
	end)
end

function Data1.RequestShowPublicVoiceUI(p6)
	task.defer(function()
		-- upvalues: p6 (copy)
		p6.setVoiceUIVisibility:Fire(true)
	end)
end

Data1.default = Data1.new(BlockingUtilityModule:GetAfterBlockedStatusChangedEvent(), PermissionsProtocol.default, HttpRbxApiService, nil, nil, nil, nil, nil, ThirdPartyUserService, nil, AdService)

if v2 and VoiceVolumeControlsApplyGameSettingsVoiceVolumeEngineFeature then
	local LocalPlayer = Players.LocalPlayer
	
	if LocalPlayer then
		LocalPlayer.AncestryChanged:Connect(function(_, NewParent)
			-- upvalues: Data1 (copy)
			if NewParent == nil then
				Data1.default:ReportVoiceVolumeImpressionsIfNeeded()
			end
		end)
	end
end
return Data1