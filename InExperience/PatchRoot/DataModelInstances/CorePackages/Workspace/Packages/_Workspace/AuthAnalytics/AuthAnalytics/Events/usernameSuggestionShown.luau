-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local CheckAndSendEventModule = require(script.Parent.Parent.Utils.checkAndSendEvent)

return function(p1, State, List, Field)
	-- upvalues: CheckAndSendEventModule (copy)
	assert(type(List) == "table", "Expected suggestions to be a table")
	CheckAndSendEventModule(p1, "usernameSuggestionShown", {
		state = State,
		suggestions = `[{table.concat(List, ",")}]`,
		field = Field
	})
end