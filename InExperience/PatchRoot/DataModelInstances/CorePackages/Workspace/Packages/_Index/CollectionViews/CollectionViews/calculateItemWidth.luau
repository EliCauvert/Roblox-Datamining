-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ArgCheckModule = require(script:FindFirstAncestor("CollectionViews").Parent.ArgCheck)

return function(p1: number, Scale, Scale1: number, p2, p3: number, p4): number
	-- upvalues: ArgCheckModule (copy)
	if p1 <= 0 then
		return 0
	else
		ArgCheckModule.assert(p1 >= 1)
		
		return (math.max(1, (p2 - (Scale1 * 2 + (p4 or 0)) - Scale * (p1 - 1)) / (p1 + p3)))
	end
end