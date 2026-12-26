-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local ShouldShowVoiceDebugRoleViewsModule = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)
local VoiceDebugViewerRoleModule = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugRoleConstantsModule = require(script.Parent.VoiceDebugRoleConstants)
local EventName = VoiceDebugRoleConstantsModule.EventName
local OperationType = VoiceDebugRoleConstantsModule.OperationType
local Set = {
	[VoiceDebugViewerRoleModule.Player] = true,
	[VoiceDebugViewerRoleModule.Creator] = true
}
local Map = { [VoiceDebugViewerRoleModule.Creator] = true }
local Data = {
	rttMs = Map,
	incomingStreams = Map,
	outgoingStreams = Map,
	incomingJitterMs = Map,
	outgoingJitterMs = Map,
	incomingPackets = Map,
	outgoingPackets = Map,
	incomingPacketsLost = Map,
	outgoingPacketsLost = Map,
	incomingPacketsDiscarded = Map,
	outgoingPacketsDiscarded = Map,
	jitterBufferDelayMs = Map,
	incomingBitrateKbps = Map,
	outgoingBitrateKbps = Map,
	outgoingCodec = Map,
	incomingLossPercent = Map,
	outgoingLossPercent = Map
}
local Map1 = {
	[EventName.VoiceSetupFailed] = Set,
	[EventName.ReJoinedVoice] = Set,
	[EventName.ReJoinedVoiceV2] = Set,
	[EventName.ClientRetryJoin] = Set,
	[EventName.ClientRetryJoinWithConfig] = Set,
	[EventName.JoinedVoice] = Map,
	[EventName.JoinedVoiceV2] = Map,
	[EventName.VoiceChatSubscriptionInitialBatchEmpty] = Map,
	[EventName.VoiceMigration] = Map,
	[EventName.ACSCleanup] = Map,
	[EventName.VoiceChatPlayerMuteStatusChangedEvent] = Map,
	[EventName.VoiceChatPlayerMuteStateChangedClientToServer] = Map,
	[EventName.VoiceChatPlayerMuteStateChangedServerToClient] = Map
}
local Map2 = {
	[OperationType.ClientJoinOperation] = Set,
	[OperationType.ClientLeaveOperation] = Set,
	[OperationType.ClientMuteUnmuteOperation] = Set,
	[OperationType.ClientPeerLocalMuteUnmuteOperation] = Set,
	[OperationType.ConnectOperation] = Map
}
local Map3 = {
	[OperationType.ClientLeaveOperation] = Map,
	[OperationType.ClientCullingOperation] = Map
}
local List = {
	OperationType.ClientLeaveOperation,
	OperationType.ClientCullingOperation
}

local function allows(p1, p2, p3): boolean --[[ Line: 71 | Recovered 1 call inlined by the compiler ]]
	if p2 == nil or p3 == nil then
		return false
	else
		local v1 = p1[p3]
		
		return v1 ~= nil and v1[p2] == true
	end
end

return {
	getStatFields = function()
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), Data (copy)
		return if ShouldShowVoiceDebugRoleViewsModule() then Data else {}
	end,
	getEventNames = function()
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), Map1 (copy)
		return if ShouldShowVoiceDebugRoleViewsModule() then Map1 else {}
	end,
	getOperationTypes = function()
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), Map2 (copy)
		return if ShouldShowVoiceDebugRoleViewsModule() then Map2 else {}
	end,
	getSummarizedOperationTypes = function()
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), Map3 (copy)
		return if ShouldShowVoiceDebugRoleViewsModule() then Map3 else {}
	end,
	getSummarizedOperationOrder = function()
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), List (copy)
		return if ShouldShowVoiceDebugRoleViewsModule() then List else {}
	end,
	canSeeStat = function(p1, p2): boolean
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), Data (copy)
		if not ShouldShowVoiceDebugRoleViewsModule() then
			return false
		elseif p1 == nil or p2 == nil then
			return false
		else
			local Entry = Data[p2]
			
			return Entry ~= nil and Entry[p1] == true
		end
	end,
	canSeeEvent = function(p1, p2): boolean
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), Map1 (copy)
		if not ShouldShowVoiceDebugRoleViewsModule() then
			return false
		elseif p1 == nil or p2 == nil then
			return false
		else
			local Entry = Map1[p2]
			
			return Entry ~= nil and Entry[p1] == true
		end
	end,
	canSeeOperation = function(p1, p2): boolean
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), Map2 (copy)
		if not ShouldShowVoiceDebugRoleViewsModule() then
			return false
		elseif p1 == nil or p2 == nil then
			return false
		else
			local Entry = Map2[p2]
			
			return Entry ~= nil and Entry[p1] == true
		end
	end,
	canSeeOperationSummary = function(p1, p2): boolean
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), Map3 (copy)
		if not ShouldShowVoiceDebugRoleViewsModule() then
			return false
		elseif p1 == nil or p2 == nil then
			return false
		else
			local Entry = Map3[p2]
			
			return Entry ~= nil and Entry[p1] == true
		end
	end,
	filterStatKeys = function(p1, List)
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), Data (copy), allows (copy)
		if not ShouldShowVoiceDebugRoleViewsModule() then
			return {}
		end
		local List1 = {}
		
		for _, Value in List do
			local Enabled = nil
			if ShouldShowVoiceDebugRoleViewsModule() then
				Enabled = allows(Data, p1, Value)
			else
				Enabled = false
			end
			if Enabled then
				table.insert(List1, Value)
			end
		end
		return List1
	end
}