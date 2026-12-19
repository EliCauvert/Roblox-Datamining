local Parent = script:FindFirstAncestor("SduiSharedContentDev").Parent.Parent
local _ = Parent.SduiSharedContent.Components.ActionBar
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		rows = ConstantGetterModule({}),
		inputs = ConstantGetterModule({
			sduiContext = nil,
			analyticsContext = nil,
			componentConfig = nil
		})
	}
end