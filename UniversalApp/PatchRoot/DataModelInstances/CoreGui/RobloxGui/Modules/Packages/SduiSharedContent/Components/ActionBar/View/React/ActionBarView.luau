local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local _ = Components.ActionBar
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SduiNodeModule = require(Parent.SduiRenderer.View.React.SduiNode)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), SduiNodeModule (copy), FoundationModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.inputs)
	local UseViewModelModuleResultResult1 = UseViewModelModuleResult(ViewModel.rows)
	
	if #UseViewModelModuleResultResult1 == 0 then
		return nil
	end
	local Elements = {}
	
	for _, value in UseViewModelModuleResultResult1 do
		Elements[value.identity] = TypedReactModule.createElement(SduiNodeModule, { node = value.viewModel })
	end
	local Footer = UseViewModelModuleResultResult.footer
	
	return if Footer == nil then TypedReactModule.createElement(FoundationModule.View, {
		tag = UseViewModelModuleResultResult.rowTag or "row size-full-0 auto-y gap-small",
		Size = UseViewModelModuleResultResult.size,
		AnchorPoint = UseViewModelModuleResultResult.anchorPoint,
		Position = UseViewModelModuleResultResult.position,
		LayoutOrder = UseViewModelModuleResultResult.layoutOrder
	}, Elements) else TypedReactModule.createElement(FoundationModule.View, {
		tag = UseViewModelModuleResultResult.wrapperTag or "col size-full-0 auto-y gap-small",
		Size = UseViewModelModuleResultResult.size,
		AnchorPoint = UseViewModelModuleResultResult.anchorPoint,
		Position = UseViewModelModuleResultResult.position,
		LayoutOrder = UseViewModelModuleResultResult.layoutOrder
	}, {
		ItemsRow = TypedReactModule.createElement(FoundationModule.View, {
			LayoutOrder = -1,
			tag = UseViewModelModuleResultResult.rowTag or "row size-full-0 auto-y gap-small"
		}, Elements),
		Footer = TypedReactModule.createElement(SduiNodeModule, { node = Footer })
	})
end