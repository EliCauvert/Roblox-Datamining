local ComponentReactModule = require(script.Parent.componentReact)

return function(Definition, p1)
	-- upvalues: ComponentReactModule (copy)
	local Definition1 = {
		key = nil,
		name = Definition.name,
		viewModel = p1.viewModel,
		callbacks = Definition.callbacks,
		optionalCallbacks = Definition.optionalCallbacks
	}
	table.freeze(Definition1)
	
	return table.freeze({
		definition = Definition1,
		react = ComponentReactModule(p1.view)
	})
end