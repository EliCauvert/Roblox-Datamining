local UseRequiredViewModelModule = require(script:FindFirstAncestor("AppChromeContributions").Parent.PageRuntime.View.React.useRequiredViewModel)

return function(p1)
	-- upvalues: UseRequiredViewModelModule (copy)
	return (UseRequiredViewModelModule(p1, "notifications"))
end