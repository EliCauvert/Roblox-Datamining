-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script:FindFirstAncestor("AppChat").Parent.AppChatNetworking)
local Module = {
	default = {
		modal_variant = "none",
		modal_layout = {
			id = "",
			seen_record_action = "none",
			dismissed_record_action = "none"
		}
	}
}
local ModalLayout = Module.default.modal_layout
Module.defaultChatLandingModal = { modal_variant = "none", modal_layout = ModalLayout }
Module.defaultConversationTopModal = { modal_variant = "none", modal_layout = ModalLayout }
Module.defaultConversationOverlay = { modal_variant = "none", modal_layout = ModalLayout }
Module.defaultConversationBottomModal = { modal_variant = "none", modal_layout = ModalLayout }
Module.defaultPendingStateModal = { modal_variant = "none", modal_layout = ModalLayout }

return Module