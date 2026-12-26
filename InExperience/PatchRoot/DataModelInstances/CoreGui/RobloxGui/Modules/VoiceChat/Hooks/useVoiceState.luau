-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.2ms ]]

local CorePackages = game:GetService("CorePackages")
local ReactModule = require(CorePackages.Packages.React)
local Players = game:GetService("Players")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local BlockedStatusChangedEvent = require(CorePackages.Workspace.Packages.BlockingUtility):GetBlockedStatusChangedEvent()
local Default = require(script.Parent.Parent.VoiceChatServiceManager).default
local VoiceStateContextModule = require(RobloxGui.Modules.VoiceChat.VoiceStateContext)
local VoiceState = require(CorePackages.Workspace.Packages.VoiceChat).Constants.VOICE_STATE
local LocalPlayer = Players.LocalPlayer
while not LocalPlayer do
	Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
	LocalPlayer = Players.LocalPlayer
end
local UserId = LocalPlayer and LocalPlayer.UserId or 0
local VoiceChatState = nil
VoiceChatState = if game:GetEngineFeature("VoiceChatSupported") then Enum.VoiceChatState else {
	Idle = 1,
	Joining = 2,
	JoiningRetry = 3,
	Joined = 4,
	Leaving = 5,
	Ended = 6,
	Failed = 7
}
local Map = {
	[VoiceChatState.Idle] = VoiceState.HIDDEN,
	[VoiceChatState.Joining] = VoiceState.CONNECTING,
	[VoiceChatState.JoiningRetry] = VoiceState.CONNECTING,
	[VoiceChatState.Joined] = VoiceState.MUTED,
	[VoiceChatState.Leaving] = VoiceState.MUTED,
	[VoiceChatState.Ended] = VoiceState.HIDDEN,
	[VoiceChatState.Failed] = VoiceState.ERROR
}

