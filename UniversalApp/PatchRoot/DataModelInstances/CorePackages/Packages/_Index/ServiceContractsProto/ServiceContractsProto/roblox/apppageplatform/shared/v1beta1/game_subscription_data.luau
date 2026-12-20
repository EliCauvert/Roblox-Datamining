local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local GameSubscriptionData = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.game_subscription_data

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: GameSubscriptionData (copy)
	return require(GameSubscriptionData)
end))