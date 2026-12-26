-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local InspectFunction = require(script.Parent.Parent.Parent.LuauPolyfill).util.inspect

return function(...)
	-- upvalues: InspectFunction (copy)
	local T = {}
	
	for i = 1, select("#", ...) do
		T[i] = InspectFunction((select(i, ...)))
	end
	print(table.unpack(T))
end