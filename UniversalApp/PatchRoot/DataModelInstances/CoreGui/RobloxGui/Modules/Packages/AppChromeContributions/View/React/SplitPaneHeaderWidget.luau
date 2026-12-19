local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return function(p1)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	local LayoutMode = p1.shell.layoutMode
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "row align-y-center size-0-full auto-x padding-left-xsmall"
	}, {
		DividerContainer = TypedReactModule.createElement(FoundationModule.View, { tag = "size-0-600 auto-x", LayoutOrder = 1 }, {
			Divider = TypedReactModule.createElement(FoundationModule.Divider, {
				orientation = FoundationModule.Enums.Orientation.Vertical
			})
		}),
		ButtonSlot = TypedReactModule.createElement(FoundationModule.View, {
			tag = "size-1000-1000 padding-left-xsmall",
			LayoutOrder = 2
		}, {
			Button = TypedReactModule.createElement(FoundationModule.IconButton, {
				testId = "open-split-pane-button",
				icon = FoundationModule.Enums.IconName.RectangleRightPaneChevronLeft,
				variant = FoundationModule.Enums.ButtonVariant.Utility,
				size = FoundationModule.Enums.InputSize.Medium,
				onActivated = TypedReactModule.useCallback(function()
					-- upvalues: LayoutMode (copy)
					LayoutMode.toggleSupportPaneMode("collapsed")
				end, { LayoutMode })
			})
		})
	})
end