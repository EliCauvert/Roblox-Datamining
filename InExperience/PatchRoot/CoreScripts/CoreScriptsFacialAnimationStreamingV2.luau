-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.2ms ]]

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local AppStorageService = game:GetService("AppStorageService")
local Players = game:GetService("Players")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui").RobloxGui
local IXPServiceWrapper = require(CorePackages.Workspace.Packages.IxpServiceWrapper).IXPServiceWrapper
local NewResult = require(CorePackages.Workspace.Packages.CoreScriptsInitializer).CoreLogger:new(script.Name)
local Default = require(CorePackages.Workspace.Packages.CallProtocol).CallProtocol.default
local FaceAnimatorNotifyLODRecommendCameraInputDisableEngineFeature = game:GetEngineFeature("FaceAnimatorNotifyLODRecommendCameraInputDisable")
local FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2CModule = require(RobloxGui.Modules.Flags.FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C)
local GetFFlagAvatarChatServiceEnabledFunction = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagAvatarChatServiceEnabled
local AvatarChatService = if GetFFlagAvatarChatServiceEnabledFunction() then game:GetService("AvatarChatService") else nil
local FaceAnimatorService = game:GetService("FaceAnimatorService")
local FFlagUXForCameraPerformanceEnabledModule = require(RobloxGui.Modules.Flags.FFlagUXForCameraPerformanceEnabled)
local FFlagDisableCameraOnLowspecAndroidCallsModule = require(RobloxGui.Modules.Flags.FFlagDisableCameraOnLowspecAndroidCalls)
local FIntUXForCameraPerformanceSessionDelayModule = require(RobloxGui.Modules.Flags.FIntUXForCameraPerformanceSessionDelay)
local FIntUXForCameraPerformanceDeviceDelayModule = require(RobloxGui.Modules.Flags.FIntUXForCameraPerformanceDeviceDelay)
local GetFFlagUXForCameraPerformanceIXPEnabledModule = require(RobloxGui.Modules.Flags.GetFFlagUXForCameraPerformanceIXPEnabled)
local GetFStringUXForCameraPerformanceIXPLayerNameModule = require(RobloxGui.Modules.Flags.GetFStringUXForCameraPerformanceIXPLayerName)

local function IsCamEnabledForUserAndPlaceModule(): boolean
	return true
end

if FFlagDisableCameraOnLowspecAndroidCallsModule then
	IsCamEnabledForUserAndPlaceModule = require(RobloxGui.Modules.Settings.isCamEnabledForUserAndPlace)
end
local FacialAnimationStreamingHeartbeatStatsModule = require(RobloxGui.Modules.FacialAnimationStreaming.FacialAnimationStreamingHeartbeatStats)

if not FaceAnimatorService or not AvatarChatService then return end
FaceAnimatorService.FlipHeadOrientation = true
local EmoteHelperModule = require(RobloxGui.Modules.Emote.EmoteHelper)
local TrackerMenuModule = require(RobloxGui.Modules.Tracker.TrackerMenu)
local TrackerPromptTypeModule = require(RobloxGui.Modules.Tracker.TrackerPromptType)
local Default1 = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local FacialAnimationStreamingPlayerTrackerModule = require(RobloxGui.Modules.FacialAnimationStreaming.FacialAnimationStreamingPlayerTracker)
local CameraPerformanceToastModule = require(RobloxGui.Modules.FacialAnimationStreaming.CameraPerformanceToast)
local FacialAnimationStreamingDecisionsModule = require(RobloxGui.Modules.FacialAnimationStreaming.FacialAnimationStreamingDecisions)
local Flag = false
local TrackerErrorConnection = nil
local TrackerPromptConnection = nil
local EventConnection = nil
local Connection = nil
local Connection1 = nil
local NewFacialAnimationStreamingPlayerTracker = FacialAnimationStreamingPlayerTrackerModule.new({
	Players = Players,
	FaceAnimatorService = FaceAnimatorService,
	EmoteHelper = EmoteHelperModule,
	VoiceChatServiceManager = Default1,
	log = NewResult
})

local function playerTrace(p1, Player: Player)
	-- upvalues: NewResult (copy)
	local Str = ""
	local Name = ""
	
	if Player then
		if Player.UserId then
			Str = tostring(Player.UserId)
		end
		if Player.Name then
			Name = Player.Name
		end
	end
	NewResult:trace(string.format("%s {id: %s, name: %s}.", p1, Str, Name))
