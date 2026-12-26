-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("BulkPurchaseApp").Parent.React)
local BulkPurchaseSuccessModule = require(script.Parent.BulkPurchaseSuccess)
local UseBulkPurchaseSuccessPropsModule = require(script.Parent.useBulkPurchaseSuccessProps)

return function()
	-- upvalues: UseBulkPurchaseSuccessPropsModule (copy), ReactModule (copy), BulkPurchaseSuccessModule (copy)
	return ReactModule.createElement(BulkPurchaseSuccessModule, (UseBulkPurchaseSuccessPropsModule()))
end