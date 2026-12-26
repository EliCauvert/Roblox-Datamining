-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local TelemetryModule = require(AppChat.Telemetry.Telemetry)
local _ = require(AppChat.Telemetry.Layers.ChatDetailsTelemetryLayer)
local _ = require(AppChat.Telemetry.Layers.ChatDialogTelemetryLayer)
local _ = require(Parent.SocialLuaAnalytics)
local DefaultTelemetryEventsModule = require(AppChat.Telemetry.DefaultTelemetryEvents)
local NamedCounterConfigurationNoEmittedInfoFunction = DefaultTelemetryEventsModule.namedCounterConfigurationNoEmittedInfo
local EventIngestNoEmittedInfo = DefaultTelemetryEventsModule.EVENT_INGEST_NO_EMITTED_INFO
local NamedCounterConfigurationNoEmittedInfoFunction1 = DefaultTelemetryEventsModule.namedCounterConfigurationNoEmittedInfo
local EventIngestNoEmittedInfo1 = DefaultTelemetryEventsModule.EVENT_INGEST_NO_EMITTED_INFO

return {
	ScreenRendered = TelemetryModule.new({
		name = "chatDetailsRendered",
		description = "",
		lastUpdated = { 2026, 1, 27 },
		backendsList = {
			DefaultTelemetryEventsModule.eventIngestWithFormatFunction(function(p1)
				return { isGroupConversation = p1.isGroupConversation }
			end),
			DefaultTelemetryEventsModule.namedCounterConfigurationAndFormat("AppChat.ChatDetails.Rendered", function(p1)
				return { isGroupConversation = p1.isGroupConversation }
			end)
		}
	}),
	ChatDetailsLeaveGroupBtnClicked = TelemetryModule.new({
		name = "chatDetailsLeaveGroupBtnClicked",
		description = "",
		lastUpdated = { 2025, 7, 14 },
		backendsList = {
			NamedCounterConfigurationNoEmittedInfoFunction("AppChat.ChatDetails.Button.LeaveGroup"),
			EventIngestNoEmittedInfo
		}
	}),
	ChatDetailsCreateUnfilteredChatCellClicked = TelemetryModule.new({
		name = "chatDetailsCreateUnfilteredChatCellClicked",
		description = "",
		lastUpdated = { 2025, 7, 14 },
		backendsList = {
			NamedCounterConfigurationNoEmittedInfoFunction("AppChat.ChatDetails.Button.CreateUnfilteredChat"),
			EventIngestNoEmittedInfo
		}
	}),
	ChatDetailsCreateUnfilteredChatCellRendered = TelemetryModule.new({
		name = "chatDetailsCreateUnfilteredChatCellRendered",
		description = "",
		lastUpdated = { 2025, 7, 14 },
		backendsList = {
			NamedCounterConfigurationNoEmittedInfoFunction("AppChat.ChatDetails.CreateUnfilteredChatCell.Rendered"),
			EventIngestNoEmittedInfo
		}
	}),
	ChatDetailsAddFriendsBtnClicked = TelemetryModule.new({
		name = "chatDetailsAddFriendsBtnClicked",
		description = "",
		lastUpdated = { 2025, 7, 14 },
		backendsList = {
			NamedCounterConfigurationNoEmittedInfoFunction("AppChat.ChatDetails.Button.AddFriends"),
			EventIngestNoEmittedInfo
		}
	}),
	LeaveGroupDialogRendered = TelemetryModule.new({
		name = "chatDetailsLeaveGroupDialogRendered",
		description = "",
		lastUpdated = { 2025, 7, 14 },
		backendsList = {
			NamedCounterConfigurationNoEmittedInfoFunction1("AppChat.Dialog.LeaveGroup.Rendered"),
			EventIngestNoEmittedInfo1
		}
	}),
	LeaveGroupDialogLeaveClicked = TelemetryModule.new({
		name = "chatDetailsLeaveGroupDialogLeaveClicked",
		description = "",
		lastUpdated = { 2025, 7, 14 },
		backendsList = {
			NamedCounterConfigurationNoEmittedInfoFunction1("AppChat.Dialog.LeaveGroup.Button.Leave"),
			EventIngestNoEmittedInfo1
		}
	}),
	LeaveGroupDialogStayClicked = TelemetryModule.new({
		name = "chatDetailsLeaveGroupDialogStayClicked",
		description = "",
		lastUpdated = { 2025, 7, 14 },
		backendsList = {
			NamedCounterConfigurationNoEmittedInfoFunction1("AppChat.Dialog.LeaveGroup.Button.Stay"),
			EventIngestNoEmittedInfo1
		}
	}),
	ParticipantDialogReportUserClicked = TelemetryModule.new({
		name = "chatDetailsReportUserClicked",
		description = "",
		lastUpdated = { 2025, 7, 14 },
		backendsList = {
			NamedCounterConfigurationNoEmittedInfoFunction1("AppChat.Dialog.ParticipantDetails.Button.ReportUser"),
			EventIngestNoEmittedInfo1
		}
	}),
	ParticipantDialogChatClicked = TelemetryModule.new({
		name = "chatDetailsParticipantDialogChatClicked",
		description = "",
		lastUpdated = { 2026, 4, 2 },
		backendsList = {
			NamedCounterConfigurationNoEmittedInfoFunction1("AppChat.Dialog.ParticipantDetails.Button.Chat"),
			EventIngestNoEmittedInfo1
		}
	})
}