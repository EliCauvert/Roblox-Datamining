local Parent = script:FindFirstAncestor("GameFilters").Parent
local _ = script:FindFirstAncestor("Components")
local VariableItemWidthCarouselModule = require(Parent.CollectionViews.Components.VariableItemWidthCarousel)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactResult = require(script:FindFirstAncestor("Components").FilterPill).react()
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local UseTokensFunction = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact).useTokens

return function(p1)
	-- upvalues: UseViewModelModule (copy), UseTokensFunction (copy), VariableItemWidthCarouselModule (copy), TypedReactModule (copy), FoundationModule (copy), ReactResult (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseTokensResult = UseTokensFunction()
	local ReactResult1 = VariableItemWidthCarouselModule.react()
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.title)
	
	local function _()
		-- upvalues: TypedReactModule (upval), FoundationModule (upval), UseViewModelModuleResultResult (copy), UseTokensResult (copy)
		return TypedReactModule.createElement(FoundationModule.Text, {
			tag = "auto-xy size-0 text-body-medium text-truncate-split text-align-x-left",
			LayoutOrder = 1,
			Text = UseViewModelModuleResultResult,
			textStyle = UseTokensResult.Color.Content.Muted
		})
	end
	
	return TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
		FilterCarousel = TypedReactModule.createElement(ReactResult1, {
			viewModel = UseViewModelModuleResult(ViewModel.carousel),
			headerComponent = if UseViewModelModuleResultResult == nil or UseViewModelModuleResultResult == "" then nil else TypedReactModule.createElement(FoundationModule.Text, {
				tag = "auto-xy size-0 text-body-medium text-truncate-split text-align-x-left",
				LayoutOrder = 1,
				Text = UseViewModelModuleResultResult,
				textStyle = UseTokensResult.Color.Content.Muted
			}),
			renderItem = function(ViewModel, _)
				-- upvalues: TypedReactModule (upval), ReactResult (upval)
				return TypedReactModule.createElement(ReactResult, { viewModel = ViewModel }), "pill"
			end
		})
	})
end