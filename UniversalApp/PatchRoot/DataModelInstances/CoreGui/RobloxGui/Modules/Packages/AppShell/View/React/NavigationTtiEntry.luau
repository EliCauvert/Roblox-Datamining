local Parent = script:FindFirstAncestor("AppShell").Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return function(p1)
	-- upvalues: Parent (copy), TypedReactModule (copy)
	require(Parent.TimeToInteractiveTracker.View.React.useTTINavigationTracking)(require(Parent.TimeToInteractiveTracker.Utilities.navigationEventPrefix) .. p1.route, p1.isActive)
	
	return TypedReactModule.createElement(TypedReactModule.Fragment, nil, p1.children)
end