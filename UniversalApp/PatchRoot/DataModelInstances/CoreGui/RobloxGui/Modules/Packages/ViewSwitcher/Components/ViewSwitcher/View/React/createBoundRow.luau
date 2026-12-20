local Parent = script.Parent.Parent.Parent.Parent.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseRequiredViewModelModule = require(Parent.PageRuntime.View.React.useRequiredViewModel)

return function(Callback, p1)
	-- upvalues: UseRequiredViewModelModule (copy), TypedReactModule (copy)
	return function(_)
		-- upvalues: UseRequiredViewModelModule (upval), p1 (copy), TypedReactModule (upval), Callback (copy)
		local ViewSwitcher = UseRequiredViewModelModule(p1, "ViewSwitcher")
		
		return if ViewSwitcher == nil then nil else TypedReactModule.createElement(Callback(), { viewModel = ViewSwitcher })
	end
end