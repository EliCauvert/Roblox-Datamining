-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local GetThumbTravelModule = require(script.Parent.getThumbTravel)

return function(p1, p2: number, p3, p4)
	-- upvalues: GetThumbTravelModule (copy)
	local ThumbTravelModule = GetThumbTravelModule(p3, p4)
	
	return if ThumbTravelModule == nil then p1 else math.clamp((p1 - (p2 - 1) * p4) / ThumbTravelModule, 0, 1)
end