-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local RobuxUpsellModule = require(script.Parent.Parent.Models.RobuxUpsell)
local Module = {
	new = function(Products)
		return { products = Products }
	end
}

function Module.fromJson(p1)
	-- upvalues: RobuxUpsellModule (copy), Module (copy)
	local FromJsonResults = {}
	
	for i, Product in pairs(p1.products) do
		FromJsonResults[i] = RobuxUpsellModule.fromJson(Product)
	end
	return Module.new(FromJsonResults)
end

return Module