-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ArgCheckModule = require(script:FindFirstAncestor("DiscoveryAnalytics").Parent.ArgCheck)
local LuaAppJoinGameFailureInfluxHundredthsPercentage = game:DefineFastInt("LuaAppJoinGameFailureInfluxHundredthsPercentage", 0)

return function(p1, p2, p3)
	-- upvalues: ArgCheckModule (copy), LuaAppJoinGameFailureInfluxHundredthsPercentage (copy)
	local p4 = p3 or {}
	ArgCheckModule.isType(p2, "string", "documentName")
	p1:reportSeries(p2, p4, LuaAppJoinGameFailureInfluxHundredthsPercentage)
end