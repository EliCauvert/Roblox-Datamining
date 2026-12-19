local Parent = script:FindFirstAncestor("Components").Parent.Parent
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return require(Parent.TypedReact.TypedReact).memo(function(p1)
	-- upvalues: UseViewModelModule (copy)
	local _ = UseViewModelModule(p1.viewModel)
	
	return nil
end)