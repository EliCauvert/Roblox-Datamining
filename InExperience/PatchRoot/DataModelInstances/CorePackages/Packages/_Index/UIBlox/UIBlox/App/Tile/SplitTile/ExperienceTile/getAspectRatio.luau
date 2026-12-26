-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local AspectRatioModeModule = require(script.Parent.Enum.AspectRatioMode)
local Map = {
	[AspectRatioModeModule.Wide] = 0.5625,
	[AspectRatioModeModule.Square] = 1
}

return function(p1)
	-- upvalues: Map (copy)
	local Entry = Map[p1]
	
	if not Entry then
		error("Unkown aspect ratio " .. tostring(p1))
	end
	return Entry
end