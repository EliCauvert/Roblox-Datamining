local ComponentReactModule = require(script.Parent.componentReact)

return function(p1, p2)
	-- upvalues: ComponentReactModule (copy)
	local ViewModelFunction = p2.viewModel
	local CreateViewModelFunction = p2.extensions.createViewModel
	local ViewModelFunction1 = if p1.defaultFocusTarget == "viewModel" then function(p3)
		-- upvalues: ViewModelFunction (copy)
		p3.defaultFocus({ self = true })
		
		return ViewModelFunction(p3)
	end else ViewModelFunction
	local Definition = {
		name = p1.name,
		viewModel = if CreateViewModelFunction == nil then ViewModelFunction1 else function(p3)
			-- upvalues: CreateViewModelFunction (copy), ViewModelFunction1 (copy)
			return CreateViewModelFunction(p3, ViewModelFunction1)
		end,
		key = p2.extensions.key
	}
	table.freeze(Definition)
	
	return table.freeze({
		definition = Definition,
		react = ComponentReactModule(p2.view)
	})
end