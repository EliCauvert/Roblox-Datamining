local Parent = script:FindFirstAncestor("MockCallOverlayCall").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local IconName = FoundationModule.Enums.IconName

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy), IconName (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	
	return if UseViewModelModuleResult(ViewModel.presentation) == nil then TypedReactModule.createElement(FoundationModule.View, { tag = "auto-xy data-testid=MockCallOverlayCallView" }) elseif UseViewModelModuleResult(ViewModel.presentation) == "collapsed" then TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full col align-x-center align-y-center gap-medium padding-small data-testid=MockCallOverlayCallView"
	}, {
		Avatar = TypedReactModule.createElement(FoundationModule.Avatar, {
			userId = 0,
			LayoutOrder = 1,
			size = FoundationModule.Enums.AvatarSize.Large
		}),
		Expand = TypedReactModule.createElement(FoundationModule.IconButton, {
			LayoutOrder = 2,
			testId = "MockCallOverlayExpand",
			icon = IconName.TwoArrowsFromCenter,
			onActivated = ViewModel.onExpand
		})
	}) else TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full col gap-medium padding-medium data-testid=MockCallOverlayCallView"
	}, {
		Header = TypedReactModule.createElement(FoundationModule.View, {
			tag = "size-full-0 auto-y row align-y-center flex-between",
			LayoutOrder = 1
		}, {
			Title = TypedReactModule.createElement(FoundationModule.Text, {
				Text = "CallOverlay (mock call)",
				tag = "auto-xy shrink text-truncate-end text-heading-small content-emphasis",
				LayoutOrder = 1
			}),
			Collapse = TypedReactModule.createElement(FoundationModule.IconButton, {
				LayoutOrder = 2,
				testId = "MockCallOverlayCollapse",
				icon = IconName.TwoArrowsToCenter,
				onActivated = ViewModel.onCollapse
			})
		}),
		OpenDialog = TypedReactModule.createElement(FoundationModule.Button, {
			text = "Open Dialog",
			LayoutOrder = 2,
			onActivated = ViewModel.onOpenDialog
		}),
		EndCall = TypedReactModule.createElement(FoundationModule.Button, {
			text = "End call",
			LayoutOrder = 3,
			variant = FoundationModule.Enums.ButtonVariant.Alert,
			onActivated = ViewModel.onEndCall
		})
	})
end