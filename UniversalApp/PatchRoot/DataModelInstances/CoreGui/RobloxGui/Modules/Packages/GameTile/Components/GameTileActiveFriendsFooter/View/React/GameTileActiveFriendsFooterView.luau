local Parent = script:FindFirstAncestor("Components").Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ActiveFriendsFooterRowModule = require(script.Parent.ActiveFriendsFooterRow)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), ActiveFriendsFooterRowModule (copy)
	local ViewModel = p1.viewModel
	
	return TypedReactModule.createElement(ActiveFriendsFooterRowModule, {
		footerState = UseViewModelModule(ViewModel)(ViewModel.footerState),
		onActivated = ViewModel.onActivated
	})
end