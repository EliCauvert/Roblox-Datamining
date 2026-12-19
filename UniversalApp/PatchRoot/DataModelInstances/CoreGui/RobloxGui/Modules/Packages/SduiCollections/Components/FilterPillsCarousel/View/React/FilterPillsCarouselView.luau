local Parent = script:FindFirstAncestor("SduiCollections").Parent
local _ = script:FindFirstAncestor("Components")
local FoundationModule = require(Parent.Foundation)
local FilterPillCarouselModule = require(Parent.GameFilters.Components.FilterPillCarousel)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy), FilterPillCarouselModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	
	return if UseViewModelModuleResult(ViewModel.hasFilters) then TypedReactModule.createElement(FoundationModule.View, {
		tag = UseViewModelModuleResult(ViewModel.tag),
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		backgroundStyle = UseViewModelModuleResult(ViewModel.backgroundStyle)
	}, {
		Content = TypedReactModule.createElement(FilterPillCarouselModule.react(), { viewModel = UseViewModelModuleResult(ViewModel.carousel) })
	}) else nil
end