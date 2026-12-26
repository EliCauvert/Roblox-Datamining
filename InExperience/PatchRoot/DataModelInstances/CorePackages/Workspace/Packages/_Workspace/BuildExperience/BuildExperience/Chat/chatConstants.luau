-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local FFlagBuildAdUpsellModule = require(BuildExperience.Flags.FFlagBuildAdUpsell)

return {
	CAS_RPC_TIMEOUT_SECONDS = 30,
	THINKING_GRADIENT_ANIMATION_SPEED = 1.4,
	THINKING_GRADIENT_OFFSET = 3,
	BOTTOM_SCROLL_THRESHOLD = 24,
	MAX_IMAGE_ATTACHMENTS = 2,
	BUILD_CHAT_PAGE_TITLE = LocalizationStringsModule.CHAT_BUILD_CHAT_PAGE_TITLE,
	ASSISTANT_LOADING_TEXT = LocalizationStringsModule.CHAT_ASSISTANT_LOADING,
	ASSISTANT_STILL_WORKING_TEXT = LocalizationStringsModule.CHAT_ASSISTANT_STILL_WORKING,
	ASSISTANT_STATUS_SWAP_INTERVAL_SECONDS = game:DefineFastInt("BuildExperienceAssistantStatusSwapIntervalSeconds", 10),
	ASSISTANT_THINKING_DURATION_SUFFIX_DELAY_SECONDS = game:DefineFastInt("BuildExperienceAssistantThinkingDurationSuffixDelaySeconds", 10),
	PROMPT_STALL_SECONDS = game:DefineFastInt("BuildExperiencePromptStallSeconds", 20),
	MESSAGE_LAYOUT_ORDER_STRIDE = if FFlagBuildAdUpsellModule then 10 else 1,
	PUBLISH_PLACE_TOOL_IDENTIFIERS = { "studio_save_and_publish", "cas_save_and_publish" }
}