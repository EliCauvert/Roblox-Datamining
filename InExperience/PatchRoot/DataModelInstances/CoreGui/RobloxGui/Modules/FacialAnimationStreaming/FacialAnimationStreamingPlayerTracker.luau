-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 19.4ms ]]

local LoadStreamAnimationReplaceErrorsWithTelemetryFeatureEngineFeature = game:GetEngineFeature("LoadStreamAnimationReplaceErrorsWithTelemetryFeature")
local Flags = script.Parent.Parent.Flags
local FFlagFacialAnimationStreamingClearTrackImprovementsV2Module = require(Flags.FFlagFacialAnimationStreamingClearTrackImprovementsV2)
local FFlagFacialAnimationStreamingValidateAnimatorBeforeRemovingModule = require(Flags.FFlagFacialAnimationStreamingValidateAnimatorBeforeRemoving)
local FFlagFacialAnimationStreamingSearchForReplacementWhenRemovingAnimatorModule = require(Flags.FFlagFacialAnimationStreamingSearchForReplacementWhenRemovingAnimator)
local FFlagStopStreamTrackOnDeathModule = require(Flags.FFlagStopStreamTrackOnDeath)
local FFlagFacialAnimationStreamingClearAllConnectionsFix2Module = require(Flags.FFlagFacialAnimationStreamingClearAllConnectionsFix2)
local FFlagFacialAnimationStreamingClearCharacterConnectionsModule = require(Flags.FFlagFacialAnimationStreamingClearCharacterConnections)
local FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2CModule = require(Flags.FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C)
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

