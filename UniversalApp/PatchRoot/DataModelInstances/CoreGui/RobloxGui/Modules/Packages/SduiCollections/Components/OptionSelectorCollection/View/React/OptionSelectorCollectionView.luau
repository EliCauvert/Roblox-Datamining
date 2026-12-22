local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local PlaceholderWrapperModule = require(Parent.SduiSharedContent.Components.PlaceholderWrapper)
local SduiVariableItemWidthCarouselModule = require(Components.SduiVariableItemWidthCarousel)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy), SduiVariableItemWidthCarouselModule (copy), PlaceholderWrapperModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y",
		LayoutOrder = UseViewModelModuleResult(ViewModel.layoutOrder)
	}, {
		ListLayout = TypedReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, UseViewModelModuleResult(ViewModel.paddingBetweenOptionSelectorAndCollection))
		}),
		OptionSelector = TypedReactModule.createElement(SduiVariableItemWidthCarouselModule.react(), {
			viewModel = UseViewModelModuleResult(ViewModel.optionRow)
		}),
		Collection = TypedReactModule.createElement(PlaceholderWrapperModule.react(), {
			viewModel = UseViewModelModuleResult(ViewModel.placeholderWrapper)
		})
	})
end