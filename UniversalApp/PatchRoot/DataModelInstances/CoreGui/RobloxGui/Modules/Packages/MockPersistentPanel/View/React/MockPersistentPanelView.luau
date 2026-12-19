local Parent = script:FindFirstAncestor("MockPersistentPanel").Parent
local FoundationModule = require(Parent.Foundation)
local MarginFixtureModule = require(Parent.MarginFixture.View.React.MarginFixture)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy), MarginFixtureModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-medium data-testid=MockPersistentPanelView"
	}, {
		Blurb = TypedReactModule.createElement(FoundationModule.Text, {
			Text = "Persistent panel: a secondary utility surface for ongoing tooling that stays available beside the experience, in the Companion region (fixed, anchored or movable, keeping state as it repositions). Its 2026 classification is unstated in the source.",
			tag = "size-full-0 auto-y text-body-medium content-default data-testid=MockPersistentPanelBlurb",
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