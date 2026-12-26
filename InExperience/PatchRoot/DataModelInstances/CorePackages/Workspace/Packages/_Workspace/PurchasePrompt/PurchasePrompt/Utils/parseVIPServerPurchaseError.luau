-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local PurchaseErrorModule = require(script:FindFirstAncestor("PurchasePrompt").Enums.PurchaseError)
local Map = {
	[30] = PurchaseErrorModule.VIPServerTooManyFreeServersOnGame,
	[31] = PurchaseErrorModule.VIPServerTooManyTotalActiveFreeServers
}

return function(p1)
	-- upvalues: Map (copy)
	local Errors = if type(p1) == "table" then p1.errors else nil
	local Code = Errors and (Errors[1] and Errors[1].code)
	
	return Code and Map[Code] or p1
end