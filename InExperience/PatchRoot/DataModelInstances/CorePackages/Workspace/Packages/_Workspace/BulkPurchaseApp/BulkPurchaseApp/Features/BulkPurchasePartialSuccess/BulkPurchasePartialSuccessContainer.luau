-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("BulkPurchaseApp").Parent.React)
local BulkPurchasePartialSuccessModule = require(script.Parent.BulkPurchasePartialSuccess)
local UseBulkPurchasePartialSuccessPropsModule = require(script.Parent.useBulkPurchasePartialSuccessProps)

return function()
	-- upvalues: UseBulkPurchasePartialSuccessPropsModule (copy), ReactModule (copy), BulkPurchasePartialSuccessModule (copy)
	return ReactModule.createElement(BulkPurchasePartialSuccessModule, (UseBulkPurchasePartialSuccessPropsModule()))
end