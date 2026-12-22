local Parent = script:FindFirstAncestor("SduiSharedContentDev").Parent.Parent
local _ = Parent.SduiSharedContent.Components.PlaceholderWrapper
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		estimatedListHeight = ConstantGetterModule(nil),
		real = ConstantGetterModule(nil),
		placeholder = ConstantGetterModule(nil),
		isPlaceholder = ConstantGetterModule(false),
		forwardedProps = ConstantGetterModule(nil),
		shouldShowReal = ConstantGetterModule(true),
		isPlaceholderMounted = ConstantGetterModule(false),
		transparency = ConstantGetterModule(ConstantGetterModule(0)),
		layoutOrder = ConstantGetterModule(1),
		zIndex = ConstantGetterModule(nil),
		onRealCommitted = function() end
	}
end