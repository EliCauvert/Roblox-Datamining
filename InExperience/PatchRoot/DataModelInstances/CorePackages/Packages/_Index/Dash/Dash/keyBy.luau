-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local CollectModule = require(script.Parent.collect)

return function(p1, Callback)
	-- upvalues: CollectModule (copy)
	return CollectModule(p1, function(p2, p3)
		-- upvalues: Callback (copy)
		return if typeof(Callback) == "function" then Callback(p3, p2) else p3[Callback], p3
	end)
end