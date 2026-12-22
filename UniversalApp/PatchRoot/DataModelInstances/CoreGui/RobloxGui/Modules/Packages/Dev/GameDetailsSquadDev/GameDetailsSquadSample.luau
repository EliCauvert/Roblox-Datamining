local Parent = script:FindFirstAncestor("GameDetailsSquadDev").Parent.Parent
local _ = Parent.GameDetailsSquad
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		items = ConstantGetterModule({
			{ id = "invite", text = "Invite friends" },
			{ id = "manage", text = "Manage squad" },
			{ id = "leave", text = "Leave squad" }
		}),
		onItemActivated = function(_) end
	}
end