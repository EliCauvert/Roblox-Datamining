local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local SduiCollectionGrid = Components.SduiCollectionGrid
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SduiNodeModule = require(Parent.SduiRenderer.View.React.SduiNode)
local SduiCollectionGridRowsModule = require(SduiCollectionGrid.View.React.SduiCollectionGridRows)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), SduiNodeModule (copy), SduiCollectionGridRowsModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local Elements = {}
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.children)
	
	if UseViewModelModuleResultResult then
		for i, Node in UseViewModelModuleResultResult do
			Elements[i] = TypedReactModule.createElement(SduiNodeModule, { node = Node })
		end
	end
	Elements.SduiCollectionGrid = TypedReactModule.createElement(SduiCollectionGridRowsModule, {
		grid = UseViewModelModuleResult(ViewModel.grid),
		rows = UseViewModelModuleResult(ViewModel.rows)
	})
	local UseViewModelModuleResultResult1 = UseViewModelModuleResult(ViewModel.focusNavActions)
	Elements.FocusNavActions = if UseViewModelModuleResultResult1 then TypedReactModule.createElement(SduiNodeModule, { node = UseViewModelModuleResultResult1 }) else nil
	
	return TypedReactModule.createElement(TypedReactModule.Fragment, nil, Elements)
end