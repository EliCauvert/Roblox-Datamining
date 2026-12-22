local Parent = script:FindFirstAncestor("MockCenterSheet").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return function(_)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-medium data-testid=MockCenterSheetView"
	}, {
		Blurb = TypedReactModule.createElement(FoundationModule.Text, {
			Text = "CenterSheet: a routed transient rendered by Foundation Sheet with preferCenterSheet, so it is viewport-centered when Foundation shows a non-bottom form. One Sheet is open at a time, below Dialog. Back, the backdrop and the close affordance dismiss it.",
			tag = "size-full-0 auto-y text-body-medium content-default data-testid=MockCenterSheetBlurb",
			TextWrapped = true,
			LayoutOrder = 1,
			TextXAlignment = Enum.TextXAlignment.Left
		})
	})
end