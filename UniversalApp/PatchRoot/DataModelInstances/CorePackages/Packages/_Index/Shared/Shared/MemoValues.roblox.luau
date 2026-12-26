-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local T = {}

return {
	pack = function(...)
		-- upvalues: T (copy)
		if select("#", ...) == 1 then
			return (...)
		else
			return (setmetatable(table.pack(...), T))
		end
	end,
	unpack = function(p1)
		-- upvalues: T (copy)
		if type(p1) == "table" and rawequal(getmetatable(p1), T) then
			return table.unpack(p1, 1, p1.n)
		else
			return p1
		end
	end
}