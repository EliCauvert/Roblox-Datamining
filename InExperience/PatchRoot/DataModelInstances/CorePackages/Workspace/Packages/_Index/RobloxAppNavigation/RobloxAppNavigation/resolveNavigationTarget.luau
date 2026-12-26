-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local function resolveNavigationTarget(Action)
	-- upvalues: resolveNavigationTarget (copy)
	if type(Action) ~= "table" then
		return nil
	elseif type(Action.action) == "table" and Action.action.routeName then
		return Action.action.routeName
	elseif Action.routeName then
		return Action.routeName
	elseif type(Action.actions) == "table" and Action.index then
		return resolveNavigationTarget(Action.actions[Action.index])
	else
		return nil
	end
end

return resolveNavigationTarget