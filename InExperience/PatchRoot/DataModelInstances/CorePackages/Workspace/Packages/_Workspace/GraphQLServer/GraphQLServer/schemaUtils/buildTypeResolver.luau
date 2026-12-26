-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("GraphQLServer").Parent
local _ = require(Parent.GraphQL)
local _ = require(Parent.LuauPolyfill)

return function(p1)
	return function(p2, p3, p4, p5)
		-- upvalues: p1 (copy)
		local v1 = p1[p5.name]
		
		if type(v1) == "table" and type(v1.__resolveType) == "function" then
			return v1.__resolveType(p2, p3, p4, p5)
		else
			return p5.name
		end
	end
end