local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return function(p1)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	local Size = p1.size
	
	return TypedReactModule.createElement(FoundationModule.View, { tag = "size-full-0 auto-y row gap-xsmall align-y-center" }, {
		Main = TypedReactModule.createElement(FoundationModule.Button, {
			LayoutOrder = 1,
			icon = p1.icon,
			text = p1.text,
			variant = FoundationModule.Enums.ButtonVariant.Emphasis,
			size = Size,
			fillBehavior = FoundationModule.Enums.FillBehavior.Fill,
			isDisabled = p1.isDisabled,
			onActivated = p1.onActivated
		}),
		Menu = TypedReactModule.createElement(FoundationModule.IconButton, {
			LayoutOrder = 2,
			icon = FoundationModule.Enums.IconName.ChevronLargeUp,
			variant = FoundationModule.Enums.ButtonVariant.Emphasis,
			size = Size,
			isDisabled = p1.isMenuDisabled,
			onActivated = p1.onMenuActivated
		})
	})
end