local Parent = script:FindFirstAncestor("MockNoFocusTargetBare").Parent
local FoundationModule = require(Parent.Foundation)
local MarginFixtureModule = require(Parent.MarginFixture.View.React.MarginFixture)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return function(_)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy), MarginFixtureModule (copy)
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-medium data-testid=MockNoFocusTargetBareView"
	}, {
		Blurb = TypedReactModule.createElement(FoundationModule.Text, {
			Text = "No focus target: shows where focus lands when a page has nothing selectable. When a page opens, focus falls through in order: the remembered element, then the page content, then the HeaderBar, then the support region, then the NavigationBar. This page has no HeaderBar and no NavigationBar (chrome headerBar = false, navBar = hidden) and nothing selectable, so focus finds no target: auto-focus keeps retrying and, after 5 s, the GlobalAutoFocusFailureCounter and GlobalAutoFocusFailureEvent are logged. B and Escape still go back with nothing selected (a quality fix over lua-apps, where they only fire while something is selected), as does system back.",
			tag = "size-full-0 auto-y text-body-medium content-default data-testid=MockNoFocusTargetBareBlurb",
			TextWrapped = true,
			LayoutOrder = 1,
			TextXAlignment = Enum.TextXAlignment.Left
		}),
		MarginFixture = TypedReactModule.createElement(MarginFixtureModule, { layoutOrder = 2, focusTargets = false })
	})
end