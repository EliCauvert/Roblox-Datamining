local Parent = script:FindFirstAncestor("MockProgressivePromotion").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return function(p1)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-medium data-testid=MockProgressivePromotionView"
	}, {
		Blurb = TypedReactModule.createElement(FoundationModule.Text, {
			Text = "Progressive Promotion: this routed Sheet (snap points 50% and 100%) is promoted, by an explicit expand to full screen, into a contextual Screen: a new Screen Context with EntryType=Contextual. Dragging the Sheet up to full height or the Expand button promotes it, and nothing else does (a viewport change never promotes). The source context is suspended without the Sheet, exit becomes Closure and the Sheet never collapses back. Sheets only.",
			tag = "size-full-0 auto-y text-body-medium content-default data-testid=MockProgressivePromotionBlurb",
			TextWrapped = true,
			LayoutOrder = 1,
			TextXAlignment = Enum.TextXAlignment.Left
		}),
		Expand = TypedReactModule.createElement(FoundationModule.Button, {
			text = "Expand",
			LayoutOrder = 2,
			onActivated = p1.viewModel.onExpand
		})
	})
end