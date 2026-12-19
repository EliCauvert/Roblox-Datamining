local Parent = script:FindFirstAncestor("MockNotification").Parent
local FoundationModule = require(Parent.Foundation)
local MarginFixtureModule = require(Parent.MarginFixture.View.React.MarginFixture)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy), MarginFixtureModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-medium data-testid=MockNotificationView"
	}, {
		Blurb = TypedReactModule.createElement(FoundationModule.Text, {
			Text = "Notification: a non-blocking message that appears briefly, mostly system-triggered, and auto-dismisses. A Peripheral transient, lowest in that region and distinct from Snackbar. One shows at a time, the rest queue. Top right, or top centre in a portrait viewport below Medium. Hover pauses it and shows the close control for the mouse; a touch swipe up or right dismisses it. It draws above Sheets and Dialogs and below a Snackbar. These buttons publish the platform's ToastNotification messages (MessageBusService); ImagePile, snooze, countdown and the rest are O3c2.",
			tag = "size-full-0 auto-y text-body-medium content-default data-testid=MockNotificationBlurb",
			TextWrapped = true,
			LayoutOrder = 1,
			TextXAlignment = Enum.TextXAlignment.Left
		}),
		MarginFixture = TypedReactModule.createElement(MarginFixtureModule, {
			layoutOrder = 2,
			popover = UseViewModelModuleResult(ViewModel.marginPopover),
			menu = UseViewModelModuleResult(ViewModel.marginMenu)
		}),
		ShowNotification = TypedReactModule.createElement(FoundationModule.Button, {
			text = "Show Notification",
			LayoutOrder = 3,
			onActivated = ViewModel.onShowNotification
		}),
		ShowTwo = TypedReactModule.createElement(FoundationModule.Button, {
			text = "Show two (queue)",
			LayoutOrder = 4,
			onActivated = ViewModel.onShowTwo
		}),
		ShowWithActions = TypedReactModule.createElement(FoundationModule.Button, {
			text = "Show with actions",
			LayoutOrder = 5,
			onActivated = ViewModel.onShowWithActions
		}),
		ShowWithSnackbar = TypedReactModule.createElement(FoundationModule.Button, {
			text = "Notification and a Snackbar",
			LayoutOrder = 6,
			onActivated = ViewModel.onShowWithSnackbar
		}),
		ShowOverDialog = TypedReactModule.createElement(FoundationModule.Button, {
			text = "Open a Dialog, then a Notification",
			LayoutOrder = 7,
			onActivated = ViewModel.onShowOverDialog
		})
	})
end