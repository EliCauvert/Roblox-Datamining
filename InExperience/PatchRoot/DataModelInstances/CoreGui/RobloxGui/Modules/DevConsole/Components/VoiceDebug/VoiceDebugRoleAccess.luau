local ShouldShowVoiceDebugRoleViewsModule = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)
local VoiceDebugViewerRoleModule = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugRoleConstantsModule = require(script.Parent.VoiceDebugRoleConstants)
local EventName = VoiceDebugRoleConstantsModule.EventName
local OperationType = VoiceDebugRoleConstantsModule.OperationType
local config = {
	[VoiceDebugViewerRoleModule.Player] = true,
	[VoiceDebugViewerRoleModule.Creator] = true
}
local IncomingBitrateKbps = { [VoiceDebugViewerRoleModule.Creator] = true }
local config1 = {
	rttMs = IncomingBitrateKbps,
	incomingStreams = IncomingBitrateKbps,
	outgoingStreams = IncomingBitrateKbps,
	incomingJitterMs = IncomingBitrateKbps,
	outgoingJitterMs = IncomingBitrateKbps,
	incomingPackets = IncomingBitrateKbps,
	outgoingPackets = IncomingBitrateKbps,
	incomingPacketsLost = IncomingBitrateKbps,
	outgoingPacketsLost = IncomingBitrateKbps,
	incomingPacketsDiscarded = IncomingBitrateKbps,
	outgoingPacketsDiscarded = IncomingBitrateKbps,
	jitterBufferDelayMs = IncomingBitrateKbps,
	incomingBitrateKbps = IncomingBitrateKbps,
	outgoingBitrateKbps = IncomingBitrateKbps,
	outgoingCodec = IncomingBitrateKbps,
	incomingLossPercent = IncomingBitrateKbps,
	outgoingLossPercent = IncomingBitrateKbps
}
local config2 = {
	[EventName.VoiceSetupFailed] = config,
	[EventName.ReJoinedVoice] = config,
	[EventName.ReJoinedVoiceV2] = config,
	[EventName.ClientRetryJoin] = config,
	[EventName.ClientRetryJoinWithConfig] = config,
	[EventName.JoinedVoice] = IncomingBitrateKbps,
	[EventName.JoinedVoiceV2] = IncomingBitrateKbps,
	[EventName.VoiceChatSubscriptionInitialBatchEmpty] = IncomingBitrateKbps,
	[EventName.VoiceMigration] = IncomingBitrateKbps,
	[EventName.ACSCleanup] = IncomingBitrateKbps,
	[EventName.VoiceChatPlayerMuteStatusChangedEvent] = IncomingBitrateKbps,
	[EventName.VoiceChatPlayerMuteStateChangedClientToServer] = IncomingBitrateKbps,
	[EventName.VoiceChatPlayerMuteStateChangedServerToClient] = IncomingBitrateKbps
}
local config3 = {
	[OperationType.ClientJoinOperation] = config,
	[OperationType.ClientLeaveOperation] = config,
	[OperationType.ClientMuteUnmuteOperation] = config,
	[OperationType.ClientPeerLocalMuteUnmuteOperation] = config,
	[OperationType.ConnectOperation] = IncomingBitrateKbps
}
local config4 = {
	[OperationType.ClientLeaveOperation] = IncomingBitrateKbps,
	[OperationType.ClientCullingOperation] = IncomingBitrateKbps
}
local list = {
	OperationType.ClientLeaveOperation,
	OperationType.ClientCullingOperation
}

local function _(p1, p2, p3): boolean
	if p2 == nil or p3 == nil then
		return false
	else
		local v1 = p1[p3]
		
		return v1 ~= nil and v1[p2] == true
	end
end

return {
	getStatFields = function()
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), config1 (copy)
		return if ShouldShowVoiceDebugRoleViewsModule() then config1 else {}
	end,
	getEventNames = function()
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), config2 (copy)
		return if ShouldShowVoiceDebugRoleViewsModule() then config2 else {}
	end,
	getOperationTypes = function()
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), config3 (copy)
		return if ShouldShowVoiceDebugRoleViewsModule() then config3 else {}
	end,
	getSummarizedOperationTypes = function()
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), config4 (copy)
		return if ShouldShowVoiceDebugRoleViewsModule() then config4 else {}
	end,
	getSummarizedOperationOrder = function()
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), list (copy)
		return if ShouldShowVoiceDebugRoleViewsModule() then list else {}
	end,
	canSeeStat = function(p1, p2): boolean
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), config1 (copy)
		if not ShouldShowVoiceDebugRoleViewsModule() then
			return false
		elseif p1 == nil or p2 == nil then
			return false
		else
			local Entry = config1[p2]
			
			return Entry ~= nil and Entry[p1] == true
		end
	end,
	canSeeEvent = function(p1, p2): boolean
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), config2 (copy)
		if not ShouldShowVoiceDebugRoleViewsModule() then
			return false
		elseif p1 == nil or p2 == nil then
			return false
		else
			local Entry = config2[p2]
			
			return Entry ~= nil and Entry[p1] == true
		end
	end,
	canSeeOperation = function(p1, p2): boolean
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), config3 (copy)
		if not ShouldShowVoiceDebugRoleViewsModule() then
			return false
		elseif p1 == nil or p2 == nil then
			return false
		else
			local Entry = config3[p2]
			
			return Entry ~= nil and Entry[p1] == true
		end
	end,
	canSeeOperationSummary = function(p1, p2): boolean
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), config4 (copy)
		if not ShouldShowVoiceDebugRoleViewsModule() then
			return false
		elseif p1 == nil or p2 == nil then
			return false
		else
			local Entry = config4[p2]
			
			return Entry ~= nil and Entry[p1] == true
		end
	end,
	filterStatKeys = function(p1, List)
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), config1 (copy)
		if not ShouldShowVoiceDebugRoleViewsModule() then
			return {}
		end
		local List1 = {}
		
		for _, value in List do
			local Flag = nil
			if ShouldShowVoiceDebugRoleViewsModule() then
				if p1 == nil or value == nil then
					Flag = false
				else
					local Entry = config1[value]
					Flag = Entry ~= nil and Entry[p1] == true
				end
			else
				Flag = false
			end
			if Flag then
				table.insert(List1, value)
			end
		end
		return List1
	end
}