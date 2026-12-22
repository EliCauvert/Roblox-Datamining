local Parent = script:FindFirstAncestor("MockBottomSheet").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return function(p1)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-medium data-testid=MockBottomSheetView"
	}, {
		Blurb = TypedReactModule.createElement(FoundationModule.Text, {
			Text = "Sheet (snap points): a routed transient rendered by Foundation Sheet, which here has snap points (50% and 100% of the viewport). It is a bottom sheet only on a small portrait viewport; otherwise Foundation picks a side sheet. Foundation chooses Bottom, Side or Center; the route declares only Sheet props. One Sheet is open at a time, below Dialog. Back, the backdrop and the close affordance dismiss it. The button opens this route again with host.showSheet (page-owned, replacing the open Sheet), the host's way to show a Sheet outside navigation.",
			tag = "size-full-0 auto-y text-body-medium content-default data-testid=MockBottomSheetBlurb",
			TextWrapped = true,
			LayoutOrder = 1,
			TextXAlignment = Enum.TextXAlignment.Left
		}),
		OpenViaHost = TypedReactModule.createElement(FoundationModule.Button, {
			text = "Open via host.showSheet",
			LayoutOrder = 2,
			onActivated = p1.viewModel.onOpenViaHost
		})
	})
end