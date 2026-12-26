-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("BulkPurchaseApp").Parent.React)
local BulkPurchaseRequestModule = require(script.Parent.BulkPurchaseRequest)
local UseBulkPurchaseRequestPropsModule = require(script.Parent.useBulkPurchaseRequestProps)

return function()
	-- upvalues: UseBulkPurchaseRequestPropsModule (copy), ReactModule (copy), BulkPurchaseRequestModule (copy)
	return ReactModule.createElement(BulkPurchaseRequestModule, (UseBulkPurchaseRequestPropsModule()))
end