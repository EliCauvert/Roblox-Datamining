local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local _ = Components.SduiDialog
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SduiNodeModule = require(Parent.SduiRenderer.View.React.SduiNode)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy), SduiNodeModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.bodyNode)
	local UseViewModelModuleResultResult1 = UseViewModelModuleResult(ViewModel.bodyText)
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col data-testid=SduiDialogView"
	}, {
		Body = if UseViewModelModuleResultResult == nil then if UseViewModelModuleResultResult1 == nil then nil else TypedReactModule.createElement(FoundationModule.Dialog.Text, { LayoutOrder = 1, Text = UseViewModelModuleResultResult1 }) else TypedReactModule.createElement(SduiNodeModule, { node = UseViewModelModuleResultResult })
	})
end