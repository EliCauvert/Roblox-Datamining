-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local DebugFlagsModule = require(script:FindFirstAncestor("ViewRecycler").Internal.DebugFlags)

return function(p1)
	-- upvalues: DebugFlagsModule (copy)
	return function(Callback: string, ...)
		-- upvalues: DebugFlagsModule (upval), p1 (copy)
		if not DebugFlagsModule.shouldLog then return end
		if typeof(Callback) == "string" then
			print(`[{p1}] {string.format(Callback, ...)}`)
		else
			print(`[{p1}]`, Callback(...))
		end
	end
end