local Parent = script:FindFirstAncestor("CollectionViews").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local OverflowMenuModule = require(Parent.OverflowMenu.Components.OverflowMenu)
local UseTokensFunction = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact).useTokens
local ReactResult = OverflowMenuModule.react()

return TypedReactModule.memo(function(p1)
	-- upvalues: UseTokensFunction (copy), TypedReactModule (copy), FoundationModule (copy), ReactResult (copy)
	return TypedReactModule.createElement(FoundationModule.View, {
		Size = UDim2.fromOffset(UseTokensFunction().Size.Size_1000, 0)
	}, {
		Menu = TypedReactModule.createElement(ReactResult, { viewModel = p1.menu })
	})
end)