local Parent = script:FindFirstAncestor("MockViewSwitchingPeer").Parent
local FoundationModule = require(Parent.Foundation)
local MarginFixtureModule = require(Parent.MarginFixture.View.React.MarginFixture)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy), MarginFixtureModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-medium data-testid=MockViewSwitchingPeerView"
	}, {
		Blurb = TypedReactModule.createElement(FoundationModule.Text, {
			Text = "View Switching Peer: the second subtab of the Subtabs container (MockSubtabs). Switching here from View Switching replaced the subtab in place: no Back entry was added.",
			tag = "size-full-0 auto-y text-body-medium content-default data-testid=MockViewSwitchingPeerBlurb",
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