end

local GetPlayerFaceControlsFunction = NewFacialAnimationStreamingPlayerTracker.getPlayerFaceControls
local PlayerUpdateFunction = NewFacialAnimationStreamingPlayerTracker.playerUpdate
local ToggleMuteFunction = NewFacialAnimationStreamingPlayerTracker.toggleMute
local UpdateStreamTrackStatusFunction = NewFacialAnimationStreamingPlayerTracker.updateStreamTrackStatus

local function JoinAllExistingPlayers() --[[ Line: 103 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: NewFacialAnimationStreamingPlayerTracker (copy)
	NewFacialAnimationStreamingPlayerTracker.joinAllExistingPlayers()
end

local function ConnectStateChangeCallback()
	-- upvalues: Default1 (copy), Players (copy), ToggleMuteFunction (copy), NewResult (copy), PlayerUpdateFunction (copy)
	local Service = Default1:getService()
	local UserId = Players.LocalPlayer.UserId
	Default1.participantsUpdate.Event:Connect(function(List)
		-- upvalues: UserId (copy), ToggleMuteFunction (upval)
		for i, Value in pairs(List) do
			local Number: number? = tonumber(i)
			
			if Number ~= UserId then
				ToggleMuteFunction(Number, Value.isMutedLocally)
			end
		end
	end)
	
	if Service then
		Service.ParticipantsStateChanged:Connect(function(ParticipantsLeft, ParticipantsJoined, _)
			-- upvalues: Players (upval), NewResult (upval), PlayerUpdateFunction (upval)
			for _, UserId in ipairs(ParticipantsLeft) do
				local Player = Players:GetPlayerByUserId(UserId)
				
				if Player then
					local Str = ""
					local Name = ""
					
					if Player.UserId then
						Str = tostring(Player.UserId)
					end
					if Player.Name then
						Name = Player.Name
					end
					NewResult:trace(string.format("%s {id: %s, name: %s}.", "Player leaving chat", Str, Name))
					PlayerUpdateFunction(Player)
				end
			end
			for _, UserId1 in ipairs(ParticipantsJoined) do
				local Player = Players:GetPlayerByUserId(UserId1)
				
				if Player then
					local Str1 = ""
					local Name = ""
					
					if Player.UserId then
						Str1 = tostring(Player.UserId)
					end
					if Player.Name then
						Name = Player.Name
					end
					NewResult:trace(string.format("%s {id: %s, name: %s}.", "Player joining chat", Str1, Name))
					PlayerUpdateFunction(Player)
				end
			end
		end)
	else
		NewResult:trace("Could not find VoiceChatService")
	end
end

local NewCameraPerformanceToast = CameraPerformanceToastModule.new({
	AppStorageService = AppStorageService,
	AnalyticsService = RbxAnalyticsService,
	IXPServiceWrapper = IXPServiceWrapper,
	TrackerMenu = TrackerMenuModule,
	TrackerPromptType = TrackerPromptTypeModule,
	getLocalUserId = function()
		-- upvalues: Players (copy)
		return Players.LocalPlayer.UserId
	end,
	getPlaceId = function()
		return game.PlaceId
	end,
	ixpEnabled = GetFFlagUXForCameraPerformanceIXPEnabledModule,
	ixpLayerName = GetFStringUXForCameraPerformanceIXPLayerNameModule,
	sessionDelaySec = FIntUXForCameraPerformanceSessionDelayModule,
	deviceDelaySec = FIntUXForCameraPerformanceDeviceDelayModule,
	sessionStartUnixTime = os.time()
})

local function AttemptToShowCameraPerformanceToast() --[[ Line: 165 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: NewCameraPerformanceToast (copy)
	NewCameraPerformanceToast.attemptToShow()
end

function InitializeVoiceChat()
	-- upvalues: ConnectStateChangeCallback (copy), Default1 (copy), NewResult (copy), EventConnection (ref), FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2CModule (copy), GetPlayerFaceControlsFunction (copy), Players (copy), FaceAnimatorService (copy), FacialAnimationStreamingDecisionsModule (copy)
	local function v52() --[[ Line: 178 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: ConnectStateChangeCallback (upval)
		ConnectStateChangeCallback()
	end
	
	if not Default1 then
		v52()
		
		return
	end
	Default1:asyncInit():catch(function(_)
		-- upvalues: NewResult (upval)
		NewResult:trace("VoiceChat:asyncInit failed (possibly denied mic permission)")
	end):finally(v52)
	EventConnection = Default1.muteChanged.Event:connect(function(p1)
		-- upvalues: FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2CModule (upval), GetPlayerFaceControlsFunction (upval), Players (upval), NewResult (upval), FaceAnimatorService (upval), FacialAnimationStreamingDecisionsModule (upval)
		local HasPlayerFaceControls = GetPlayerFaceControlsFunction(Players.LocalPlayer) ~= nil
		NewResult:trace("Syncing audio processing with VoiceChat mute changed: muted=" .. tostring(p1) .. " hasFaceControls=" .. tostring(HasPlayerFaceControls))
		FaceAnimatorService.AudioAnimationEnabled = FacialAnimationStreamingDecisionsModule.shouldEnableAudioAnimation(not p1, HasPlayerFaceControls, FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2CModule)
	end)
	local NoLocalMuted = false
	
	if Default1.localMuted ~= nil then
		NewResult:trace("Syncing audio processing with VoiceChat mute status: muted=" .. tostring(Default1.localMuted))
		NoLocalMuted = not Default1.localMuted
	end
	local HasPlayerFaceControls = GetPlayerFaceControlsFunction(Players.LocalPlayer) ~= nil
	NewResult:trace("Syncing audio processing with Dynamic Head status: hasFaceControls=" .. tostring(HasPlayerFaceControls))
	FaceAnimatorService.AudioAnimationEnabled = FacialAnimationStreamingDecisionsModule.shouldEnableAudioAnimation(NoLocalMuted, HasPlayerFaceControls, FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2CModule)
end

function CleanupVoiceChat()
	-- upvalues: EventConnection (ref)
	if EventConnection then
		EventConnection:Disconnect()
		EventConnection = nil
	end
end

function InitializeFacialAnimationStreaming(p1)
	-- upvalues: Flag (ref), TrackerErrorConnection (ref), FaceAnimatorService (copy), NewResult (copy), TrackerMenuModule (copy), FacialAnimationStreamingDecisionsModule (copy), TrackerPromptTypeModule (copy), FFlagDisableCameraOnLowspecAndroidCallsModule (copy), IsCamEnabledForUserAndPlaceModule (ref), GetFFlagAvatarChatServiceEnabledFunction (copy), AvatarChatService (copy), FaceAnimatorNotifyLODRecommendCameraInputDisableEngineFeature (copy), TrackerPromptConnection (ref), FFlagUXForCameraPerformanceEnabledModule (copy), NewCameraPerformanceToast (copy), Default (copy), NewFacialAnimationStreamingPlayerTracker (copy), FacialAnimationStreamingHeartbeatStatsModule (copy), AttemptToShowCameraPerformanceToast (copy), JoinAllExistingPlayers (copy)
	if Flag then return end
	Flag = true
	TrackerErrorConnection = FaceAnimatorService.TrackerError:Connect(function(p2)
		-- upvalues: NewResult (upval), TrackerMenuModule (upval), FacialAnimationStreamingDecisionsModule (upval), TrackerPromptTypeModule (upval)
		NewResult:trace(string.format("%s {id: %s, name: %s}.", string.format("TrackerError: %s", (tostring(p2))), "", ""))
		TrackerMenuModule:showPrompt(FacialAnimationStreamingDecisionsModule.getTrackerErrorPrompt(p2, TrackerPromptTypeModule))
	end)
	
	if FFlagDisableCameraOnLowspecAndroidCallsModule and not IsCamEnabledForUserAndPlaceModule() then
		NewResult:trace("Camera is disabled for user and place")
		
		return
	end
	if GetFFlagAvatarChatServiceEnabledFunction() then
		FaceAnimatorService:Init(AvatarChatService:IsEnabled(p1, Enum.AvatarChatServiceFeature.UserVideo), AvatarChatService:IsEnabled(p1, Enum.AvatarChatServiceFeature.UserAudio))
	end
	if FaceAnimatorNotifyLODRecommendCameraInputDisableEngineFeature then
		TrackerPromptConnection = FaceAnimatorService.TrackerPrompt:Connect(function(Prompt)
			-- upvalues: NewResult (upval), FFlagUXForCameraPerformanceEnabledModule (upval), NewCameraPerformanceToast (upval), TrackerMenuModule (upval), TrackerPromptTypeModule (upval), AttemptToShowCameraPerformanceToast (upval)
			NewResult:trace(string.format("%s {id: %s, name: %s}.", string.format("TrackerPrompt: %s", (tostring(Prompt))), "", ""))
			
			if Prompt == Enum.TrackerPromptEvent.LODCameraRecommendDisable then
				if FFlagUXForCameraPerformanceEnabledModule then
					AttemptToShowCameraPerformanceToast()
					
					return
				end
				TrackerMenuModule:showPrompt(TrackerPromptTypeModule.LODCameraRecommendDisable)
			end
		end)
	end
	Default:getCallState():andThen(function(Result)
		-- upvalues: Flag (upval), FaceAnimatorService (upval), FacialAnimationStreamingDecisionsModule (upval), NewFacialAnimationStreamingPlayerTracker (upval), FacialAnimationStreamingHeartbeatStatsModule (upval), JoinAllExistingPlayers (upval)
		if Flag then
			FaceAnimatorService.VideoAnimationEnabled = FacialAnimationStreamingDecisionsModule.getInitialVideoEnabled(Result)
			InitializeVoiceChat()
			JoinAllExistingPlayers()
			FacialAnimationStreamingHeartbeatStatsModule.Initialize()
		end
	end)
end

function CleanupFacialAnimationStreaming()
	-- upvalues: Flag (ref), FacialAnimationStreamingHeartbeatStatsModule (copy), NewFacialAnimationStreamingPlayerTracker (copy), TrackerErrorConnection (ref), Connection (ref), Connection1 (ref), FaceAnimatorNotifyLODRecommendCameraInputDisableEngineFeature (copy), TrackerPromptConnection (ref)
	if not Flag then return end
	Flag = false
	CleanupVoiceChat()
	FacialAnimationStreamingHeartbeatStatsModule.Cleanup()
	NewFacialAnimationStreamingPlayerTracker.leaveAllPlayers()
	
	if TrackerErrorConnection then
		TrackerErrorConnection:Disconnect()
		TrackerErrorConnection = nil
	end
	if Connection then
		Connection:Disconnect()
		Connection = nil
	end
	if Connection1 then
		Connection1:Disconnect()
		Connection1 = nil
	end
	if FaceAnimatorNotifyLODRecommendCameraInputDisableEngineFeature and TrackerPromptConnection then
		TrackerPromptConnection:Disconnect()
		TrackerPromptConnection = nil
	end
end

local function updateWithServiceState(ClientFeatures)
	-- upvalues: NewResult (copy), GetFFlagAvatarChatServiceEnabledFunction (copy), FacialAnimationStreamingDecisionsModule (copy), AvatarChatService (copy)
	NewResult:trace(string.format("[updateWithServiceState] state: %s", (tostring(ClientFeatures))))
	
	if not GetFFlagAvatarChatServiceEnabledFunction() then
		CleanupFacialAnimationStreaming()
		
		return
	end
	if FacialAnimationStreamingDecisionsModule.isStreamingEligible(AvatarChatService, ClientFeatures) then
		InitializeFacialAnimationStreaming(ClientFeatures)
	else
		CleanupFacialAnimationStreaming()
	end
end

Connection = FaceAnimatorService:GetPropertyChangedSignal("AudioAnimationEnabled"):Connect(function()
	-- upvalues: UpdateStreamTrackStatusFunction (copy)
	UpdateStreamTrackStatusFunction()
end)
Connection1 = FaceAnimatorService:GetPropertyChangedSignal("VideoAnimationEnabled"):Connect(function()
	-- upvalues: UpdateStreamTrackStatusFunction (copy)
	UpdateStreamTrackStatusFunction()
end)

if GetFFlagAvatarChatServiceEnabledFunction() then
	if AvatarChatService.ClientFeaturesInitialized then
		updateWithServiceState(AvatarChatService.ClientFeatures)
	else
		local Connection2 = nil
		Connection2 = AvatarChatService:GetPropertyChangedSignal("ClientFeatures"):Connect(function()
			-- upvalues: updateWithServiceState (copy), AvatarChatService (copy), Connection2 (ref)
			updateWithServiceState(AvatarChatService.ClientFeatures)
			Connection2:Disconnect()
		end)
	end
end