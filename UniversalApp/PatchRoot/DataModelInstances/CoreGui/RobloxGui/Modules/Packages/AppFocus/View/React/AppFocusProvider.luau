local Parent = script:FindFirstAncestor("AppFocus").Parent
local GetFocusManagerFunction = require(Parent.AppFocus.createFocusManager).getFocusManager
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)

return function(p1)
	-- upvalues: GetFocusManagerFunction (copy), TypedReactModule (copy), ReactFocusNavigationModule (copy)
	return TypedReactModule.createElement(ReactFocusNavigationModule.FocusNavigationContext.Provider, { value = GetFocusManagerFunction().service }, p1.children)
end