-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local T = {}

return function(Vector, p1): string
	-- upvalues: T (copy)
	local p2 = p1 or 2
	
	if not T[p2] then
		local Formatted = string.format("%%.%df", p2)
		T[p2] = string.format("%s, %s, %s", Formatted, Formatted, Formatted)
	end
	return string.format(T[p2], Vector.X, Vector.Y, Vector.Z)
end