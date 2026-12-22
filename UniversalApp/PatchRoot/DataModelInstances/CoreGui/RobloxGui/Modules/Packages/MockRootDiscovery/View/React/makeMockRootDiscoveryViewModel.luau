local ConstantGetterModule = require(script:FindFirstAncestor("MockRootDiscovery").Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		headerActions = nil,
		marginPopover = ConstantGetterModule(nil),
		marginMenu = ConstantGetterModule(nil),
		message = ConstantGetterModule("Hello there"),
		links = ConstantGetterModule({ { name = "Other", label = "Other" } }),
		onOpen = function(_) end
	}
end