-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.9ms ]]

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local Players = game:GetService("Players")
local FFlagEnableVoiceChatStorybookFixModule = require(RobloxGui.Modules.Flags.FFlagEnableVoiceChatStorybookFix)
local GetFFlagLocalMutedNilFix = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagLocalMutedNilFix
local VoiceEnabledChangedModule = require(script.Parent.Actions.VoiceEnabledChanged)
local VoiceStateChangedModule = require(script.Parent.Actions.VoiceStateChanged)
local ParticipantAddedModule = require(script.Parent.Actions.ParticipantAdded)
local ParticipantRemovedModule = require(script.Parent.Actions.ParticipantRemoved)
local PlayerRemovedModule = require(script.Parent.Actions.PlayerRemoved)
local Default = require(script.Parent.VoiceChatServiceManager).default
local Constants = require(CorePackages.Workspace.Packages.VoiceChat).Constants
local BlockingUtilityModule = require(CorePackages.Workspace.Packages.BlockingUtility)
local v1 = require(RobloxGui.Modules.VoiceChat.Logger)(script.Name)
local VoiceState = nil
VoiceState = if FFlagEnableVoiceChatStorybookFixModule() then Constants.VOICE_STATE else Default.VOICE_STATE

local function shorten(UserId): string --[[ Line: 28 | Recovered 3 calls inlined by the compiler ]]
	return "..." .. string.sub(tostring(UserId), -4)
end

local Map = nil

local function setVoiceEnabled(VoiceChatState, p1)
	-- upvalues: Players (copy), VoiceEnabledChangedModule (copy), Map (ref), v1 (copy), VoiceStateChangedModule (copy), VoiceState (ref), GetFFlagLocalMutedNilFix (copy), Default (copy)
	local Text = tostring(Players.LocalPlayer.UserId)
	p1:dispatch(VoiceEnabledChangedModule(VoiceChatState ~= Enum.VoiceChatState.Ended))
	
	if Map[VoiceChatState] then
		p1:dispatch(VoiceStateChangedModule(Text, Map[VoiceChatState]))
	else
		v1:warning("LOCAL_STATE_MAP does not exist for {} state", VoiceChatState)
		p1:dispatch(VoiceStateChangedModule(Text, VoiceState.MUTED))
	end
	if VoiceChatState == Enum.VoiceChatState.Failed then
		for _, Player in pairs(Players:GetPlayers()) do
			local Text1 = tostring(Player.UserId)
			
			if Player ~= Players.LocalPlayer then
				p1:dispatch(VoiceStateChangedModule(Text1, VoiceState.HIDDEN))
			end
		end
	elseif VoiceChatState == Enum.VoiceChatState.Joined and (if GetFFlagLocalMutedNilFix then Default.localMuted == false else not Default.localMuted) then
		p1:dispatch(VoiceStateChangedModule(Text, VoiceState.INACTIVE))
	end
end

