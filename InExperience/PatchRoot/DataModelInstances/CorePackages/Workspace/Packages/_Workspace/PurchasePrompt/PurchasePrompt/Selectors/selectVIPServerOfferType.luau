-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SelectProductPriceModule = require(script.Parent.selectProductPrice)
local _ = require(script:FindFirstAncestor("PurchasePrompt").types)

return function(p1): string
	-- upvalues: SelectProductPriceModule (copy)
	return if p1.productInfo.isFreeWithRobloxPlus then "plus_included" elseif SelectProductPriceModule(p1) == 0 then "free" else "paid"
end