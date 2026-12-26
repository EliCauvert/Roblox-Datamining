-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local _ = require(script:FindFirstAncestor("GameJoinCard").Parent.DataHydration)

return function(p1, Type): boolean
	if p1 == nil or p1.actions == nil then
		return false
	end
	for _, Action in p1.actions do
		if Action.type == Type then
			return true
		end
	end
	return false
end