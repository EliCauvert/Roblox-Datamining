-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ArgCheckModule = require(script:FindFirstAncestor("CollectionViews").Parent.ArgCheck)

return function(p1: number, p2, Scale, Scale1: number)
	-- upvalues: ArgCheckModule (copy)
	if p1 < 2 then
		return 0
	else
		ArgCheckModule.assert(p1 >= 2)
		local NewScale = p1 * Scale + (p1 - 1) * p2 + Scale1 * 2
		
		return if NewScale > 0 then p2 / NewScale else 0
	end
end