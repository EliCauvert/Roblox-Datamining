local Parent = script:FindFirstAncestor("MockViewSwitching").Parent
local FoundationModule = require(Parent.Foundation)
local MarginFixtureModule = require(Parent.MarginFixture.View.React.MarginFixture)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy), MarginFixtureModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-medium data-testid=MockViewSwitchingView"
	}, {
		Blurb = TypedReactModule.createElement(FoundationModule.Text, {
			Text = "View Switching: sub-tabs. This page and View Switching Peer are the subtabs of the Subtabs container (MockSubtabs). Subtabs are routes (route-backed, flat): the active subtab is the route. Switching never adds Back depth, and a visited subtab stays mounted. Use the tabs below the header, or the Subtabs tab.",
			tag = "size-full-0 auto-y text-body-medium content-default data-testid=MockViewSwitchingBlurb",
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