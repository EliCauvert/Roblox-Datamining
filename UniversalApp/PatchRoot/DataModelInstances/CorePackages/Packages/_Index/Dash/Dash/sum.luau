-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReduceModule = require(script.Parent.reduce)

return function(p1)
	-- upvalues: ReduceModule (copy)
	return ReduceModule(p1, function(p2, p3)
		return p2 + p3
	end, 0)
end