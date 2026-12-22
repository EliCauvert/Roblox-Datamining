local Parent = script:FindFirstAncestor("SduiFoundationDev").Parent.Parent
local _ = Parent.SduiFoundation.Components.Checkbox
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		inputs = ConstantGetterModule({
			label = "Notify me",
			componentConfig = nil,
			analyticsContext = nil
		}),
		isChecked = ConstantGetterModule(false),
		onToggle = function() end
	}
end