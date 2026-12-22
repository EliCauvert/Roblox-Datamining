local Parent = script:FindFirstAncestor("MockNoFocusTarget").Parent
local FoundationModule = require(Parent.Foundation)
local MarginFixtureModule = require(Parent.MarginFixture.View.React.MarginFixture)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return function(_)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy), MarginFixtureModule (copy)
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-medium data-testid=MockNoFocusTargetView"
	}, {
		Blurb = TypedReactModule.createElement(FoundationModule.Text, {
			Text = "No focus target: shows where focus lands when a page has nothing selectable. When a page opens, focus falls through in order: the remembered element, then the page content, then the HeaderBar, then the support region, then the NavigationBar. This page has no selectable content (the fixture below has no buttons), so focus should land on the HeaderBar action (Close or Back); pressing B or Escape also closes the page. See 'No focus target (bare)' for the case where nothing can take focus.",
			tag = "size-full-0 auto-y text-body-medium content-default data-testid=MockNoFocusTargetBlurb",
			TextWrapped = true,
			LayoutOrder = 1,
			TextXAlignment = Enum.TextXAlignment.Left
		}),
		MarginFixture = TypedReactModule.createElement(MarginFixtureModule, { layoutOrder = 2, focusTargets = false })
	})
end