-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 32.5ms ]]

local _ = game:GetService("VRService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local AppStorageService = game:GetService("AppStorageService")
local Players = game:GetService("Players")
local CorePackages = game:GetService("CorePackages")
local _ = game:GetService("RobloxReplicatedStorage")
local RobloxGui = game:GetService("CoreGui").RobloxGui
local RobloxTranslatorModule = require(CorePackages.Workspace.Packages.RobloxTranslator)
local IXPServiceWrapper = require(CorePackages.Workspace.Packages.IxpServiceWrapper).IXPServiceWrapper
local NewResult = require(CorePackages.Workspace.Packages.CoreScriptsInitializer).CoreLogger:new(script.Name)
local Default = require(CorePackages.Workspace.Packages.CallProtocol).CallProtocol.default
local Enums = require(CorePackages.Workspace.Packages.CallProtocol).Enums
local LoadStreamAnimationReplaceErrorsWithTelemetryFeatureEngineFeature = game:GetEngineFeature("LoadStreamAnimationReplaceErrorsWithTelemetryFeature")
local FaceAnimatorNotifyLODRecommendCameraInputDisableEngineFeature = game:GetEngineFeature("FaceAnimatorNotifyLODRecommendCameraInputDisable")
local FFlagFacialAnimationStreamingClearTrackImprovementsV2Module = require(RobloxGui.Modules.Flags.FFlagFacialAnimationStreamingClearTrackImprovementsV2)
local FFlagFacialAnimationStreamingValidateAnimatorBeforeRemovingModule = require(RobloxGui.Modules.Flags.FFlagFacialAnimationStreamingValidateAnimatorBeforeRemoving)
local FFlagFacialAnimationStreamingSearchForReplacementWhenRemovingAnimatorModule = require(RobloxGui.Modules.Flags.FFlagFacialAnimationStreamingSearchForReplacementWhenRemovingAnimator)
local FFlagStopStreamTrackOnDeathModule = require(RobloxGui.Modules.Flags.FFlagStopStreamTrackOnDeath)
local FFlagFacialAnimationStreamingClearAllConnectionsFix2Module = require(RobloxGui.Modules.Flags.FFlagFacialAnimationStreamingClearAllConnectionsFix2)
local FFlagFacialAnimationStreamingClearCharacterConnectionsModule = require(RobloxGui.Modules.Flags.FFlagFacialAnimationStreamingClearCharacterConnections)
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
local Player = {
	CharacterAdded = "CharacterAdded",
	CharacterRemoving = "CharacterRemoving",
	CharacterDescendantAdded = "CharacterDescendantAdded",
	CharacterDescendantRemoving = "CharacterDescendantRemoving",
	AnimatorDataModelReady = "AnimatorDataModelReady",
	PlayerEmoted = "PlayerEmoted",
	PlayerChatted = "PlayerChatted",
	EmoteFinished = "EmoteFinished",
	PlayerDied = "PlayerDied"
}
local List = {
	Player.CharacterDescendantAdded, Player.CharacterDescendantRemoving,
	Player.AnimatorDataModelReady, Player.PlayerEmoted, Player.EmoteFinished,
	Player.PlayerDied
}
local FFlagFacialAnimationStreamingClearAllConnectionsFix2Module1 = FFlagFacialAnimationStreamingClearAllConnectionsFix2Module or FFlagFacialAnimationStreamingClearCharacterConnectionsModule
local _ = RobloxTranslatorModule:FormatByKey("Feature.FaceChat.Message.PlaceUnavailable")
local Flag = false
local Timestamp = os.time()
local T = {}
local T1 = {}
local T2 = {}
local T3 = {}
local T4 = {}
local T5 = {}
local T6 = {}
local TrackerErrorConnection = nil
local TrackerPromptConnection = nil
local EventConnection = nil
local Connection = nil
local Connection1 = nil

local function playerTrace(Formatted, Player: Player) --[[ Line: 129 | Recovered 29 calls inlined by the compiler ]]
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
	NewResult:trace(string.format("%s {id: %s, name: %s}.", Formatted, Str, Name))
end

local function clearConnection(Player: Player, AnimatorDataModelReady) --[[ Line: 143 | Recovered 13 calls inlined by the compiler ]]
	-- upvalues: T3 (copy)
	if T3[Player.UserId] and T3[Player.UserId][AnimatorDataModelReady] then
		T3[Player.UserId][AnimatorDataModelReady]:Disconnect()
		T3[Player.UserId][AnimatorDataModelReady] = nil
	end
end

local function clearAllConnections(Player1: Player)
	-- upvalues: FFlagFacialAnimationStreamingClearAllConnectionsFix2Module1 (copy), Player (copy), T3 (copy)
	if FFlagFacialAnimationStreamingClearAllConnectionsFix2Module1 then
		for _, Value in pairs(Player) do
			if T3[Player1.UserId] and T3[Player1.UserId][Value] then
				T3[Player1.UserId][Value]:Disconnect()
				T3[Player1.UserId][Value] = nil
			end
		end
	else
		for _, Value in ipairs(Player) do
			if T3[Player1.UserId] and T3[Player1.UserId][Value] then
				T3[Player1.UserId][Value]:Disconnect()
				T3[Player1.UserId][Value] = nil
			end
		end
	end
	T3[Player1.UserId] = {}
end

local function clearCharacterAnimations(Player: Player)
	-- upvalues: NewResult (copy), T2 (copy), FFlagFacialAnimationStreamingClearTrackImprovementsV2Module (copy), playerTrace (copy)
	playerTrace("clearCharacterAnimations", Player)
	if T2[Player.UserId] then
		if FFlagFacialAnimationStreamingClearTrackImprovementsV2Module then
			if T2[Player.UserId].animationTrack then
				T2[Player.UserId].animationTrack:Stop(0)
				T2[Player.UserId].animationTrack = nil
			end
			if T2[Player.UserId].animation then
				T2[Player.UserId].animation = nil
			end
		else
			if T2[Player.UserId].animation then
				T2[Player.UserId].animation:Destroy()
				T2[Player.UserId].animation = nil
			end
			if T2[Player.UserId].animationTrack then
				T2[Player.UserId].animationTrack:Stop(0)
				T2[Player.UserId].animationTrack:Destroy()
				T2[Player.UserId].animationTrack = nil
			end
		end
		T2[Player.UserId] = nil
	end
end

local function getPlayerFaceControls(Player: Player)
	if Player and Player.Character then
		return Player.Character:FindFirstChildWhichIsA("FaceControls", true)
	else
		return nil
	end
end

local function getPlayerHumanoid(Player: Player)
	if Player.Character then
		return Player.Character:FindFirstChildOfClass("Humanoid")
	else
		return nil
	end
end

local function getPlayerAnimator(Player: Player)
	local Humanoid = if Player.Character then Player.Character:FindFirstChildOfClass("Humanoid") else nil
	
	if Humanoid then
		return Humanoid:FindFirstChildOfClass("Animator")
	else
		return nil
	end
end

local function pauseStreamingAnimationForPlayer(Player: Player) --[[ Line: 216 | Recovered 5 calls inlined by the compiler ]]
	-- upvalues: T2 (copy), NewResult (copy), playerTrace (copy)
	if T2[Player.UserId] and T2[Player.UserId].animationTrack then
		playerTrace("Pausing facial streaming animations...", Player)
		T2[Player.UserId].animationTrack:AdjustWeight(0.1, 0.5)
	end
end

local function resumeStreamingAnimationForPlayer(Player: Player)
	-- upvalues: T2 (copy), NewResult (copy), playerTrace (copy)
	if T2[Player.UserId] and T2[Player.UserId].animationTrack then
		playerTrace("Resuming facial streaming animations...", Player)
		T2[Player.UserId].animationTrack:AdjustWeight(1, 0.5)
	end
end

local function updateStreamTrackStatus()
	-- upvalues: Players (copy), FaceAnimatorService (copy), T2 (copy), NewResult (copy), playerTrace (copy), pauseStreamingAnimationForPlayer (copy)
	local LocalPlayer = Players.LocalPlayer
	
	if not LocalPlayer then return end
	if FaceAnimatorService.AudioAnimationEnabled or FaceAnimatorService.VideoAnimationEnabled then
		if T2[LocalPlayer.UserId] and T2[LocalPlayer.UserId].animationTrack then
			playerTrace("Resuming facial streaming animations...", LocalPlayer)
			T2[LocalPlayer.UserId].animationTrack:AdjustWeight(1, 0.5)
		end
	else
		pauseStreamingAnimationForPlayer(LocalPlayer)
	end
end

local function handleEmote(Player1: Player, AnyActiveDefaultChatTriggeredEmoteTrack, Enabled)
	-- upvalues: NewResult (copy), Player (copy), T3 (copy), T2 (copy), EmoteHelperModule (copy), FaceAnimatorService (copy), playerTrace (copy), clearConnection (copy), pauseStreamingAnimationForPlayer (copy)
	local Formatted = string.format("handleEmote {isChatTriggered:%s}", (tostring(Enabled)))
	playerTrace(Formatted, Player1)
	if AnyActiveDefaultChatTriggeredEmoteTrack then
		local EmoteFinished = Player.EmoteFinished
		clearConnection(Player1, EmoteFinished)
		pauseStreamingAnimationForPlayer(Player1)
		T3[Player1.UserId][Player.EmoteFinished] = EmoteHelperModule.createEmoteFinishEvent(Player1, AnyActiveDefaultChatTriggeredEmoteTrack, Enabled):Connect(function()
			-- upvalues: Player1 (copy), Player (upval), T3 (upval), FaceAnimatorService (upval), T2 (upval), NewResult (upval), playerTrace (upval), clearConnection (upval), pauseStreamingAnimationForPlayer (upval)
			local EmoteFinished = Player.EmoteFinished
			clearConnection(Player1, EmoteFinished)
			if FaceAnimatorService.AudioAnimationEnabled or FaceAnimatorService.VideoAnimationEnabled then
				if T2[Player1.UserId] and T2[Player1.UserId].animationTrack then
					playerTrace("Resuming facial streaming animations...", Player1)
					T2[Player1.UserId].animationTrack:AdjustWeight(1, 0.5)
				end
			else
				pauseStreamingAnimationForPlayer(Player1)
			end
		end)
	end
end

local function onPlayerChatted(Player: Player, Text: string)
	-- upvalues: EmoteHelperModule (copy), handleEmote (copy)
	if if Player.Character then Player.Character:FindFirstChildOfClass("Humanoid") else nil then
		local Segment: string? = nil
		
		if string.sub(Text, 1, 3) == "/e " then
			Segment = string.sub(Text, 4)
		elseif string.sub(Text, 1, 7) == "/emote " then
			Segment = string.sub(Text, 8)
		end
		if Segment and EmoteHelperModule.LegacyDefaultEmotes[Segment] then
			wait(EmoteHelperModule.EMOTE_LOOP_TRANSITION_WAIT_TIME)
			local AnyActiveDefaultChatTriggeredEmoteTrack = EmoteHelperModule.getAnyActiveDefaultChatTriggeredEmoteTrack(Player)
			
			if AnyActiveDefaultChatTriggeredEmoteTrack then
				handleEmote(Player, AnyActiveDefaultChatTriggeredEmoteTrack, true)
			end
		end
	end
end

local function onAnimatorAdded(Player1: Player, Object)
	-- upvalues: T2 (copy), NewResult (copy), Player (copy), T3 (copy), LoadStreamAnimationReplaceErrorsWithTelemetryFeatureEngineFeature (copy), FaceAnimatorService (copy), Players (copy), FFlagFacialAnimationStreamingValidateAnimatorBeforeRemovingModule (copy), T4 (copy), playerTrace (copy), clearConnection (copy)
	if not Object then return end
	if not Object.Parent or not Object.Parent:IsA("Humanoid") then return end
	if T2[Player1.UserId] then
		playerTrace("onAnimatorAdded already done; skipping", Player1)
	else
		local AnimatorDataModelReady = Player.AnimatorDataModelReady
		clearConnection(Player1, AnimatorDataModelReady)
		local function v89()
			-- upvalues: Object (copy), Player1 (copy), LoadStreamAnimationReplaceErrorsWithTelemetryFeatureEngineFeature (upval), T2 (upval), FaceAnimatorService (upval), Players (upval), NewResult (upval), FFlagFacialAnimationStreamingValidateAnimatorBeforeRemovingModule (upval), T4 (upval), playerTrace (upval)
			local Config = { animation = Instance.new("TrackerStreamAnimation") }
			
			if game:GetEngineFeature("UseNewLoadStreamAnimationAPI") then
				Config.animationTrack = Object:LoadStreamAnimationV2(Config.animation, Player1)
			else
				Config.animationTrack = Object:LoadStreamAnimation(Config.animation)
			end
			if LoadStreamAnimationReplaceErrorsWithTelemetryFeatureEngineFeature and not Config.animationTrack then return end
			Config.animationTrack.Priority = Enum.AnimationPriority.Idle
			Config.animationTrack:Play(0.1, 1)
			T2[Player1.UserId] = Config
			local AudioAnimationEnabled = FaceAnimatorService.AudioAnimationEnabled or FaceAnimatorService.VideoAnimationEnabled
			
			if Player1 == Players.LocalPlayer and not AudioAnimationEnabled and T2[Player1.UserId] and T2[Player1.UserId].animationTrack then
				playerTrace("Pausing facial streaming animations...", Player1)
				T2[Player1.UserId].animationTrack:AdjustWeight(0.1, 0.5)
			end
			if FFlagFacialAnimationStreamingValidateAnimatorBeforeRemovingModule then
				T4[Player1.UserId] = Object
			end
		end
		
		if Object:IsDescendantOf(game) then
			v89()
		else
			T3[Player1.UserId][Player.AnimatorDataModelReady] = Object.AncestryChanged:Connect(function(_, _)
				-- upvalues: Object (copy), Player1 (copy), Player (upval), T3 (upval), v89 (copy), clearConnection (upval)
				if Object:IsDescendantOf(game) then
					local AnimatorDataModelReady = Player.AnimatorDataModelReady
					clearConnection(Player1, AnimatorDataModelReady)
					v89()
				end
			end)
		end
	end
end

local function onHumanoidAdded(Player1: Player, Humanoid)
	-- upvalues: Player (copy), T3 (copy), handleEmote (copy), FFlagStopStreamTrackOnDeathModule (copy), clearCharacterAnimations (copy), clearConnection (copy)
	if not Humanoid then return end
	local PlayerEmoted = Player.PlayerEmoted
	clearConnection(Player1, PlayerEmoted)
	T3[Player1.UserId][Player.PlayerEmoted] = Humanoid.EmoteTriggered:Connect(function(Success, AnimationTrack)
		-- upvalues: handleEmote (upval), Player1 (copy)
		if Success then
			handleEmote(Player1, AnimationTrack, false)
		end
	end)
	
	if FFlagStopStreamTrackOnDeathModule then
		local PlayerDied = Player.PlayerDied
		clearConnection(Player1, PlayerDied)
		T3[Player1.UserId][Player.PlayerDied] = Humanoid.Died:Connect(function()
			-- upvalues: clearCharacterAnimations (upval), Player1 (copy)
			clearCharacterAnimations(Player1)
		end)
	end
end

local function onFaceControlsAdded(Player: Player, p1)
	-- upvalues: FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2CModule (copy), Players (copy), T5 (copy), Default1 (copy), NewResult (copy), FaceAnimatorService (copy), playerTrace (copy)
	assert(FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2CModule)
	
	if Player ~= Players.LocalPlayer then return end
	if T5[Player.UserId] ~= nil and p1 == T5[Player.UserId] then return end
	T5[Player.UserId] = p1
	
	if T5[Player.UserId] then
		if Default1 and Default1.localMuted == false then
			playerTrace("FaceControls found -> enabling A2C (Mic is ON)...", Player)
			FaceAnimatorService.AudioAnimationEnabled = true
		else
			playerTrace("FaceControls found -> won't enable A2C (Mic is MUTED)...", Player)
		end
	elseif FaceAnimatorService.AudioAnimationEnabled then
		playerTrace("FaceControls NOT found -> disabling A2C...", Player)
		FaceAnimatorService.AudioAnimationEnabled = false
	else
		playerTrace("FaceControls NOT found -> won't disable A2C (already is disabled)...", Player)
	end
end

local function onCharacterDescendantAdded(Player: Player, Object)
	-- upvalues: onAnimatorAdded (copy), onHumanoidAdded (copy), FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2CModule (copy), onFaceControlsAdded (copy), getPlayerFaceControls (copy)
	if Object:IsDescendantOf(game) then
		if Object:IsA("Animator") then
			onAnimatorAdded(Player, Object)
			
			return
		end
		if Object:IsA("Humanoid") then
			onHumanoidAdded(Player, Object)
			
			return
		end
		if FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2CModule and Object:IsA("MeshPart") and Object.Name == "Head" then
			onFaceControlsAdded(Player, getPlayerFaceControls(Player))
			
			return
		end
		if FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2CModule and Object:IsA("FaceControls") then
			onFaceControlsAdded(Player, Object)
		end
	end
end

local function onCharacterDescendantRemoving(Player1: Player, Object)
	-- upvalues: FFlagFacialAnimationStreamingValidateAnimatorBeforeRemovingModule (copy), T4 (copy), Player (copy), T3 (copy), clearCharacterAnimations (copy), FFlagFacialAnimationStreamingSearchForReplacementWhenRemovingAnimatorModule (copy), onAnimatorAdded (copy), FFlagStopStreamTrackOnDeathModule (copy), FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2CModule (copy), onFaceControlsAdded (copy), getPlayerFaceControls (copy), clearConnection (copy)
	if Object:IsA("Animator") then
		if FFlagFacialAnimationStreamingValidateAnimatorBeforeRemovingModule then
			if Object == T4[Player1.UserId] then
				local AnimatorDataModelReady = Player.AnimatorDataModelReady
				clearConnection(Player1, AnimatorDataModelReady)
				clearCharacterAnimations(Player1)
				T4[Player1.UserId] = nil
				
				if FFlagFacialAnimationStreamingSearchForReplacementWhenRemovingAnimatorModule then
					local Humanoid = if Player1.Character then Player1.Character:FindFirstChildOfClass("Humanoid") else nil
					local Animator = if Humanoid then Humanoid:FindFirstChildOfClass("Animator") else nil
					
					if Animator then
						onAnimatorAdded(Player1, Animator)
					end
				end
			end
		else
			local AnimatorDataModelReady = Player.AnimatorDataModelReady
			clearConnection(Player1, AnimatorDataModelReady)
			clearCharacterAnimations(Player1)
		end
	elseif Object:IsA("Humanoid") then
		local PlayerEmoted = Player.PlayerEmoted
		clearConnection(Player1, PlayerEmoted)
		if FFlagStopStreamTrackOnDeathModule then
			local PlayerDied = Player.PlayerDied
			
			if T3[Player1.UserId] and T3[Player1.UserId][PlayerDied] then
				T3[Player1.UserId][PlayerDied]:Disconnect()
				T3[Player1.UserId][PlayerDied] = nil
			end
		end
	elseif FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2CModule and (Object:IsA("MeshPart") and Object.Name == "Head" or Object:IsA("FaceControls")) then
		onFaceControlsAdded(Player1, getPlayerFaceControls(Player1))
	end
end

local function onCharacterAdded(Player1: Player, Character)
	-- upvalues: NewResult (copy), FFlagFacialAnimationStreamingClearCharacterConnectionsModule (copy), T6 (copy), Player (copy), T3 (copy), onCharacterDescendantAdded (copy), onCharacterDescendantRemoving (copy), FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2CModule (copy), onFaceControlsAdded (copy), getPlayerFaceControls (copy), onHumanoidAdded (copy), getPlayerHumanoid (copy), onAnimatorAdded (copy), getPlayerAnimator (copy), playerTrace (copy), clearConnection (copy)
	playerTrace("Player character added", Player1)
	if FFlagFacialAnimationStreamingClearCharacterConnectionsModule then
		T6[Player1.UserId] = Character
	end
	local CharacterDescendantAdded = Player.CharacterDescendantAdded
	clearConnection(Player1, CharacterDescendantAdded)
	local CharacterDescendantRemoving = Player.CharacterDescendantRemoving
	clearConnection(Player1, CharacterDescendantRemoving)
	T3[Player1.UserId][Player.CharacterDescendantAdded] = Character.DescendantAdded:Connect(function(Descendant)
		-- upvalues: onCharacterDescendantAdded (upval), Player1 (copy)
		onCharacterDescendantAdded(Player1, Descendant)
	end)
	T3[Player1.UserId][Player.CharacterDescendantRemoving] = Character.DescendantRemoving:Connect(function(Descendant)
		-- upvalues: onCharacterDescendantRemoving (upval), Player1 (copy)
		onCharacterDescendantRemoving(Player1, Descendant)
	end)
	
	if FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2CModule then
		onFaceControlsAdded(Player1, getPlayerFaceControls(Player1))
	end
	onHumanoidAdded(Player1, getPlayerHumanoid(Player1))
	onAnimatorAdded(Player1, getPlayerAnimator(Player1))
end

local function onCharacterRemoving(Player1: Player, p1)
	-- upvalues: NewResult (copy), FFlagFacialAnimationStreamingClearCharacterConnectionsModule (copy), T6 (copy), List (copy), T3 (copy), FFlagFacialAnimationStreamingClearAllConnectionsFix2Module (copy), Player (copy), clearAllConnections (copy), clearCharacterAnimations (copy), playerTrace (copy), clearConnection (copy)
	playerTrace("Player character removing", Player1)
	if FFlagFacialAnimationStreamingClearCharacterConnectionsModule then
		local Entry = T6[Player1.UserId]
		
		if Entry == nil or p1 == Entry then
			T6[Player1.UserId] = nil
			
			for _, Value in List do
				if T3[Player1.UserId] and T3[Player1.UserId][Value] then
					T3[Player1.UserId][Value]:Disconnect()
					T3[Player1.UserId][Value] = nil
				end
			end
		else
			playerTrace("Ignoring removal of a character that is no longer bound", Player1)
			return
		end
	elseif FFlagFacialAnimationStreamingClearAllConnectionsFix2Module then
		local CharacterDescendantAdded = Player.CharacterDescendantAdded
		clearConnection(Player1, CharacterDescendantAdded)
		local CharacterDescendantRemoving = Player.CharacterDescendantRemoving
		clearConnection(Player1, CharacterDescendantRemoving)
	else
		clearAllConnections(Player1)
	end
	clearCharacterAnimations(Player1)
end

local function playerUpdate(Player1: Player)
	-- upvalues: NewResult (copy), T1 (copy), FFlagFacialAnimationStreamingClearAllConnectionsFix2Module1 (copy), T2 (copy), clearAllConnections (copy), onCharacterAdded (copy), T3 (copy), Player (copy), onCharacterRemoving (copy), onPlayerChatted (copy), clearCharacterAnimations (copy), FFlagFacialAnimationStreamingClearCharacterConnectionsModule (copy), T4 (copy), T5 (copy), T6 (copy), playerTrace (copy)
	playerTrace("Player update", Player1)
	local Entry = T1[Player1.UserId]
	
	if FFlagFacialAnimationStreamingClearAllConnectionsFix2Module1 and Entry and T2[Player1.UserId] then
		playerTrace("Player already setup", Player1)
	else
		clearAllConnections(Player1)
		
		if Entry then
			if FFlagFacialAnimationStreamingClearAllConnectionsFix2Module1 or not T2[Player1.UserId] then
				playerTrace("Player update - joined", Player1)
				if Player1.Character then
					onCharacterAdded(Player1, Player1.Character)
				end
				T3[Player1.UserId][Player.CharacterAdded] = Player1.CharacterAdded:Connect(function(Character)
					-- upvalues: onCharacterAdded (upval), Player1 (copy)
					onCharacterAdded(Player1, Character)
				end)
				T3[Player1.UserId][Player.CharacterRemoving] = Player1.CharacterRemoving:Connect(function(Character)
					-- upvalues: onCharacterRemoving (upval), Player1 (copy)
					onCharacterRemoving(Player1, Character)
				end)
				T3[Player1.UserId][Player.PlayerChatted] = Player1.Chatted:Connect(function(Message)
					-- upvalues: onPlayerChatted (upval), Player1 (copy)
					onPlayerChatted(Player1, Message)
				end)
			else
				playerTrace("Player already setup", Player1)
			end
		else
			playerTrace("Player update - left", Player1)
			clearCharacterAnimations(Player1)
			
			if FFlagFacialAnimationStreamingClearCharacterConnectionsModule then
				T3[Player1.UserId] = nil
				T4[Player1.UserId] = nil
				T5[Player1.UserId] = nil
				T6[Player1.UserId] = nil
			end
		end
	end
end

local function toggleMute(Number, IsMutedLocally) --[[ Line: 593 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: T2 (copy)
	if T2[Number] and T2[Number].animationTrack then
		T2[Number].animationTrack:TogglePause(IsMutedLocally)
	end
end

local function JoinAllExistingPlayers()
	-- upvalues: Players (copy), T1 (copy), playerUpdate (copy), NewResult (copy), playerTrace (copy)
	for _, Player in ipairs(Players:GetPlayers()) do
		T1[Player.UserId] = true
		playerUpdate(Player)
	end
	Players.PlayerRemoving:Connect(function(Player: Player)
		-- upvalues: NewResult (upval), T1 (upval), playerUpdate (upval), playerTrace (upval)
		playerTrace("Player leaving game", Player)
		T1[Player.UserId] = nil
		playerUpdate(Player)
	end)
	Players.PlayerAdded:Connect(function(Player: Player)
		-- upvalues: NewResult (upval), T1 (upval), playerUpdate (upval), playerTrace (upval)
		playerTrace("Player joining game", Player)
		T1[Player.UserId] = true
		playerUpdate(Player)
	end)
end

local function ConnectStateChangeCallback()
	-- upvalues: Default1 (copy), Players (copy), T2 (copy), NewResult (copy), T (copy), playerUpdate (copy), toggleMute (copy)
	local Service = Default1:getService()
	local UserId = Players.LocalPlayer.UserId
	Default1.participantsUpdate.Event:Connect(function(List)
		-- upvalues: UserId (copy), T2 (upval), toggleMute (upval)
		for i, Value in pairs(List) do
			local Number: number? = tonumber(i)
			
			if Number ~= UserId then
				local IsMutedLocally = Value.isMutedLocally
				toggleMute(Number, IsMutedLocally)
			end
		end
	end)
	
	if Service then
		Service.ParticipantsStateChanged:Connect(function(ParticipantsLeft, ParticipantsJoined, _)
			-- upvalues: Players (upval), NewResult (upval), T (upval), playerUpdate (upval)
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
					T[Player.UserId] = nil
					playerUpdate(Player)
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
					T[Player.UserId] = true
					playerUpdate(Player)
				end
			end
		end)
	else
		NewResult:trace("Could not find VoiceChatService")
	end
end

local function AttemptToShowCameraPerformanceToast(p2)
	-- upvalues: GetFFlagUXForCameraPerformanceIXPEnabledModule (copy), IXPServiceWrapper (copy), GetFStringUXForCameraPerformanceIXPLayerNameModule (copy), Timestamp (copy), FIntUXForCameraPerformanceSessionDelayModule (copy), AttemptToShowCameraPerformanceToast (copy), AppStorageService (copy), FIntUXForCameraPerformanceDeviceDelayModule (copy), TrackerMenuModule (copy), TrackerPromptTypeModule (copy), RbxAnalyticsService (copy), Players (copy)
	if GetFFlagUXForCameraPerformanceIXPEnabledModule() then
		local Success, Result = pcall(function()
			-- upvalues: IXPServiceWrapper (upval), GetFStringUXForCameraPerformanceIXPLayerNameModule (upval)
			return IXPServiceWrapper:GetLayerData(GetFStringUXForCameraPerformanceIXPLayerNameModule())
		end)
		
		if not Success then return end
		if not Result then return end
		if not Result.UXForCameraPerformanceEnabled then return end
	end
	local Elapsed = os.time() - Timestamp
	
	if not p2 and Elapsed < FIntUXForCameraPerformanceSessionDelayModule then
		task.delay(FIntUXForCameraPerformanceSessionDelayModule - Elapsed, function()
			-- upvalues: AttemptToShowCameraPerformanceToast (upval)
			AttemptToShowCameraPerformanceToast(true)
		end)
		
		return
	end
	local Number: number? = 0
	local Success1, Result1 = pcall(function()
		-- upvalues: AppStorageService (upval)
		return AppStorageService:GetItem("CameraPerformanceUXUnixTimestamp")
	end)
	
	if not Success1 then return end
	Number = tonumber(Result1)
	if not (os.time() - Number < FIntUXForCameraPerformanceDeviceDelayModule) then
		pcall(function()
			-- upvalues: AppStorageService (upval), Number (ref), TrackerMenuModule (upval), TrackerPromptTypeModule (upval), RbxAnalyticsService (upval), Players (upval)
			AppStorageService:SetItem("CameraPerformanceUXUnixTimestamp", (tostring(Number)))
			AppStorageService:Flush()
			TrackerMenuModule:showPrompt(TrackerPromptTypeModule.LODCameraRecommendDisable)
			RbxAnalyticsService:SendEventDeferred("client", "avatarChat", "UXForCameraPerformanceShown", {
				userId = Players.LocalPlayer.UserId,
				pid = tostring(game.PlaceId)
			})
		end)
	end
end

function InitializeVoiceChat()
	-- upvalues: ConnectStateChangeCallback (copy), Default1 (copy), NewResult (copy), EventConnection (ref), FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2CModule (copy), Players (copy), FaceAnimatorService (copy)
	local function v123() --[[ Line: 725 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: ConnectStateChangeCallback (upval)
		ConnectStateChangeCallback()
	end
	
	if not Default1 then
		v123()
		
		return
	end
	Default1:asyncInit():catch(function(_)
		-- upvalues: NewResult (upval)
		NewResult:trace("VoiceChat:asyncInit failed (possibly denied mic permission)")
	end):finally(v123)
	EventConnection = Default1.muteChanged.Event:connect(function(p2)
		-- upvalues: FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2CModule (upval), Players (upval), NewResult (upval), FaceAnimatorService (upval)
		if FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2CModule then
			local LocalPlayer = Players.LocalPlayer
			local FaceControls = if LocalPlayer and LocalPlayer.Character then LocalPlayer.Character:FindFirstChildWhichIsA("FaceControls", true) else nil
			NewResult:trace("Syncing audio processing with VoiceChat mute changed: muted=" .. tostring(p2) .. " hasFaceControls=" .. tostring(FaceControls ~= nil))
			FaceAnimatorService.AudioAnimationEnabled = not p2 and FaceControls ~= nil
		else
			NewResult:trace("Syncing audio processing with VoiceChat mute changed: muted=" .. tostring(p2))
			FaceAnimatorService.AudioAnimationEnabled = not p2
		end
	end)
	local NoLocalMuted = false
	
	if Default1.localMuted ~= nil then
		NewResult:trace("Syncing audio processing with VoiceChat mute status: muted=" .. tostring(Default1.localMuted))
		NoLocalMuted = not Default1.localMuted
	end
	if FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2CModule then
		local LocalPlayer = Players.LocalPlayer
		local FaceControls = if LocalPlayer and LocalPlayer.Character then LocalPlayer.Character:FindFirstChildWhichIsA("FaceControls", true) else nil
		NewResult:trace("Syncing audio processing with Dynamic Head status: hasFaceControls=" .. tostring(FaceControls ~= nil))
		NoLocalMuted = NoLocalMuted and FaceControls ~= nil
	end
	FaceAnimatorService.AudioAnimationEnabled = NoLocalMuted
end

function CleanupVoiceChat()
	-- upvalues: EventConnection (ref)
	if EventConnection then
		EventConnection:Disconnect()
		EventConnection = nil
	end
end

function InitializeFacialAnimationStreaming(p2)
	-- upvalues: Flag (ref), TrackerErrorConnection (ref), FaceAnimatorService (copy), NewResult (copy), TrackerMenuModule (copy), TrackerPromptTypeModule (copy), FFlagDisableCameraOnLowspecAndroidCallsModule (copy), IsCamEnabledForUserAndPlaceModule (ref), GetFFlagAvatarChatServiceEnabledFunction (copy), AvatarChatService (copy), FaceAnimatorNotifyLODRecommendCameraInputDisableEngineFeature (copy), TrackerPromptConnection (ref), FFlagUXForCameraPerformanceEnabledModule (copy), AttemptToShowCameraPerformanceToast (copy), Default (copy), Enums (copy), JoinAllExistingPlayers (copy), FacialAnimationStreamingHeartbeatStatsModule (copy)
	if Flag then return end
	Flag = true
	TrackerErrorConnection = FaceAnimatorService.TrackerError:Connect(function(TrackerError)
		-- upvalues: NewResult (upval), TrackerMenuModule (upval), TrackerPromptTypeModule (upval)
		NewResult:trace(string.format("%s {id: %s, name: %s}.", string.format("TrackerError: %s", (tostring(TrackerError))), "", ""))
		
		if TrackerError == Enum.TrackerError.VideoNoPermission then
			TrackerMenuModule:showPrompt(TrackerPromptTypeModule.VideoNoPermission)
			
			return
		end
		if TrackerError == Enum.TrackerError.VideoUnsupported then
			TrackerMenuModule:showPrompt(TrackerPromptTypeModule.VideoUnsupported)
			
			return
		end
		if TrackerError == Enum.TrackerError.UnsupportedDevice then
			TrackerMenuModule:showPrompt(TrackerPromptTypeModule.UnsupportedDevice)
		else
			TrackerMenuModule:showPrompt(TrackerPromptTypeModule.NotAvailable)
		end
	end)
	
	if FFlagDisableCameraOnLowspecAndroidCallsModule and not IsCamEnabledForUserAndPlaceModule() then
		NewResult:trace("Camera is disabled for user and place")
		
		return
	end
	if GetFFlagAvatarChatServiceEnabledFunction() then
		FaceAnimatorService:Init(AvatarChatService:IsEnabled(p2, Enum.AvatarChatServiceFeature.UserVideo), AvatarChatService:IsEnabled(p2, Enum.AvatarChatServiceFeature.UserAudio))
	end
	if FaceAnimatorNotifyLODRecommendCameraInputDisableEngineFeature then
		TrackerPromptConnection = FaceAnimatorService.TrackerPrompt:Connect(function(Prompt)
			-- upvalues: NewResult (upval), FFlagUXForCameraPerformanceEnabledModule (upval), AttemptToShowCameraPerformanceToast (upval), TrackerMenuModule (upval), TrackerPromptTypeModule (upval)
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
		-- upvalues: Flag (upval), Enums (upval), FaceAnimatorService (upval), JoinAllExistingPlayers (upval), FacialAnimationStreamingHeartbeatStatsModule (upval)
		if not Flag then return end
		if Result.status == Enums.CallStatus.Idle.rawValue() or Result.status == Enums.CallStatus.Ringing.rawValue() then
			FaceAnimatorService.VideoAnimationEnabled = false
		else
			FaceAnimatorService.VideoAnimationEnabled = Result.camEnabled
		end
		InitializeVoiceChat()
		JoinAllExistingPlayers()
		FacialAnimationStreamingHeartbeatStatsModule.Initialize()
	end)
end

function CleanupFacialAnimationStreaming()
	-- upvalues: Flag (ref), FacialAnimationStreamingHeartbeatStatsModule (copy), Players (copy), T1 (copy), playerUpdate (copy), TrackerErrorConnection (ref), Connection (ref), Connection1 (ref), FaceAnimatorNotifyLODRecommendCameraInputDisableEngineFeature (copy), TrackerPromptConnection (ref)
	if not Flag then return end
	Flag = false
	CleanupVoiceChat()
	FacialAnimationStreamingHeartbeatStatsModule.Cleanup()
	
	for _, Player in ipairs(Players:GetPlayers()) do
		T1[Player.UserId] = nil
		playerUpdate(Player)
	end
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
	-- upvalues: NewResult (copy), GetFFlagAvatarChatServiceEnabledFunction (copy), AvatarChatService (copy)
	NewResult:trace(string.format("[updateWithServiceState] state: %s", (tostring(ClientFeatures))))
	
	if not GetFFlagAvatarChatServiceEnabledFunction() then
		CleanupFacialAnimationStreaming()
		
		return
	end
	if (AvatarChatService:IsEnabled(ClientFeatures, Enum.AvatarChatServiceFeature.UserAudioEligible) or AvatarChatService:IsEnabled(ClientFeatures, Enum.AvatarChatServiceFeature.UserVideoEligible)) and AvatarChatService:IsPlaceEnabled() then
		InitializeFacialAnimationStreaming(ClientFeatures)
	else
		CleanupFacialAnimationStreaming()
	end
end

Connection = FaceAnimatorService:GetPropertyChangedSignal("AudioAnimationEnabled"):Connect(function()
	-- upvalues: Players (copy), FaceAnimatorService (copy), T2 (copy), NewResult (copy), playerTrace (copy), pauseStreamingAnimationForPlayer (copy)
	local LocalPlayer = Players.LocalPlayer
	
	if not LocalPlayer then return end
	if FaceAnimatorService.AudioAnimationEnabled or FaceAnimatorService.VideoAnimationEnabled then
		if T2[LocalPlayer.UserId] and T2[LocalPlayer.UserId].animationTrack then
			playerTrace("Resuming facial streaming animations...", LocalPlayer)
			T2[LocalPlayer.UserId].animationTrack:AdjustWeight(1, 0.5)
		end
	else
		pauseStreamingAnimationForPlayer(LocalPlayer)
	end
end)
Connection1 = FaceAnimatorService:GetPropertyChangedSignal("VideoAnimationEnabled"):Connect(function()
	-- upvalues: Players (copy), FaceAnimatorService (copy), T2 (copy), NewResult (copy), playerTrace (copy), pauseStreamingAnimationForPlayer (copy)
	local LocalPlayer = Players.LocalPlayer
	
	if not LocalPlayer then return end
	if FaceAnimatorService.AudioAnimationEnabled or FaceAnimatorService.VideoAnimationEnabled then
		if T2[LocalPlayer.UserId] and T2[LocalPlayer.UserId].animationTrack then
			playerTrace("Resuming facial streaming animations...", LocalPlayer)
			T2[LocalPlayer.UserId].animationTrack:AdjustWeight(1, 0.5)
		end
	else
		pauseStreamingAnimationForPlayer(LocalPlayer)
	end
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