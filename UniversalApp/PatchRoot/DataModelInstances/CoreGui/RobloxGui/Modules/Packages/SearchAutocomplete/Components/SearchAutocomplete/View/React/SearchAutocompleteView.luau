local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local _ = Components.SearchAutocomplete
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SduiNodeModule = require(Parent.SduiRenderer.View.React.SduiNode)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local Selection = { Selectable = false }
local Scroll = {
	AutomaticSize = Enum.AutomaticSize.Y,
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
	CanvasSize = UDim2.fromOffset(0, 0),
	ScrollingDirection = Enum.ScrollingDirection.Y,
	scrollBarVisibility = FoundationModule.Enums.Visibility.None
}

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy), Scroll (copy), Selection (copy), SduiNodeModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.node)
	
	if UseViewModelModuleResultResult == nil then
		return nil
	else
		local YOffset = UseViewModelModuleResult(ViewModel.maxHeight)
		local Element = TypedReactModule.createElement(FoundationModule.ScrollView, {
			testId = "search-autocomplete",
			Size = UDim2.fromScale(1, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			scroll = Scroll,
			selection = Selection,
			tag = if YOffset == nil then nil else "col shrink"
		}, {
			Suggestions = TypedReactModule.createElement(FoundationModule.View, { tag = "col size-full-0 auto-y padding-top-xsmall" }, {
				Node = TypedReactModule.createElement(SduiNodeModule, { node = UseViewModelModuleResultResult })
			}),
			Shrink = if YOffset == nil then nil else TypedReactModule.createElement("UIFlexItem", { FlexMode = Enum.UIFlexMode.Shrink })
		})
		
		return if YOffset == nil then Element else TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, YOffset)
		}, {
			Layout = TypedReactModule.createElement("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }),
			List = Element
		})
	end
end