local Markdown = script:FindFirstAncestor("Markdown")
local DashModule = require(Markdown.Parent.Dash)
local _ = require(Markdown.Types)
local InteractionsModule = require(script.Parent.interactions)

return function(p1, p2)
	-- upvalues: DashModule (copy), InteractionsModule (copy)
	return DashModule.joinDeep(p1, InteractionsModule.syncLink(p2))
end