local function v19(p2)
	-- upvalues: Map (ref), VoiceState (ref), Default (copy), v1 (copy), Players (copy), ParticipantAddedModule (copy), PlayerRemovedModule (copy), ParticipantRemovedModule (copy), VoiceStateChangedModule (copy), BlockingUtilityModule (copy), setVoiceEnabled (copy), shorten (copy)
	Map = {
		[Enum.VoiceChatState.Idle] = VoiceState.HIDDEN,
		[Enum.VoiceChatState.Joining] = VoiceState.CONNECTING,
		[Enum.VoiceChatState.JoiningRetry] = VoiceState.CONNECTING,
		[Enum.VoiceChatState.Joined] = VoiceState.MUTED,
		[Enum.VoiceChatState.Leaving] = VoiceState.MUTED,
		[Enum.VoiceChatState.Ended] = VoiceState.HIDDEN,
		[Enum.VoiceChatState.Failed] = VoiceState.ERROR
	}
	local Service = Default:getService()
	
	if not Service then
		v1:debug("VoiceChatService is not available")
		
		return
	end
	local UserId = Players.LocalPlayer.UserId
	
	for _, Player in pairs(Players:GetPlayers()) do
		v1:trace("Adding existing player {}", shorten(Player.UserId))
		p2:dispatch(ParticipantAddedModule((tostring(Player.UserId))))
	end
	Players.PlayerAdded:Connect(function(Player)
		-- upvalues: v1 (upval), p2 (copy), ParticipantAddedModule (upval), shorten (upval)
		v1:trace("Adding joining player {}", shorten(Player.UserId))
		p2:dispatch(ParticipantAddedModule((tostring(Player.userId))))
	end)
	Players.PlayerRemoving:Connect(function(Player)
		-- upvalues: v1 (upval), p2 (copy), PlayerRemovedModule (upval), ParticipantRemovedModule (upval), shorten (upval)
		v1:trace("Removing player {}", shorten(Player.UserId))
		p2:dispatch(PlayerRemovedModule((tostring(Player.userId))))
		p2:dispatch(ParticipantRemovedModule((tostring(Player.userId))))
	end)
	p2:dispatch(VoiceStateChangedModule(UserId, VoiceState.HIDDEN))
	Default.muteChanged.Event:Connect(function(p3)
		-- upvalues: v1 (upval), VoiceState (upval), p2 (copy), VoiceStateChangedModule (upval), UserId (copy)
		v1:debug("Mute changed to {}", p3)
		p2:dispatch(VoiceStateChangedModule(UserId, p3 and VoiceState.MUTED or VoiceState.INACTIVE))
	end)
	Default.participantsUpdate.Event:Connect(function(List)
		-- upvalues: VoiceState (upval), v1 (upval), p2 (copy), VoiceStateChangedModule (upval)
		for i, Value in pairs(List) do
			local Error = if Value.subscriptionFailed then VoiceState.ERROR elseif Value.subscriptionCompleted then if Value.isMutedLocally then VoiceState.LOCAL_MUTED elseif Value.isMuted then VoiceState.MUTED elseif Value.isSignalActive then VoiceState.TALKING else VoiceState.INACTIVE else VoiceState.CONNECTING
			v1:trace("Participant update for {}, voice state {}", i, Error)
			p2:dispatch(VoiceStateChangedModule(i, Error))
		end
	end)
	Default.talkingChanged.Event:Connect(function(p3)
		-- upvalues: p2 (copy), VoiceStateChangedModule (upval), UserId (copy), VoiceState (upval)
		if p3 then
			p2:dispatch(VoiceStateChangedModule(UserId, VoiceState.TALKING))
		else
			p2:dispatch(VoiceStateChangedModule(UserId, VoiceState.INACTIVE))
		end
	end)
	BlockingUtilityModule:GetBlockedStatusChangedEvent():Connect(function(p3, p4)
		-- upvalues: p2 (copy), ParticipantRemovedModule (upval), ParticipantAddedModule (upval)
		if p4 then
			p2:dispatch(ParticipantRemovedModule((tostring(p3))))
		else
			p2:dispatch(ParticipantAddedModule((tostring(p3))))
		end
	end)
	v1:debug("Initial voice state is {}", Service.VoiceChatState)
	setVoiceEnabled(Service.VoiceChatState, p2)
	Service.StateChanged:Connect(function(_, NewState)
		-- upvalues: v1 (upval), setVoiceEnabled (upval), p2 (copy)
		v1:debug("Voice state changed to {}", NewState)
		setVoiceEnabled(NewState, p2)
	end)
end

return function(p3)
	-- upvalues: Default (copy), v19 (copy), v1 (copy)
	if game:GetEngineFeature("VoiceChatSupported") then
		Default:asyncInit():andThen(function()
			-- upvalues: Default (upval), v19 (upval), p3 (copy)
			Default:SetupParticipantListeners()
			v19(p3)
		end):catch(function()
			-- upvalues: v1 (upval)
			v1:warning("Failed to init VoiceChatServiceManager")
		end)
	end
end