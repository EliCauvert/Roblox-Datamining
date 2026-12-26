-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script.Parent.Types)
local OnboardingAccountAge = game:DefineFastInt("OnboardingAccountAge", 28)
local Config = {
	maxTourTips = 4,
	maxOptOutCount = 3,
	learnMoreLabel = "Learn more"
}

if not require(script.Parent.Flags.FFlagWhatsNewSkipTextLengthValidation) then
	Config.textMaxLength = 280
end
return {
	DEFAULT = Config,
	OnboardingAccountAge = OnboardingAccountAge,
	WarningCodes = {
		GATEWAY_COPY_FALLBACK = "W_GATEWAY_COPY_FALLBACK",
		TOUR_TIPS_TRUNCATED = "W_TOUR_TIPS_TRUNCATED"
	},
	ErrorCodes = {
		INVALID_CONSTANTS = "E_INVALID_CONSTANTS",
		SCOPE_KEY_MISMATCH = "E_SCOPE_KEY_MISMATCH",
		UNKNOWN_SCOPE = "E_UNKNOWN_SCOPE",
		TEXT_TOO_LONG = "E_TEXT_TOO_LONG",
		NESTED_MISSING_ACTION = "E_NESTED_MISSING_ACTION",
		UNKNOWN_ACTION_KEY = "E_UNKNOWN_ACTION_KEY",
		DUPLICATE_ENTRY_ID = "E_DUPLICATE_ENTRY_ID",
		EMPTY_ENTRY_LABELS = "E_EMPTY_ENTRY_LABELS",
		MISSING_PUBLISHED_TIME = "E_MISSING_PUBLISHED_TIME",
		MISSING_DISABLED_TIME = "E_MISSING_DISABLED_TIME",
		INVALID_PUBLISHED_TIME = "E_INVALID_PUBLISHED_TIME",
		INVALID_DISABLED_TIME = "E_INVALID_DISABLED_TIME",
		INVALID_SCHEDULE_WINDOW = "E_INVALID_SCHEDULE_WINDOW"
	}
}