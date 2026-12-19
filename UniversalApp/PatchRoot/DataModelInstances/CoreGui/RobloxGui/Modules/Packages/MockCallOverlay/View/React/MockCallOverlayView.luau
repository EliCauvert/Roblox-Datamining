local Parent = script:FindFirstAncestor("MockCallOverlay").Parent
local FoundationModule = require(Parent.Foundation)
local MarginFixtureModule = require(Parent.MarginFixture.View.React.MarginFixture)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy), MarginFixtureModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-medium data-testid=MockCallOverlayView"
	}, {
		Blurb = TypedReactModule.createElement(FoundationModule.Text, {
			Text = "CallOverlay: a Transient Element in the Companion region that keeps an active voice or video call reachable while the user uses the rest of the app. Non-modal: it takes no focus and Back skips it. It shows Collapsed at the top right; Expand fills a portrait viewport below Medium, else a bounded card. It is app-wide, so it stays across tab switches. Sheets, Dialogs, Notifications and Snackbars draw above it. With a gamepad, hold Select to move focus into it and press B to return. No drag, stash or collision (yet).",
			tag = "size-full-0 auto-y text-body-medium content-default data-testid=MockCallOverlayBlurb",
			TextWrapped = true,
			LayoutOrder = 1,
			TextXAlignment = Enum.TextXAlignment.Left
		}),
		MarginFixture = TypedReactModule.createElement(MarginFixtureModule, {
			layoutOrder = 2,
			popover = UseViewModelModuleResult(ViewModel.marginPopover),
			menu = UseViewModelModuleResult(ViewModel.marginMenu)
		}),
		ShowCallOverlay = TypedReactModule.createElement(FoundationModule.Button, {
			text = "Show CallOverlay",
			LayoutOrder = 3,
			onActivated = ViewModel.onShowCallOverlay
		}),
		ShowDialogOver = TypedReactModule.createElement(FoundationModule.Button, {
			text = "Open a Dialog over the CallOverlay",
			LayoutOrder = 4,
			onActivated = ViewModel.onShowDialogOverCallOverlay
		})
	})
end