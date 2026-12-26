-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local StartPurchaseModule = require(script.Parent.Parent.Actions.StartPurchase)

return function(p1, p2)
	-- upvalues: StartPurchaseModule (copy)
	local p3 = p1 or -1
	
	return if p2.type == StartPurchaseModule.name then p2.purchasingStartTime else p3
end