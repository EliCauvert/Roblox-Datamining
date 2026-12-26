-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("CommercePurchaseApp").Parent.React)
local CommercePurchaseErrorModule = require(script.Parent.CommercePurchaseError)
local UseCommercePurchaseErrorPropsModule = require(script.Parent.useCommercePurchaseErrorProps)

return function()
	-- upvalues: UseCommercePurchaseErrorPropsModule (copy), ReactModule (copy), CommercePurchaseErrorModule (copy)
	return ReactModule.createElement(CommercePurchaseErrorModule, (UseCommercePurchaseErrorPropsModule()))
end