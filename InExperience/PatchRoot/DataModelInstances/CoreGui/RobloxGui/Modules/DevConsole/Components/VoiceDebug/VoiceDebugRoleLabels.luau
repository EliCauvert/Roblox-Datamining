-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local ShouldShowVoiceDebugRoleViewsModule = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)
local VoiceDebugViewerRoleModule = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugOperationLabelsModule = require(script.Parent.VoiceDebugOperationLabels)
local VoiceDebugRoleConstantsModule = require(script.Parent.VoiceDebugRoleConstants)
local EventName = VoiceDebugRoleConstantsModule.EventName
local OperationType = VoiceDebugRoleConstantsModule.OperationType
local Text = VoiceDebugRoleConstantsModule.Text
local Map = {
	[EventName.VoiceSetupFailed] = Text.VoiceSetupFailedLabel,
	[EventName.ReJoinedVoice] = Text.Reconnected,
	[EventName.ReJoinedVoiceV2] = Text.Reconnected,
	[EventName.ClientRetryJoin] = Text.Reconnecting,
	[EventName.ClientRetryJoinWithConfig] = Text.Reconnecting
}
local Set = {
	[EventName.ClientRetryJoin] = true,
	[EventName.ClientRetryJoinWithConfig] = true
}
local Set1 = {
	[EventName.ReJoinedVoice] = true,
	[EventName.ReJoinedVoiceV2] = true,
	[EventName.JoinedVoice] = true,
	[EventName.JoinedVoiceV2] = true,
	[EventName.VoiceSetupFailed] = true
}
local Map1 = {
	[EventName.JoinedVoice] = Text.JoinSucceededNote,
	[EventName.JoinedVoiceV2] = Text.JoinSucceededNote,
	[EventName.VoiceChatSubscriptionInitialBatchEmpty] = Text.JoinedHearsNoOneNote,
	[EventName.VoiceMigration] = Text.MigrationNote,
	[EventName.ACSCleanup] = Text.TeardownConfirmedNote
}
local Map2 = {
	[OperationType.ClientJoinOperation] = Text.JoinedVoiceLabel,
	[OperationType.ClientLeaveOperation] = Text.LeftVoiceLabel,
	[OperationType.ClientMuteUnmuteOperation] = Text.MicToggledLabel,
	[OperationType.ClientPeerLocalMuteUnmuteOperation] = Text.PeerHearingToggledLabel
}

return {
	getPlayerEventLabels = function()
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), Map (copy)
		return if ShouldShowVoiceDebugRoleViewsModule() then Map else {}
	end,
	getCreatorEventNotes = function()
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), Map1 (copy)
		return if ShouldShowVoiceDebugRoleViewsModule() then Map1 else {}
	end,
	getPlayerOperationLabels = function()
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), Map2 (copy)
		return if ShouldShowVoiceDebugRoleViewsModule() then Map2 else {}
	end,
	labelForEvent = function(Player, p1)
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), VoiceDebugViewerRoleModule (copy), Map (copy), VoiceDebugOperationLabelsModule (copy), Map1 (copy), Text (copy)
		if not ShouldShowVoiceDebugRoleViewsModule() then
			return ""
		elseif Player == VoiceDebugViewerRoleModule.Player then
			return Map[p1] or VoiceDebugOperationLabelsModule.labelForEventName(p1)
		else
			local LabelForEventNameResult = VoiceDebugOperationLabelsModule.labelForEventName(p1)
			local Entry = Map1[p1]
			
			return if Entry then LabelForEventNameResult .. Text.CreatorNoteSeparator .. Entry else LabelForEventNameResult
		end
	end,
	labelForOperation = function(Player, p1, p2)
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), VoiceDebugViewerRoleModule (copy), Map2 (copy), VoiceDebugOperationLabelsModule (copy), Text (copy)
		if not ShouldShowVoiceDebugRoleViewsModule() then
			return ""
		elseif Player == VoiceDebugViewerRoleModule.Player then
			return Map2[p1] or VoiceDebugOperationLabelsModule.labelForOperationType(p1)
		else
			local v1 = p2:match("::(.+)$") or p2
			
			return VoiceDebugOperationLabelsModule.labelForOperationType(p1) .. Text.OperationStateSeparator .. VoiceDebugOperationLabelsModule.humanizeName(v1)
		end
	end,
	isReconnecting = function(List): boolean
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), Set (copy), Set1 (copy)
		if not ShouldShowVoiceDebugRoleViewsModule() then
			return false
		end
		for _, Value in List do
			if Set[Value] then
				return true
			elseif Set1[Value] then
				return false
			end
		end
		return false
	end
}