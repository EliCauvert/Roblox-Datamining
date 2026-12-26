-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local _ = require(AppChat.Telemetry.Layers.AppTelemetryLayer)
local ModalTelemetryModule = require(AppChat.Components.ModalTelemetry)

return {
	Events = {
		ModalRendered = ModalTelemetryModule.Events.modalRenderedWithSequence({
			modalSequence = ModalTelemetryModule.Enums.ModalSequence.ConversationOverlay,
			counterFormat = function(p1, _)
				return { modalVariant = p1.modalVariant }
			end
		}),
		ModalAction = ModalTelemetryModule.Events.modalActionWithSequence({
			modalSequence = ModalTelemetryModule.Enums.ModalSequence.ConversationOverlay,
			counterFormat = function(p1, _)
				return { modalVariant = p1.modalVariant, action = p1.action }
			end
		}),
		ModalActionResult = ModalTelemetryModule.Events.modalActionResultWithSequence({
			modalSequence = ModalTelemetryModule.Enums.ModalSequence.ConversationOverlay,
			counterFormat = function(p1, _)
				return {
					modalVariant = p1.modalVariant,
					action = p1.action,
					actionResult = p1.actionResult
				}
			end
		})
	}
}