local Parent = script:FindFirstAncestor("MockSnackbar").Parent
local FoundationModule = require(Parent.Foundation)
local MarginFixtureModule = require(Parent.MarginFixture.View.React.MarginFixture)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy), MarginFixtureModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-medium data-testid=MockSnackbarView"
	}, {
		Blurb = TypedReactModule.createElement(FoundationModule.Text, {
			Text = "Snackbar: immediate feedback on a user action, a Peripheral transient near the viewport boundary and highest in that region. Distinct from Notification; it dismisses on its own. host.showSnackbar feeds one app-wide queue: one Snackbar shows at a time, the rest wait, and a repeat of a showing or queued request is dropped. It draws above every Sheet and Dialog, a gate too, and the page under it keeps taking input. Only the title and a BuilderIcons icon are drawn: lua-apps' subtitle waits for Foundation Snackbar (LPLAT-227).",
			tag = "size-full-0 auto-y text-body-medium content-default data-testid=MockSnackbarBlurb",
			TextWrapped = true,
			LayoutOrder = 1,
			TextXAlignment = Enum.TextXAlignment.Left
		}),
		MarginFixture = TypedReactModule.createElement(MarginFixtureModule, {
			layoutOrder = 2,
			popover = UseViewModelModuleResult(ViewModel.marginPopover),
			menu = UseViewModelModuleResult(ViewModel.marginMenu)
		}),
		ShowToast = TypedReactModule.createElement(FoundationModule.Button, {
			text = "Show Snackbar",
			LayoutOrder = 3,
			onActivated = ViewModel.onShowToast
		}),
		ShowThree = TypedReactModule.createElement(FoundationModule.Button, {
			text = "Show three (and a repeat)",
			LayoutOrder = 4,
			onActivated = ViewModel.onShowThree
		}),
		ShowOverSurfaces = TypedReactModule.createElement(FoundationModule.Button, {
			text = "Open a modal and a Sheet, then a Snackbar",
			LayoutOrder = 5,
			onActivated = ViewModel.onShowOverSurfaces
		})
	})
end