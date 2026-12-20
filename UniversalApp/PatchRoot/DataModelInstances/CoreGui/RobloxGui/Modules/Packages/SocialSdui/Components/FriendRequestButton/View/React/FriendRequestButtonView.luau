local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local _ = Components.FriendRequestButton
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local _ = UseViewModelModule(p1.viewModel)
	
	return TypedReactModule.createElement(FoundationModule.View, { tag = "auto-xy data-testid=FriendRequestButtonView" })
end