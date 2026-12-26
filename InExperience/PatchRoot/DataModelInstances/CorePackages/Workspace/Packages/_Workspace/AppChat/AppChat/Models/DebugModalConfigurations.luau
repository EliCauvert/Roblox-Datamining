-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local AppChatNetworkingModule = require(script:FindFirstAncestor("AppChat").Parent.AppChatNetworking)

return {
	chatLandingAgeVerifiedTimedModal = function()
		-- upvalues: AppChatNetworkingModule (copy)
		return {
			modal_variant = AppChatNetworkingModule.Constants.ChatLandingModalVariant.ChatLandingAgeVerifiedCommsTimedModal,
			modal_layout = {
				id = "asdf",
				dismissible = true,
				seen_record_action = "none",
				dismiss_record_action = "none",
				dismissed_record_action = "none",
				header = {
					text = "FAE Title",
					additional_content = {
						{
							text = "14 days left",
							type = AppChatNetworkingModule.Constants.ModalContentType.Countdown
						}
					}
				},
				body = {
					text = "FAE debug Body",
					additional_content = {
						{
							text = "Learn more",
							type = AppChatNetworkingModule.Constants.ModalContentType.Link
						}
					}
				},
				buttons = {
					{ text = "Continue", action = { type = "open_fae_upsell" } },
					{
						text = "View Details",
						action = { type = "open_fae_view_details" }
					}
				}
			}
		}
	end,
	faeUpsell = function()
		-- upvalues: AppChatNetworkingModule (copy)
		return {
			modal_variant = AppChatNetworkingModule.Constants.ChatLandingModalVariant.AgeAssuranceUpsell,
			modal_layout = {
				id = "asdf",
				seen_record_action = "none",
				dismiss_record_action = "none",
				dismissed_record_action = "none",
				label = { text = "New" },
				header = { text = "FAE Title" },
				body = {
					text = "FAE debug Body",
					additional_content = {
						{
							text = "Learn more",
							type = AppChatNetworkingModule.Constants.ModalContentType.Link
						}
					}
				},
				buttons = { { text = "Continue" } }
			}
		}
	end,
	conversationOverlay = function(Modal_variant)
		return {
			modal_variant = Modal_variant,
			modal_layout = {
				id = "asdf",
				seen_record_action = "none",
				dismiss_record_action = "none",
				dismissed_record_action = "none"
			}
		}
	end,
	conversationTopModal = function(Modal_variant)
		return {
			modal_variant = Modal_variant,
			modal_layout = {
				id = "",
				seen_record_action = "none",
				dismiss_record_action = "none",
				dismissed_record_action = "none",
				body = { text = "Add Trusted Connection" },
				buttons = { { text = "Add" } }
			}
		}
	end
}