-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local ThunkModule = require(PurchasePrompt.Thunk)
local DispatchPurchaseForProductPayloadModule = require(PurchasePrompt.Utils.dispatchPurchaseForProductPayload)
local T = {}

return function()
	-- upvalues: ThunkModule (copy), T (copy), DispatchPurchaseForProductPayloadModule (copy)
	return ThunkModule.new(script.Name, T, function(p1, _)
		-- upvalues: DispatchPurchaseForProductPayloadModule (upval)
		DispatchPurchaseForProductPayloadModule(function(p2)
			-- upvalues: p1 (copy)
			p1:dispatch(p2)
		end, p1:getState().productPayload, nil, true)
	end)
end