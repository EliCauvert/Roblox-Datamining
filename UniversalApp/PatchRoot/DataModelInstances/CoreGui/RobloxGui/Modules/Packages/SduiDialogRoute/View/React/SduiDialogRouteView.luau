local Parent = script:FindFirstAncestor("SduiDialogRoute").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SduiNodeModule = require(Parent.SduiRenderer.View.React.SduiNode)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy), SduiNodeModule (copy)
	local ViewModel = p1.viewModel
	local Node = UseViewModelModule(ViewModel)(ViewModel.root)
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col data-testid=SduiDialogRouteView"
	}, {
		Root = if Node == nil then nil else TypedReactModule.createElement(SduiNodeModule, { node = Node })
	})
end