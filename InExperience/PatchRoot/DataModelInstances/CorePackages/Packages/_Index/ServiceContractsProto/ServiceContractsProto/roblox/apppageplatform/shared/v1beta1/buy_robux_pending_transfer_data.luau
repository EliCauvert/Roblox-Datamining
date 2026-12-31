local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local BuyRobuxPendingTransferData = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.buy_robux_pending_transfer_data

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: BuyRobuxPendingTransferData (copy)
	return require(BuyRobuxPendingTransferData)
end))