return {
	Connections = Player,
	new = function(p1)
		-- upvalues: FFlagFacialAnimationStreamingClearAllConnectionsFix2Module1 (copy), Player (copy), FFlagFacialAnimationStreamingClearTrackImprovementsV2Module (copy), LoadStreamAnimationReplaceErrorsWithTelemetryFeatureEngineFeature (copy), FFlagFacialAnimationStreamingValidateAnimatorBeforeRemovingModule (copy), FFlagStopStreamTrackOnDeathModule (copy), FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2CModule (copy), FFlagFacialAnimationStreamingSearchForReplacementWhenRemovingAnimatorModule (copy), FFlagFacialAnimationStreamingClearCharacterConnectionsModule (copy), List (copy), FFlagFacialAnimationStreamingClearAllConnectionsFix2Module (copy)
		local Players = p1.Players
		local FaceAnimatorService = p1.FaceAnimatorService
		local EmoteHelper = p1.EmoteHelper
		local VoiceChatServiceManager = p1.VoiceChatServiceManager
		local Log = p1.log
		local Wait1 = p1.wait or wait
		local CreateStreamAnimation = p1.createStreamAnimation or function()
			return Instance.new("TrackerStreamAnimation")
		end
		local T = {}
		local T1 = {}
		local T2 = {}
		local T3 = {}
		local T4 = {}
		local T5 = {}
		
		local function playerTrace(Formatted, Player: Player) --[[ Line: 90 | Recovered 25 calls inlined by the compiler ]]
			-- upvalues: Log (copy)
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
			Log:trace(string.format("%s {id: %s, name: %s}.", Formatted, Str, Name))
		end
		
		local function clearConnection(Player: Player, AnimatorDataModelReady) --[[ Line: 104 | Recovered 13 calls inlined by the compiler ]]
			-- upvalues: T2 (copy)
			if T2[Player.UserId] and T2[Player.UserId][AnimatorDataModelReady] then
				T2[Player.UserId][AnimatorDataModelReady]:Disconnect()
				T2[Player.UserId][AnimatorDataModelReady] = nil
			end
		end
		
		local function clearAllConnections(Player1: Player)
			-- upvalues: FFlagFacialAnimationStreamingClearAllConnectionsFix2Module1 (upval), Player (upval), T2 (copy)
			if FFlagFacialAnimationStreamingClearAllConnectionsFix2Module1 then
				for _, Value in pairs(Player) do
					if T2[Player1.UserId] and T2[Player1.UserId][Value] then
						T2[Player1.UserId][Value]:Disconnect()
						T2[Player1.UserId][Value] = nil
					end
				end
			else
				for _, Value in ipairs(Player) do
					if T2[Player1.UserId] and T2[Player1.UserId][Value] then
						T2[Player1.UserId][Value]:Disconnect()
						T2[Player1.UserId][Value] = nil
					end
				end
			end
			T2[Player1.UserId] = {}
		end
		
		local function clearCharacterAnimations(Player: Player)
			-- upvalues: Log (copy), T1 (copy), FFlagFacialAnimationStreamingClearTrackImprovementsV2Module (upval), playerTrace (copy)
			playerTrace("clearCharacterAnimations", Player)
			if T1[Player.UserId] then
				if FFlagFacialAnimationStreamingClearTrackImprovementsV2Module then
					if T1[Player.UserId].animationTrack then
						T1[Player.UserId].animationTrack:Stop(0)
						T1[Player.UserId].animationTrack = nil
					end
					if T1[Player.UserId].animation then
						T1[Player.UserId].animation = nil
					end
				else
					if T1[Player.UserId].animation then
						T1[Player.UserId].animation:Destroy()
						T1[Player.UserId].animation = nil
					end
					if T1[Player.UserId].animationTrack then
						T1[Player.UserId].animationTrack:Stop(0)
						T1[Player.UserId].animationTrack:Destroy()
						T1[Player.UserId].animationTrack = nil
					end
				end
				T1[Player.UserId] = nil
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
		
		local function pauseStreamingAnimationForPlayer(Player: Player) --[[ Line: 177 | Recovered 3 calls inlined by the compiler ]]
			-- upvalues: T1 (copy), Log (copy), playerTrace (copy)
			if T1[Player.UserId] and T1[Player.UserId].animationTrack then
				playerTrace("Pausing facial streaming animations...", Player)
				T1[Player.UserId].animationTrack:AdjustWeight(0.1, 0.5)
			end
		end
		
		local function resumeStreamingAnimationForPlayer(Player: Player)
			-- upvalues: T1 (copy), Log (copy), playerTrace (copy)
			if T1[Player.UserId] and T1[Player.UserId].animationTrack then
				playerTrace("Resuming facial streaming animations...", Player)
				T1[Player.UserId].animationTrack:AdjustWeight(1, 0.5)
			end
		end
		
		local function updateStreamTrackStatus()
			-- upvalues: Players (copy), FaceAnimatorService (copy), T1 (copy), Log (copy), playerTrace (copy), pauseStreamingAnimationForPlayer (copy)
			local LocalPlayer = Players.LocalPlayer
			
			if not LocalPlayer then return end
			if FaceAnimatorService.AudioAnimationEnabled or FaceAnimatorService.VideoAnimationEnabled then
				if T1[LocalPlayer.UserId] and T1[LocalPlayer.UserId].animationTrack then
					playerTrace("Resuming facial streaming animations...", LocalPlayer)
					T1[LocalPlayer.UserId].animationTrack:AdjustWeight(1, 0.5)
				end
			else
				pauseStreamingAnimationForPlayer(LocalPlayer)
			end
		end
		
		local function handleEmote(Player1: Player, AnyActiveDefaultChatTriggeredEmoteTrack, Enabled)
			-- upvalues: Log (copy), Player (upval), T2 (copy), T1 (copy), EmoteHelper (copy), FaceAnimatorService (copy), playerTrace (copy), clearConnection (copy), pauseStreamingAnimationForPlayer (copy)
			local Formatted = string.format("handleEmote {isChatTriggered:%s}", (tostring(Enabled)))
			playerTrace(Formatted, Player1)
			if AnyActiveDefaultChatTriggeredEmoteTrack then
				local EmoteFinished = Player.EmoteFinished
				clearConnection(Player1, EmoteFinished)
				pauseStreamingAnimationForPlayer(Player1)
				T2[Player1.UserId][Player.EmoteFinished] = EmoteHelper.createEmoteFinishEvent(Player1, AnyActiveDefaultChatTriggeredEmoteTrack, Enabled):Connect(function()
					-- upvalues: Player1 (copy), Player (upval), T2 (upval), FaceAnimatorService (upval), T1 (upval), Log (upval), playerTrace (upval), clearConnection (upval), pauseStreamingAnimationForPlayer (upval)
					local EmoteFinished = Player.EmoteFinished
					clearConnection(Player1, EmoteFinished)
					if FaceAnimatorService.AudioAnimationEnabled or FaceAnimatorService.VideoAnimationEnabled then
						if T1[Player1.UserId] and T1[Player1.UserId].animationTrack then
							playerTrace("Resuming facial streaming animations...", Player1)
							T1[Player1.UserId].animationTrack:AdjustWeight(1, 0.5)
						end
					else
						pauseStreamingAnimationForPlayer(Player1)
					end
				end)
			end
		end
		
		local function onPlayerChatted(Player: Player, Text: string)
			-- upvalues: EmoteHelper (copy), Wait1 (copy), handleEmote (copy)
			if if Player.Character then Player.Character:FindFirstChildOfClass("Humanoid") else nil then
				local Segment: string? = nil
				
				if string.sub(Text, 1, 3) == "/e " then
					Segment = string.sub(Text, 4)
				elseif string.sub(Text, 1, 7) == "/emote " then
					Segment = string.sub(Text, 8)
				end
				if Segment and EmoteHelper.LegacyDefaultEmotes[Segment] then
					Wait1(EmoteHelper.EMOTE_LOOP_TRANSITION_WAIT_TIME)
					local AnyActiveDefaultChatTriggeredEmoteTrack = EmoteHelper.getAnyActiveDefaultChatTriggeredEmoteTrack(Player)
					
					if AnyActiveDefaultChatTriggeredEmoteTrack then
						handleEmote(Player, AnyActiveDefaultChatTriggeredEmoteTrack, true)
					end
				end
			end
		end
		
		local function onAnimatorAdded(Player1: Player, Object)
			-- upvalues: T1 (copy), Log (copy), Player (upval), T2 (copy), CreateStreamAnimation (copy), LoadStreamAnimationReplaceErrorsWithTelemetryFeatureEngineFeature (upval), FaceAnimatorService (copy), Players (copy), FFlagFacialAnimationStreamingValidateAnimatorBeforeRemovingModule (upval), T3 (copy), playerTrace (copy), clearConnection (copy)
			if not Object then return end
			if not Object.Parent or not Object.Parent:IsA("Humanoid") then return end
			if T1[Player1.UserId] then
				playerTrace("onAnimatorAdded already done; skipping", Player1)
			else
				local AnimatorDataModelReady = Player.AnimatorDataModelReady
				clearConnection(Player1, AnimatorDataModelReady)
				local function v57()
					-- upvalues: CreateStreamAnimation (upval), Object (copy), Player1 (copy), LoadStreamAnimationReplaceErrorsWithTelemetryFeatureEngineFeature (upval), T1 (upval), FaceAnimatorService (upval), Players (upval), Log (upval), FFlagFacialAnimationStreamingValidateAnimatorBeforeRemovingModule (upval), T3 (upval), playerTrace (upval)
					local Data = { animation = CreateStreamAnimation() }
					
					if game:GetEngineFeature("UseNewLoadStreamAnimationAPI") then
						Data.animationTrack = Object:LoadStreamAnimationV2(Data.animation, Player1)
					else
						Data.animationTrack = Object:LoadStreamAnimation(Data.animation)
					end
					if LoadStreamAnimationReplaceErrorsWithTelemetryFeatureEngineFeature and not Data.animationTrack then return end
					Data.animationTrack.Priority = Enum.AnimationPriority.Idle
					Data.animationTrack:Play(0.1, 1)
					T1[Player1.UserId] = Data
					local AudioAnimationEnabled = FaceAnimatorService.AudioAnimationEnabled or FaceAnimatorService.VideoAnimationEnabled
					
					if Player1 == Players.LocalPlayer and not AudioAnimationEnabled and T1[Player1.UserId] and T1[Player1.UserId].animationTrack then
						playerTrace("Pausing facial streaming animations...", Player1)
						T1[Player1.UserId].animationTrack:AdjustWeight(0.1, 0.5)
					end
					if FFlagFacialAnimationStreamingValidateAnimatorBeforeRemovingModule then
						T3[Player1.UserId] = Object
					end
				end
				
				if Object:IsDescendantOf(game) then
					v57()
				else
					T2[Player1.UserId][Player.AnimatorDataModelReady] = Object.AncestryChanged:Connect(function(_, _)
						-- upvalues: Object (copy), Player1 (copy), Player (upval), T2 (upval), v57 (copy), clearConnection (upval)
						if Object:IsDescendantOf(game) then
							local AnimatorDataModelReady = Player.AnimatorDataModelReady
							clearConnection(Player1, AnimatorDataModelReady)
							v57()
						end
					end)
				end
			end
		end
		
		local function onHumanoidAdded(Player1: Player, Humanoid)
			-- upvalues: Player (upval), T2 (copy), handleEmote (copy), FFlagStopStreamTrackOnDeathModule (upval), clearCharacterAnimations (copy), clearConnection (copy)
			if not Humanoid then return end
			local PlayerEmoted = Player.PlayerEmoted
			clearConnection(Player1, PlayerEmoted)
			T2[Player1.UserId][Player.PlayerEmoted] = Humanoid.EmoteTriggered:Connect(function(Success, AnimationTrack)
				-- upvalues: handleEmote (upval), Player1 (copy)
				if Success then
					handleEmote(Player1, AnimationTrack, false)
				end
			end)
			
			if FFlagStopStreamTrackOnDeathModule then
				local PlayerDied = Player.PlayerDied
				clearConnection(Player1, PlayerDied)
				T2[Player1.UserId][Player.PlayerDied] = Humanoid.Died:Connect(function()
					-- upvalues: clearCharacterAnimations (upval), Player1 (copy)
					clearCharacterAnimations(Player1)
				end)
			end
		end
		
		local function onFaceControlsAdded(Player: Player, p2)
			-- upvalues: FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2CModule (upval), Players (copy), T4 (copy), VoiceChatServiceManager (copy), Log (copy), FaceAnimatorService (copy), playerTrace (copy)
			assert(FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2CModule)
			
			if Player ~= Players.LocalPlayer then return end
			if T4[Player.UserId] ~= nil and p2 == T4[Player.UserId] then return end
			T4[Player.UserId] = p2
			
			if T4[Player.UserId] then
				if VoiceChatServiceManager and VoiceChatServiceManager.localMuted == false then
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
			-- upvalues: onAnimatorAdded (copy), onHumanoidAdded (copy), FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2CModule (upval), onFaceControlsAdded (copy), getPlayerFaceControls (copy)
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
			-- upvalues: FFlagFacialAnimationStreamingValidateAnimatorBeforeRemovingModule (upval), T3 (copy), Player (upval), T2 (copy), clearCharacterAnimations (copy), FFlagFacialAnimationStreamingSearchForReplacementWhenRemovingAnimatorModule (upval), onAnimatorAdded (copy), FFlagStopStreamTrackOnDeathModule (upval), FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2CModule (upval), onFaceControlsAdded (copy), getPlayerFaceControls (copy), clearConnection (copy)
			if Object:IsA("Animator") then
				if FFlagFacialAnimationStreamingValidateAnimatorBeforeRemovingModule then
					if Object == T3[Player1.UserId] then
						local AnimatorDataModelReady = Player.AnimatorDataModelReady
						clearConnection(Player1, AnimatorDataModelReady)
						clearCharacterAnimations(Player1)
						T3[Player1.UserId] = nil
						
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
					
					if T2[Player1.UserId] and T2[Player1.UserId][PlayerDied] then
						T2[Player1.UserId][PlayerDied]:Disconnect()
						T2[Player1.UserId][PlayerDied] = nil
					end
				end
			elseif FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2CModule and (Object:IsA("MeshPart") and Object.Name == "Head" or Object:IsA("FaceControls")) then
				onFaceControlsAdded(Player1, getPlayerFaceControls(Player1))
			end
		end
		
		local function onCharacterAdded(Player1: Player, Character)
			-- upvalues: Log (copy), FFlagFacialAnimationStreamingClearCharacterConnectionsModule (upval), T5 (copy), Player (upval), T2 (copy), onCharacterDescendantAdded (copy), onCharacterDescendantRemoving (copy), FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2CModule (upval), onFaceControlsAdded (copy), getPlayerFaceControls (copy), onHumanoidAdded (copy), getPlayerHumanoid (copy), onAnimatorAdded (copy), getPlayerAnimator (copy), playerTrace (copy), clearConnection (copy)
			playerTrace("Player character added", Player1)
			if FFlagFacialAnimationStreamingClearCharacterConnectionsModule then
				T5[Player1.UserId] = Character
			end
			local CharacterDescendantAdded = Player.CharacterDescendantAdded
			clearConnection(Player1, CharacterDescendantAdded)
			local CharacterDescendantRemoving = Player.CharacterDescendantRemoving
			clearConnection(Player1, CharacterDescendantRemoving)
			T2[Player1.UserId][Player.CharacterDescendantAdded] = Character.DescendantAdded:Connect(function(Descendant)
				-- upvalues: onCharacterDescendantAdded (upval), Player1 (copy)
				onCharacterDescendantAdded(Player1, Descendant)
			end)
			T2[Player1.UserId][Player.CharacterDescendantRemoving] = Character.DescendantRemoving:Connect(function(Descendant)
				-- upvalues: onCharacterDescendantRemoving (upval), Player1 (copy)
				onCharacterDescendantRemoving(Player1, Descendant)
			end)
			
			if FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2CModule then
				onFaceControlsAdded(Player1, getPlayerFaceControls(Player1))
			end
			onHumanoidAdded(Player1, getPlayerHumanoid(Player1))
			onAnimatorAdded(Player1, getPlayerAnimator(Player1))
		end
		
		local function onCharacterRemoving(Player1: Player, p2)
			-- upvalues: Log (copy), FFlagFacialAnimationStreamingClearCharacterConnectionsModule (upval), T5 (copy), List (upval), T2 (copy), FFlagFacialAnimationStreamingClearAllConnectionsFix2Module (upval), Player (upval), clearAllConnections (copy), clearCharacterAnimations (copy), playerTrace (copy), clearConnection (copy)
			playerTrace("Player character removing", Player1)
			if FFlagFacialAnimationStreamingClearCharacterConnectionsModule then
				local Entry = T5[Player1.UserId]
				
				if Entry == nil or p2 == Entry then
					T5[Player1.UserId] = nil
					
					for _, Value in List do
						if T2[Player1.UserId] and T2[Player1.UserId][Value] then
							T2[Player1.UserId][Value]:Disconnect()
							T2[Player1.UserId][Value] = nil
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
			-- upvalues: Log (copy), T (copy), FFlagFacialAnimationStreamingClearAllConnectionsFix2Module1 (upval), T1 (copy), clearAllConnections (copy), onCharacterAdded (copy), T2 (copy), Player (upval), onCharacterRemoving (copy), onPlayerChatted (copy), clearCharacterAnimations (copy), FFlagFacialAnimationStreamingClearCharacterConnectionsModule (upval), T3 (copy), T4 (copy), T5 (copy), playerTrace (copy)
			playerTrace("Player update", Player1)
			local Entry = T[Player1.UserId]
			
			if FFlagFacialAnimationStreamingClearAllConnectionsFix2Module1 and Entry and T1[Player1.UserId] then
				playerTrace("Player already setup", Player1)
			else
				clearAllConnections(Player1)
				
				if Entry then
					if FFlagFacialAnimationStreamingClearAllConnectionsFix2Module1 or not T1[Player1.UserId] then
						playerTrace("Player update - joined", Player1)
						if Player1.Character then
							onCharacterAdded(Player1, Player1.Character)
						end
						T2[Player1.UserId][Player.CharacterAdded] = Player1.CharacterAdded:Connect(function(Character)
							-- upvalues: onCharacterAdded (upval), Player1 (copy)
							onCharacterAdded(Player1, Character)
						end)
						T2[Player1.UserId][Player.CharacterRemoving] = Player1.CharacterRemoving:Connect(function(Character)
							-- upvalues: onCharacterRemoving (upval), Player1 (copy)
							onCharacterRemoving(Player1, Character)
						end)
						T2[Player1.UserId][Player.PlayerChatted] = Player1.Chatted:Connect(function(Message)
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
						T2[Player1.UserId] = nil
						T3[Player1.UserId] = nil
						T4[Player1.UserId] = nil
						T5[Player1.UserId] = nil
					end
				end
			end
		end
		
		local function toggleMute(p3, Paused)
			-- upvalues: T1 (copy)
			if T1[p3] and T1[p3].animationTrack then
				T1[p3].animationTrack:TogglePause(Paused)
			end
		end
		
		local Methods = {
			setPlayerJoinedGame = function(Player: Player, p3)
				-- upvalues: T (copy), playerUpdate (copy)
				T[Player.UserId] = if p3 then true else nil
				playerUpdate(Player)
			end
		}
		
		function Methods.joinAllExistingPlayers()
			-- upvalues: Players (copy), Methods (copy), Log (copy), playerTrace (copy)
			for _, Player in ipairs(Players:GetPlayers()) do
				Methods.setPlayerJoinedGame(Player, true)
			end
			Players.PlayerRemoving:Connect(function(Player: Player)
				-- upvalues: Log (upval), Methods (upval), playerTrace (upval)
				playerTrace("Player leaving game", Player)
				Methods.setPlayerJoinedGame(Player, false)
			end)
			Players.PlayerAdded:Connect(function(Player: Player)
				-- upvalues: Log (upval), Methods (upval), playerTrace (upval)
				playerTrace("Player joining game", Player)
				Methods.setPlayerJoinedGame(Player, true)
			end)
		end
		
		function Methods.leaveAllPlayers()
			-- upvalues: Players (copy), Methods (copy)
			for _, Player in ipairs(Players:GetPlayers()) do
				Methods.setPlayerJoinedGame(Player, false)
			end
		end
		
		Methods.playerUpdate = playerUpdate
		Methods.toggleMute = toggleMute
		Methods.updateStreamTrackStatus = updateStreamTrackStatus
		Methods.getPlayerFaceControls = getPlayerFaceControls
		
		function Methods.getStreamTrack(p3)
			-- upvalues: T1 (copy)
			local Entry = T1[p3]
			
			return if Entry then Entry.animationTrack else nil
		end
		
		function Methods.getConnectionCount(p3): number
			-- upvalues: T2 (copy)
			local Count = 0
			
			for _ in T2[p3] or {} do
				Count += 1
			end
			return Count
		end
		
		function Methods.getTrackedAnimator(p4)
			-- upvalues: T3 (copy)
			return T3[p4]
		end
		
		function Methods.hasPlayerState(p4): boolean
			-- upvalues: T2 (copy), T3 (copy), T4 (copy), T5 (copy), T1 (copy)
			return T2[p4] ~= nil or (T3[p4] ~= nil or (T4[p4] ~= nil or T5[p4] ~= nil)) or T1[p4] ~= nil
		end
		
		return Methods
	end
}