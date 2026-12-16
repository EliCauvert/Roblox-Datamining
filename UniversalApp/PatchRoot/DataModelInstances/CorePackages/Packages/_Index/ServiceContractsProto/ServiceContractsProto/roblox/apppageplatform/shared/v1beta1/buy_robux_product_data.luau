local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local BuyRobuxProductData = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.buy_robux_product_data

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: BuyRobuxProductData (copy)
	return require(BuyRobuxProductData)
end))