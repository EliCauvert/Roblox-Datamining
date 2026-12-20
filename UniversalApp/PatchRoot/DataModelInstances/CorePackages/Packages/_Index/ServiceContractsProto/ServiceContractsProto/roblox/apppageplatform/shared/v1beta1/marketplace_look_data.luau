local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local MarketplaceLookData = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.marketplace_look_data

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: MarketplaceLookData (copy)
	return require(MarketplaceLookData)
end))