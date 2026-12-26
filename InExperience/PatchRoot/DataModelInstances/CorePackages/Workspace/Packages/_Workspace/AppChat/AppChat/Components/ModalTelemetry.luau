-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local _ = require(AppChat.types)
local Parent = AppChat.Parent
local _ = require(Parent.SocialLuaAnalytics)
local _ = require(Parent.AppChatNetworking)
local TelemetryModule = require(AppChat.Telemetry.Telemetry)
local DefaultTelemetryEventsModule = require(AppChat.Telemetry.DefaultTelemetryEvents)
local NamedCounterConfigurationAndFormatFunction = DefaultTelemetryEventsModule.namedCounterConfigurationAndFormat
local EventIngestWithFormatFunctionFunction = DefaultTelemetryEventsModule.eventIngestWithFormatFunction
local CryoModule = require(Parent.Cryo)

local function eventIngestWithModalFormatFunction(Callback, ModalSequence)
	-- upvalues: CryoModule (copy), EventIngestWithFormatFunctionFunction (copy)
	return EventIngestWithFormatFunctionFunction(function(p1, p2)
		-- upvalues: Callback (copy), CryoModule (upval), ModalSequence (copy)
		return CryoModule.Dictionary.join({ modalSequence = ModalSequence }, (Callback(p1, p2)))
	end)
end

return {
	Events = {
		modalRenderedWithSequence = function(p1)
			-- upvalues: NamedCounterConfigurationAndFormatFunction (copy), eventIngestWithModalFormatFunction (copy), TelemetryModule (copy)
			local BackendsList = {}
			local CounterFormat = p1.counterFormat
			local EventStreamFormat = p1.eventStreamFormat
			
			if CounterFormat then
				table.insert(BackendsList, NamedCounterConfigurationAndFormatFunction(`AppChat.Modal.{p1.modalSequence}.Rendered`, CounterFormat))
			end
			if EventStreamFormat then
				table.insert(BackendsList, eventIngestWithModalFormatFunction(EventStreamFormat, p1.modalSequence))
			end
			return (TelemetryModule.new({
				name = "appChatModalRendered",
				description = "",
				lastUpdated = { 2025, 9, 8 },
				backendsList = BackendsList
			}))
		end,
		modalActionWithSequence = function(p1)
			-- upvalues: NamedCounterConfigurationAndFormatFunction (copy), eventIngestWithModalFormatFunction (copy), TelemetryModule (copy)
			local BackendsList = {}
			local CounterFormat = p1.counterFormat
			local EventStreamFormat = p1.eventStreamFormat
			
			if CounterFormat then
				table.insert(BackendsList, NamedCounterConfigurationAndFormatFunction(`AppChat.Modal.{p1.modalSequence}.Action`, CounterFormat))
			end
			if EventStreamFormat then
				table.insert(BackendsList, eventIngestWithModalFormatFunction(EventStreamFormat, p1.modalSequence))
			end
			return (TelemetryModule.new({
				name = "appChatModalAction",
				description = "",
				lastUpdated = { 2025, 9, 8 },
				backendsList = BackendsList
			}))
		end,
		modalActionResultWithSequence = function(p1)
			-- upvalues: NamedCounterConfigurationAndFormatFunction (copy), eventIngestWithModalFormatFunction (copy), TelemetryModule (copy)
			local BackendsList = {}
			local CounterFormat = p1.counterFormat
			local EventStreamFormat = p1.eventStreamFormat
			
			if CounterFormat then
				table.insert(BackendsList, NamedCounterConfigurationAndFormatFunction(`AppChat.Modal.{p1.modalSequence}.ActionResult`, CounterFormat))
			end
			if EventStreamFormat then
				table.insert(BackendsList, eventIngestWithModalFormatFunction(EventStreamFormat, p1.modalSequence))
			end
			return (TelemetryModule.new({
				name = "appChatModalActionResult",
				description = "",
				lastUpdated = { 2025, 9, 8 },
				backendsList = BackendsList
			}))
		end
	},
	Enums = {
		ModalActions = {
			PrimaryCta = "primaryCta",
			SecondaryCta = "secondaryCta",
			Dismiss = "dismiss",
			InlineCta = "inlineCta"
		},
		ModalActionResults = { Success = "success", Failure = "failure" },
		ModalSequence = {
			ChatLandingModal = "ChatLandingModal",
			ConversationOverlay = "ConversationOverlay",
			ConversationTopModal = "ConversationTopModal",
			ConversationListOverlay = "ConversationListOverlay"
		}
	}
}