local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local TooltipModule = require(Parent.Tooltip.Components.Tooltip)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local UseTokensFunction = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact).useTokens

return function(p1)
	-- upvalues: UseViewModelModule (copy), UseTokensFunction (copy), TooltipModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local ViewModel = p1.viewModel
	local ViewModel1 = UseViewModelModule(ViewModel)(ViewModel.tooltip)
	local UseTokensResult = UseTokensFunction()
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y row align-x-center",
		testId = "studio-cta-row"
	}, {
		Tooltip = TypedReactModule.createElement(TooltipModule.react(), {
			viewModel = ViewModel1,
			children = TypedReactModule.createElement(FoundationModule.View, {
				Selectable = true,
				testId = "studio-cta",
				Size = UDim2.fromOffset(UseTokensResult.Size.Size_900, UseTokensResult.Size.Size_1000)
			}, {
				Logo = TypedReactModule.createElement(FoundationModule.Image, {
					Image = "icons/logo/studiologo",
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.fromScale(0.5, 0.5),
					Size = UDim2.fromOffset(UseTokensResult.Size.Size_600, UseTokensResult.Size.Size_600),
					ScaleType = Enum.ScaleType.Fit,
					imageStyle = UseTokensResult.Color.Content.Emphasis
				})
			})
		})
	})
end