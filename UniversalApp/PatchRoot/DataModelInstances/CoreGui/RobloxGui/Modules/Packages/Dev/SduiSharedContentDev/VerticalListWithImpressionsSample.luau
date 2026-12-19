local Parent = script:FindFirstAncestor("SduiSharedContentDev").Parent.Parent
local _ = Parent.SduiSharedContent.Components.VerticalListWithImpressions
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		rows = ConstantGetterModule({}),
		viewNode = ConstantGetterModule(nil),
		impressionStamp = ConstantGetterModule(nil),
		layoutOrder = ConstantGetterModule(1),
		containerRef = ConstantGetterModule({ current = nil })
	}
end