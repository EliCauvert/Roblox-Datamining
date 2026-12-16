local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local CollectibleItemData = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.collectible_item_data

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: CollectibleItemData (copy)
	return require(CollectibleItemData)
end))