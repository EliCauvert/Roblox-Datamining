local Parent = script:FindFirstAncestor("MockGlobalPage").Parent
local FoundationModule = require(Parent.Foundation)
local MarginFixtureModule = require(Parent.MarginFixture.View.React.MarginFixture)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy), MarginFixtureModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-medium data-testid=MockGlobalPageView"
	}, {
		Blurb = TypedReactModule.createElement(FoundationModule.Text, {
			Text = "Global Page: Page Navigation into a globally reachable destination (Search, Favorites, Notifications) that keeps the originating Screen Context, adds depth to it and returns through Back, from whichever Screen it was opened. In the app it is opened from a header action on any Screen.",
			tag = "size-full-0 auto-y text-body-medium content-default data-testid=MockGlobalPageBlurb",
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