local Parent = script:FindFirstAncestor("MockAffixedPersistent").Parent
local FoundationModule = require(Parent.Foundation)
local MarginFixtureModule = require(Parent.MarginFixture.View.React.MarginFixture)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy), MarginFixtureModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-medium data-testid=MockAffixedPersistentView"
	}, {
		Blurb = TypedReactModule.createElement(FoundationModule.Text, {
			Text = "Affixed Elements, Persistent: structural elements attached to the Screen Context for its whole lifetime, outside the primary content flow (HeaderBar, NavigationBar or NavigationRail). This page keeps both visible: the top bar shows and the navigation bar is declared visible (route.chrome.navBar = visible).",
			tag = "size-full-0 auto-y text-body-medium content-default data-testid=MockAffixedPersistentBlurb",
			TextWrapped = true,
			LayoutOrder = 1,
			TextXAlignment = Enum.TextXAlignment.Left
		}),
		MarginFixture = TypedReactModule.createElement(MarginFixtureModule, {
			layoutOrder = 2,
			popover = UseViewModelModuleResult(ViewModel.marginPopover),
			menu = UseViewModelModuleResult(ViewModel.marginMenu)
		})
	})
end