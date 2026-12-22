local Parent = script:FindFirstAncestor("MockDrawer").Parent
local FoundationModule = require(Parent.Foundation)
local MarginFixtureModule = require(Parent.MarginFixture.View.React.MarginFixture)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy), MarginFixtureModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-medium data-testid=MockDrawerView"
	}, {
		Blurb = TypedReactModule.createElement(FoundationModule.Text, {
			Text = "NavigationDrawer: a Transient Element in the Edge region, the app's one drawer, holding navigation only. It slides in from the leading edge over a scrim; the scrim, Back, B, Escape or a left swipe close it. Sheets and Dialogs draw above it. Open it from the rail's first item, from the header's leading item while the nav is a bottom bar, or with the button below.",
			tag = "size-full-0 auto-y text-body-medium content-default data-testid=MockDrawerBlurb",
			TextWrapped = true,
			LayoutOrder = 1,
			TextXAlignment = Enum.TextXAlignment.Left
		}),
		MarginFixture = TypedReactModule.createElement(MarginFixtureModule, {
			layoutOrder = 2,
			popover = UseViewModelModuleResult(ViewModel.marginPopover),
			menu = UseViewModelModuleResult(ViewModel.marginMenu)
		}),
		OpenDrawer = TypedReactModule.createElement(FoundationModule.Button, {
			text = "Open the NavigationDrawer",
			LayoutOrder = 3,
			onActivated = ViewModel.onOpenDrawer
		})
	})
end