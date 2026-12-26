-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local _ = require(script:FindFirstAncestor("FriendsChat").Parent.React)

return function(p1: number, p2)
	if type(p2) == "number" then
		return p1 + p2 * (1 - p1)
	elseif p2 == nil then
		return p1
	else
		return p2:map(function(Alpha): number
			-- upvalues: p1 (copy)
			return p1 + Alpha * (1 - p1)
		end)
	end
end