local _ = require(script:FindFirstAncestor("AppChat").Parent.AppChatNetworking)
local ModalConfigurationModule = {
	default = {
		modal_variant = "none",
		modal_layout = {
			id = "",
			seen_record_action = "none",
			dismissed_record_action = "none"
		}
	}
}
local ModalLayout = ModalConfigurationModule.default.modal_layout
ModalConfigurationModule.defaultChatLandingModal = { modal_variant = "none", modal_layout = ModalLayout }
ModalConfigurationModule.defaultConversationTopModal = { modal_variant = "none", modal_layout = ModalLayout }
ModalConfigurationModule.defaultConversationOverlay = { modal_variant = "none", modal_layout = ModalLayout }
ModalConfigurationModule.defaultConversationBottomModal = { modal_variant = "none", modal_layout = ModalLayout }
ModalConfigurationModule.defaultPendingStateModal = { modal_variant = "none", modal_layout = ModalLayout }

return ModalConfigurationModule