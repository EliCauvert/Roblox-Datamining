local ShouldShowVoiceDebugRoleViewsModule = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)
local VoiceDebugViewerRoleModule = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugOperationLabelsModule = require(script.Parent.VoiceDebugOperationLabels)
local VoiceDebugRoleConstantsModule = require(script.Parent.VoiceDebugRoleConstants)
local EventName = VoiceDebugRoleConstantsModule.EventName
local OperationType = VoiceDebugRoleConstantsModule.OperationType
local Text = VoiceDebugRoleConstantsModule.Text
local config = {
	[EventName.VoiceSetupFailed] = Text.VoiceSetupFailedLabel,
	[EventName.ReJoinedVoice] = Text.Reconnected,
	[EventName.ReJoinedVoiceV2] = Text.Reconnected,
	[EventName.ClientRetryJoin] = Text.Reconnecting,
	[EventName.ClientRetryJoinWithConfig] = Text.Reconnecting
}
local config1 = {
	[EventName.ClientRetryJoin] = true,
	[EventName.ClientRetryJoinWithConfig] = true
}
local config2 = {
	[EventName.ReJoinedVoice] = true,
	[EventName.ReJoinedVoiceV2] = true,
	[EventName.JoinedVoice] = true,
	[EventName.JoinedVoiceV2] = true,
	[EventName.VoiceSetupFailed] = true
}
local config3 = {
	[EventName.JoinedVoice] = Text.JoinSucceededNote,
	[EventName.JoinedVoiceV2] = Text.JoinSucceededNote,
	[EventName.VoiceChatSubscriptionInitialBatchEmpty] = Text.JoinedHearsNoOneNote,
	[EventName.VoiceMigration] = Text.MigrationNote,
	[EventName.ACSCleanup] = Text.TeardownConfirmedNote
}
local config4 = {
	[OperationType.ClientJoinOperation] = Text.JoinedVoiceLabel,
	[OperationType.ClientLeaveOperation] = Text.LeftVoiceLabel,
	[OperationType.ClientMuteUnmuteOperation] = Text.MicToggledLabel,
	[OperationType.ClientPeerLocalMuteUnmuteOperation] = Text.PeerHearingToggledLabel
}

return {
	getPlayerEventLabels = function()
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), config (copy)
		return if ShouldShowVoiceDebugRoleViewsModule() then config else {}
	end,
	getCreatorEventNotes = function()
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), config3 (copy)
		return if ShouldShowVoiceDebugRoleViewsModule() then config3 else {}
	end,
	getPlayerOperationLabels = function()
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), config4 (copy)
		return if ShouldShowVoiceDebugRoleViewsModule() then config4 else {}
	end,
	labelForEvent = function(Player, p1)
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), VoiceDebugViewerRoleModule (copy), config (copy), VoiceDebugOperationLabelsModule (copy), config3 (copy), Text (copy)
		if not ShouldShowVoiceDebugRoleViewsModule() then
			return ""
		elseif Player == VoiceDebugViewerRoleModule.Player then
			return config[p1] or VoiceDebugOperationLabelsModule.labelForEventName(p1)
		else
			local LabelForEventNameResult = VoiceDebugOperationLabelsModule.labelForEventName(p1)
			local Entry = config3[p1]
			
			return if Entry then LabelForEventNameResult .. Text.CreatorNoteSeparator .. Entry else LabelForEventNameResult
		end
	end,
	labelForOperation = function(Player, p1, p2)
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), VoiceDebugViewerRoleModule (copy), config4 (copy), VoiceDebugOperationLabelsModule (copy), Text (copy)
		return if ShouldShowVoiceDebugRoleViewsModule() then if Player == VoiceDebugViewerRoleModule.Player then config4[p1] or VoiceDebugOperationLabelsModule.labelForOperationType(p1) else VoiceDebugOperationLabelsModule.labelForOperationType(p1) .. Text.OperationStateSeparator .. VoiceDebugOperationLabelsModule.humanizeName(p2:match("::(.+)$") or p2) else ""
	end,
	isReconnecting = function(List): boolean
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), config1 (copy), config2 (copy)
		if not ShouldShowVoiceDebugRoleViewsModule() then
			return false
		end
		for _, value in List do
			if config1[value] then
				return true
			elseif config2[value] then
				return false
			end
		end
		return false
	end
}