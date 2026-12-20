local Parent = script:FindFirstAncestor("MockRootDiscovery").Parent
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
			Text = "Global Screen with the Discovery layout (RootPage.Discovery). A Screen is a navigable place in the product; a global one is entered by Screen Switching from the navigation items (here the NavigationBar or NavigationRail) and is the root page (depth 0) of its Screen Context. The Discovery layout is for browsing. System Back on a bare global Screen is not consumed.",
			tag = "size-full-0 auto-y text-body-medium content-default data-testid=MockRootDiscoveryBlurb",
			TextWrapped = true,
			LayoutOrder = 1,
			TextXAlignment = Enum.TextXAlignment.Left
		}),
		Panel = TypedReactModule.createElement(FoundationModule.View, {
			tag = "size-full-0 auto-y padding-y-large bg-shift-400 data-testid=MockRootDiscoveryPanel",
			LayoutOrder = 2
		}, {
			Message = if UseViewModelModuleResult(ViewModel.message) then TypedReactModule.createElement(FoundationModule.Text, {
				tag = "auto-xy text-body-large content-default",
				Text = UseViewModelModuleResult(ViewModel.message)
			}) else nil
		}),
		MarginFixture = TypedReactModule.createElement(MarginFixtureModule, {
			layoutOrder = 3,
			popover = UseViewModelModuleResult(ViewModel.marginPopover),
			menu = UseViewModelModuleResult(ViewModel.marginMenu)
		})
	}
	
	for i, value in UseViewModelModuleResult(ViewModel.links) do
		config[value.name] = TypedReactModule.createElement(FoundationModule.Button, {
			text = value.label,
			LayoutOrder = 3 + i,
			onActivated = function()
				-- upvalues: ViewModel (copy), value (copy)
				ViewModel.onOpen(value.name)
			end
		})
	end
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-medium data-testid=MockRootDiscoveryView"
	}, config)
end