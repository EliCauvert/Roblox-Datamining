local Parent = script:FindFirstAncestor("MockRootDetail").Parent
local FoundationModule = require(Parent.Foundation)
local MarginFixtureModule = require(Parent.MarginFixture.View.React.MarginFixture)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy), MarginFixtureModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local config = {
		Blurb = TypedReactModule.createElement(FoundationModule.Text, {
			Text = "Global Screen with the Detail layout (RootPage.Detail): the same kind of root page (depth 0 of its Screen Context, entered by Screen Switching) with the Detail layout for one primary subject instead of browsing. The Screen declares its default intent; the layout decides the content width and margins. Invite friends opens MockGameInvite with host.showDialog({ route }): a mock dialog owned by this page's Screen Context; Invite twice calls it twice and the second replaces the first (one Dialog per layer).",
			tag = "size-full-0 auto-y text-body-medium content-default data-testid=MockRootDetailBlurb",
			TextWrapped = true,
			LayoutOrder = 1,
			TextXAlignment = Enum.TextXAlignment.Left
		}),
		MarginFixture = TypedReactModule.createElement(MarginFixtureModule, {
			layoutOrder = 2,
			popover = UseViewModelModuleResult(ViewModel.marginPopover),
			menu = UseViewModelModuleResult(ViewModel.marginMenu)
		}),
		InviteFriends = TypedReactModule.createElement(FoundationModule.Button, {
			text = "Invite friends",
			LayoutOrder = 3,
			onActivated = ViewModel.onInviteFriends
		}),
		InviteFriendsTwice = TypedReactModule.createElement(FoundationModule.Button, {
			text = "Invite twice (second replaces)",
			LayoutOrder = 4,
			onActivated = ViewModel.onInviteFriendsTwice
		})
	}
	
	for i, value in UseViewModelModuleResult(ViewModel.links) do
		config[value.name] = TypedReactModule.createElement(FoundationModule.Button, {
			text = value.label,
			LayoutOrder = 4 + i,
			onActivated = function()
				-- upvalues: ViewModel (copy), value (copy)
				ViewModel.onOpen(value.name)
			end
		})
	end
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-medium data-testid=MockRootDetailView"
	}, config)
end