local function mapVoiceChatStateToVoiceState(Failed) --[[ Line: 74 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Map (copy), VoiceState (copy)
	return if Map[Failed] then Map[Failed] else VoiceState.MUTED
end

local function mapParticipantStateToVoiceState(p1)
	-- upvalues: VoiceState (copy)
	local Inactive = VoiceState.INACTIVE
	
	if p1.subscriptionFailed then
		Inactive = VoiceState.ERROR
		
		return Inactive
	end
	if not p1.subscriptionCompleted then
		Inactive = VoiceState.CONNECTING
		
		return Inactive
	end
	if p1.isMutedLocally then
		Inactive = VoiceState.LOCAL_MUTED
		
		return Inactive
	end
	if p1.isMuted then
		Inactive = VoiceState.MUTED
		
		return Inactive
	end
	if p1.isSignalActive then
		Inactive = VoiceState.TALKING
	end
	return Inactive
end

return function(p1, Enabled, p2)
	-- upvalues: Default (copy), ReactModule (copy), VoiceStateContextModule (copy), VoiceState (copy), UserId (copy), Map (copy), VoiceChatState (ref), BlockedStatusChangedEvent (copy), mapVoiceChatStateToVoiceState (copy)
	local VoiceChatServiceManager = p2 and p2.voiceChatServiceManager or Default
	local UseContextResult = ReactModule.useContext(VoiceStateContextModule.Context)
	local UseStateResult, UseStateResult2 = ReactModule.useState(VoiceState.HIDDEN)
	ReactModule.useEffect(function()
		-- upvalues: UseContextResult (copy), p1 (copy), Enabled (copy), UseStateResult2 (copy), VoiceState (upval), UserId (upval), UseStateResult (copy), Map (upval), VoiceChatServiceManager (copy), VoiceChatState (upval), BlockedStatusChangedEvent (upval), mapVoiceChatStateToVoiceState (upval)
		if UseContextResult.voiceEnabled and p1 and not Enabled then
			local Number: number? = tonumber(p1)
			local Text = tostring(p1)
			local IsUserIdMatch = UserId == Number
			local Flag = nil
			local EventConnections = {}
			local Flag1 = false
			
			local function updateVoiceState(Hidden) --[[ Line: 117 | Recovered 7 calls inlined by the compiler ]]
				-- upvalues: Flag1 (ref), UseStateResult2 (upval)
				if not Flag1 then
					UseStateResult2(Hidden)
				end
			end
			
			local function setVoiceEnabled(VoiceState1)
				-- upvalues: UseStateResult (upval), IsUserIdMatch (copy), Map (upval), VoiceState (upval), VoiceChatServiceManager (upval), Text (copy), Flag (ref), VoiceChatState (upval), Flag1 (ref), UseStateResult2 (upval), updateVoiceState (copy), mapVoiceChatStateToVoiceState (upval)
				local Talking = UseStateResult
				
				if IsUserIdMatch then
					Talking = mapVoiceChatStateToVoiceState(VoiceState1)
				else
					local Participant = VoiceChatServiceManager.participants[Text]
					
					if Participant and not Flag then
						Talking = VoiceState.INACTIVE
						
						if Participant.subscriptionFailed then
							Talking = VoiceState.ERROR
						elseif Participant.subscriptionCompleted then
							if Participant.isMutedLocally then
								Talking = VoiceState.LOCAL_MUTED
							elseif Participant.isMuted then
								Talking = VoiceState.MUTED
							elseif Participant.isSignalActive then
								Talking = VoiceState.TALKING
							end
						else
							Talking = VoiceState.CONNECTING
						end
					end
				end
				if VoiceState1 == VoiceChatState.Failed then
					if not IsUserIdMatch then
						Talking = VoiceState.HIDDEN
					end
				elseif VoiceState1 == VoiceChatState.Joined and not VoiceChatServiceManager.localMuted and IsUserIdMatch then
					Talking = if VoiceChatServiceManager.isTalking then VoiceState.TALKING elseif VoiceChatServiceManager.localMuted then VoiceState.MUTED else VoiceState.INACTIVE
				end
				updateVoiceState(Talking)
			end
			
			setVoiceEnabled(UseContextResult.voiceState)
			delay(0, function()
				-- upvalues: Flag1 (ref), setVoiceEnabled (copy), UseContextResult (upval), IsUserIdMatch (copy), EventConnections (copy), VoiceChatServiceManager (upval), VoiceState (upval), UseStateResult2 (upval), Text (copy), Flag (ref), Number (copy), BlockedStatusChangedEvent (upval), updateVoiceState (copy)
				if Flag1 then return end
				setVoiceEnabled(UseContextResult.voiceState)
				
				if IsUserIdMatch then
					table.insert(EventConnections, VoiceChatServiceManager.talkingChanged.Event:Connect(function(p3)
						-- upvalues: VoiceState (upval), Flag1 (upval), UseStateResult2 (upval), updateVoiceState (upval)
						local Talking = if p3 then VoiceState.TALKING else VoiceState.INACTIVE
						updateVoiceState(Talking)
					end))
					table.insert(EventConnections, VoiceChatServiceManager.muteChanged.Event:Connect(function(p3)
						-- upvalues: VoiceState (upval), Flag1 (upval), UseStateResult2 (upval), updateVoiceState (upval)
						local Muted = if p3 then VoiceState.MUTED else VoiceState.INACTIVE
						updateVoiceState(Muted)
					end))
				else
					table.insert(EventConnections, VoiceChatServiceManager.participantsUpdate.Event:Connect(function(p3)
						-- upvalues: Text (upval), Flag (upval), VoiceState (upval), Flag1 (upval), UseStateResult2 (upval), updateVoiceState (upval)
						local v1 = p3[Text]
						
						if v1 and not Flag then
							local Inactive = VoiceState.INACTIVE
							
							if v1.subscriptionFailed then
								Inactive = VoiceState.ERROR
							elseif v1.subscriptionCompleted then
								if v1.isMutedLocally then
									Inactive = VoiceState.LOCAL_MUTED
								elseif v1.isMuted then
									Inactive = VoiceState.MUTED
								elseif v1.isSignalActive then
									Inactive = VoiceState.TALKING
								end
							else
								Inactive = VoiceState.CONNECTING
							end
							if not Flag1 then
								UseStateResult2(Inactive)
							end
						else
							local Hidden = VoiceState.HIDDEN
							updateVoiceState(Hidden)
						end
					end))
					table.insert(EventConnections, VoiceChatServiceManager.participantLeft.Event:Connect(function(_, Number1)
						-- upvalues: Number (upval), VoiceState (upval), Flag1 (upval), UseStateResult2 (upval), updateVoiceState (upval)
						if Number1 == Number then
							local Hidden = VoiceState.HIDDEN
							updateVoiceState(Hidden)
						end
					end))
					table.insert(EventConnections, VoiceChatServiceManager.participantJoined.Event:Connect(function(_, Number1)
						-- upvalues: Number (upval), VoiceState (upval), Flag1 (upval), UseStateResult2 (upval), updateVoiceState (upval)
						if Number1 == Number then
							local Hidden = VoiceState.HIDDEN
							updateVoiceState(Hidden)
						end
					end))
					table.insert(EventConnections, BlockedStatusChangedEvent:Connect(function(Number1, p3)
						-- upvalues: Number (upval), Flag (upval), VoiceState (upval), Flag1 (upval), UseStateResult2 (upval), VoiceChatServiceManager (upval), Text (upval), updateVoiceState (upval)
						if Number == Number1 then
							if p3 then
								Flag = true
								local Hidden = VoiceState.HIDDEN
								
								if not Flag1 then
									UseStateResult2(Hidden)
								end
							else
								Flag = nil
								local Participant = VoiceChatServiceManager.participants[Text]
								
								if Participant then
									local Inactive = VoiceState.INACTIVE
									
									if Participant.subscriptionFailed then
										Inactive = VoiceState.ERROR
									elseif Participant.subscriptionCompleted then
										if Participant.isMutedLocally then
											Inactive = VoiceState.LOCAL_MUTED
										elseif Participant.isMuted then
											Inactive = VoiceState.MUTED
										elseif Participant.isSignalActive then
											Inactive = VoiceState.TALKING
										end
									else
										Inactive = VoiceState.CONNECTING
									end
									if not Flag1 then
										UseStateResult2(Inactive)
									end
								else
									local Hidden = VoiceState.HIDDEN
									updateVoiceState(Hidden)
								end
							end
						end
					end))
				end
			end)
			
			return function()
				-- upvalues: Flag1 (ref), EventConnections (copy)
				Flag1 = true
				delay(0, function()
					-- upvalues: EventConnections (upval)
					for _, EventConnection in EventConnections do
						EventConnection:disconnect()
					end
				end)
			end
		else
			UseStateResult2(VoiceState.HIDDEN)
			
			return function() end
		end
	end, { p1, UseContextResult.voiceState, Enabled == true })
	
	return UseStateResult
end