local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local GameDeveloperProductData = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.game_developer_product_data

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: GameDeveloperProductData (copy)
	return require(GameDeveloperProductData)
end))