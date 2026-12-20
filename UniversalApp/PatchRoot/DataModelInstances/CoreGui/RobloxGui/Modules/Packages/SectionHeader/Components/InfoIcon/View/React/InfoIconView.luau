local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactResult = require(Parent.Tooltip.Components.Tooltip).react()
local IconName = FoundationModule.Enums.IconName
local InputSize = FoundationModule.Enums.InputSize

return function(p1)
	-- upvalues: TypedFoundationHooksReactModule (copy), TypedReactModule (copy), FoundationModule (copy), IconName (copy), InputSize (copy), ReactResult (copy)
	local Size700 = TypedFoundationHooksReactModule.useTokens().Size.Size_700
	
	return TypedReactModule.createElement(FoundationModule.View, {
		testId = "--info-icon",
		Size = UDim2.fromOffset(Size700, Size700)
	}, {
		Button = TypedReactModule.createElement(FoundationModule.IconButton, {
			testId = "--info-icon-button",
			icon = IconName.CircleI,
			size = InputSize.XSmall,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			onActivated = p1.onActivated,
			ref = p1.onAnchorRef
		}),
		Tooltip = if p1.tooltip == nil then nil else TypedReactModule.createElement(ReactResult, { viewModel = p1.tooltip })
	})
end