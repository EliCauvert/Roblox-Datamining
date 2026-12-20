local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local BuyRobuxBonusItemData = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.buy_robux_bonus_item_data

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: BuyRobuxBonusItemData (copy)
	return require(BuyRobuxBonusItemData)
end))