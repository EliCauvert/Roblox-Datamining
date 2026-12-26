-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local NetworkModule = require(PurchasePrompt.Services.Network)
local ThunkModule = require(PurchasePrompt.Thunk)
local SearchUsersModule = require(PurchasePrompt.Network.searchUsers)
local List = { NetworkModule }

return function(p1)
	-- upvalues: ThunkModule (copy), List (copy), SearchUsersModule (copy), NetworkModule (copy)
	return ThunkModule.new(script.Name, List, function(_, p2)
		-- upvalues: SearchUsersModule (upval), NetworkModule (upval), p1 (copy)
		return SearchUsersModule(p2[NetworkModule], p1)
	end)
end