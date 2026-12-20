local Parent = script.Parent.Parent.Parent.Parent.Parent.Parent
local _ = script:FindFirstAncestor("Components")
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactResult = require(script:FindFirstAncestor("Components").TooltipContent).react()
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local Popover = require(Parent.Foundation).Popover

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), Popover (copy), ReactResult (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.anchorRef)
	local UseViewModelModuleResultResult1 = UseViewModelModuleResult(ViewModel.isOpen)
	local UseViewModelModuleResultResult2 = UseViewModelModuleResult(ViewModel.content)
	local LayoutOrder = UseViewModelModuleResult(ViewModel.inputs).layoutOrder
	
	return TypedReactModule.createElement(Popover.Root, { isOpen = UseViewModelModuleResultResult1 }, {
		Anchor = if UseViewModelModuleResultResult == nil then TypedReactModule.createElement(Popover.Anchor, { ref = ViewModel.onAnchorRef, LayoutOrder = LayoutOrder }, p1.children) else TypedReactModule.createElement(Popover.Anchor, { anchorRef = UseViewModelModuleResultResult }),
		Content = if UseViewModelModuleResultResult2 == nil then nil else TypedReactModule.createElement(ReactResult, { viewModel = UseViewModelModuleResultResult2 })
	})
end