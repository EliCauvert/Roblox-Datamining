local Parent = script:FindFirstAncestor("SduiCollectionsDev").Parent.Parent
local _ = Parent.SduiCollections.Components.SingleItemCollection
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		itemNode = ConstantGetterModule(nil),
		impressionStamp = ConstantGetterModule(nil),
		inputs = ConstantGetterModule({
			sduiContext = nil,
			analyticsContext = nil,
			componentConfig = nil,
			automaticSize = "Y",
			layoutOrder = 1,
			size = UDim2.new(1, 0, 0, 0)
		})
	}
end