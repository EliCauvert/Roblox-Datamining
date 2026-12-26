-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local _ = require(CurrencyTransfers.Stores.createTransferStore)
local BuildRobuxTransferFlowPayloadModule = require(CurrencyTransfers.Utils.buildRobuxTransferFlowPayload)
local SendRobuxTransferFlowEventModule = require(CurrencyTransfers.Utils.sendRobuxTransferFlowEvent)

return function(p1, p2, List)
	-- upvalues: BuildRobuxTransferFlowPayloadModule (copy), SendRobuxTransferFlowEventModule (copy)
	local RobuxTransferFlowPayloadModule = BuildRobuxTransferFlowPayloadModule(p1, p2)
	
	if List then
		for i, Value in pairs(List) do
			RobuxTransferFlowPayloadModule[i] = Value
		end
	end
	SendRobuxTransferFlowEventModule(RobuxTransferFlowPayloadModule)
end