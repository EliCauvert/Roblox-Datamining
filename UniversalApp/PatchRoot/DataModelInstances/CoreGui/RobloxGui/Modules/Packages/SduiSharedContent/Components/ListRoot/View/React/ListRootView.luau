local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local _ = Components.ListRoot
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SduiNodeModule = require(Parent.SduiRenderer.View.React.SduiNode)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), SduiNodeModule (copy), FoundationModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.inputs)
	local Config = UseViewModelModuleResultResult.hasDivider ~= false and {
		hasDivider = true,
		isInset = UseViewModelModuleResultResult.isInset ~= false
	}
	local IsIsContained = UseViewModelModuleResultResult.isContained == true or {
		isContained = false,
		hasMargin = UseViewModelModuleResultResult.hasMargin ~= false
	}
	local Elements = {}
	
	for LayoutOrder, value in UseViewModelModuleResult(ViewModel.rows) do
		Elements[value.identity] = TypedReactModule.createElement(SduiNodeModule, { node = value.viewModel, LayoutOrder = LayoutOrder })
	end
	return TypedReactModule.createElement(FoundationModule.List.Root, {
		size = UseViewModelModuleResultResult.size or "Medium",
		hasDivider = Config,
		isContained = IsIsContained,
		LayoutOrder = UseViewModelModuleResultResult.layoutOrder,
		testId = UseViewModelModuleResultResult.testId
	}, Elements)
end