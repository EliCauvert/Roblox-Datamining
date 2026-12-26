-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local SuggestionType = require(script.Parent.Types).SuggestionType

return {
	MAX_SUGGESTIONS = 4,
	SUGGESTION_TYPES = {
		SuggestionType.Message,
		SuggestionType.GameCard,
		SuggestionType.StartParty
	}
}