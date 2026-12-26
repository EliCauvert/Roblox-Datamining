-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local GetSduiClientPageScopeFunction = require(script:FindFirstAncestor("PromptsServerDrivenUi").Parent.SduiCoreSystem).getSduiClientPageScope

return function(p1, Key)
	-- upvalues: GetSduiClientPageScopeFunction (copy)
	local SduiClientPageScope = GetSduiClientPageScopeFunction(p1)
	local DismissedPromptTypes = SduiClientPageScope.get("dismissedPromptTypes")
	local Copy = if typeof(DismissedPromptTypes) == "table" then table.clone(DismissedPromptTypes) else {}
	Copy[Key] = true
	SduiClientPageScope.set("dismissedPromptTypes", Copy)
end