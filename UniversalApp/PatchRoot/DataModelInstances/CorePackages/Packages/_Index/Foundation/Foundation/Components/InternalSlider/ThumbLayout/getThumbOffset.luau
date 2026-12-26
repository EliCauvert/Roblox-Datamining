-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local GetThumbTravelModule = require(script.Parent.getThumbTravel)

return function(Scale, p1: number, p2: number, p3, p4)
	-- upvalues: GetThumbTravelModule (copy)
	return if GetThumbTravelModule(p2, p3, p4) == nil then 0 elseif p4 then (p1 - 0.5 - Scale * p2) * p3 else (p1 - 1 - Scale * (p2 - 1)) * p3
end