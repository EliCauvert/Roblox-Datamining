-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local NetworkModule = require(PurchasePrompt.Services.Network)
local ThunkModule = require(PurchasePrompt.Thunk)
local GenerateVIPServerLinkModule = require(PurchasePrompt.Network.generateVIPServerLink)
local List = { NetworkModule }

return function()
	-- upvalues: ThunkModule (copy), List (copy), GenerateVIPServerLinkModule (copy), NetworkModule (copy)
	return ThunkModule.new(script.Name, List, function(p1, p2)
		-- upvalues: GenerateVIPServerLinkModule (upval), NetworkModule (upval)
		return GenerateVIPServerLinkModule(p2[NetworkModule], p1:getState().promptRequest.vipServerId)
	end)
end