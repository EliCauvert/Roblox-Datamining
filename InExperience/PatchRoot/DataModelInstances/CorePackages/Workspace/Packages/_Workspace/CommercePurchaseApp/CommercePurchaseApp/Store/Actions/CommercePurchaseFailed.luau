-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local CommercePurchaseApp = script:FindFirstAncestor("CommercePurchaseApp")
local RoduxModule = require(CommercePurchaseApp.Parent.Rodux)
local _ = require(CommercePurchaseApp.Enums.ErrorCodeEnum)

return RoduxModule.makeActionCreator("CommercePurchaseFailed", function(ErrorCode)
	return { errorCode = ErrorCode }
end)