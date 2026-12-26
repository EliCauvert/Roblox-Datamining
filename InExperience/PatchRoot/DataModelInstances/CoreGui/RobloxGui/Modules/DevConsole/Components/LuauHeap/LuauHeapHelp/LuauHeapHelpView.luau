-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local Packages = game:GetService("CorePackages").Packages
local ReactModule = require(Packages.React)
local FoundationModule = require(Packages.Foundation)

return function(p1)
	-- upvalues: ReactModule (copy), FoundationModule (copy)
	local Element = ReactModule.createElement(FoundationModule.IconButton, {
		testId = "--luau-heap-help-button",
		icon = FoundationModule.Enums.IconName.CircleI,
		size = FoundationModule.Enums.InputSize.XSmall,
		variant = FoundationModule.Enums.ButtonVariant.Utility,
		onActivated = p1.onToggle,
		ref = p1.anchorRef
	})
	
	return ReactModule.createElement(FoundationModule.Popover.Root, { testId = "--luau-heap-help", isOpen = p1.isOpen }, {
		Trigger = if p1.isOpen then Element else ReactModule.createElement(FoundationModule.Tooltip, {
			testId = "--luau-heap-help-tooltip",
			title = `About {p1.title}`,
			side = FoundationModule.Enums.PopoverSide.Bottom,
			align = FoundationModule.Enums.PopoverAlign.End
		}, { Button = Element }),
		Anchor = ReactModule.createElement(FoundationModule.Popover.Anchor, { anchorRef = p1.anchorRef }),
		Content = ReactModule.createElement(FoundationModule.Popover.Content, {
			hasArrow = false,
			side = FoundationModule.Enums.PopoverSide.Bottom,
			align = FoundationModule.Enums.PopoverAlign.End,
			onPressedOutside = p1.onClose,
			ref = p1.focusRef
		}, {
			Body = ReactModule.createElement(FoundationModule.View, {
				tag = "col gap-small auto-y padding-medium",
				Size = UDim2.fromOffset(p1.width, 0)
			}, {
				Header = ReactModule.createElement(FoundationModule.View, {
					tag = "row align-y-center gap-small size-full-0 auto-y",
					LayoutOrder = 1
				}, {
					Title = ReactModule.createElement(FoundationModule.Text, {
						tag = "fill size-0-0 auto-y text-label-small text-wrap text-align-x-left content-default",
						LayoutOrder = 1,
						Text = p1.title
					}),
					Close = if p1.showClose then ReactModule.createElement(FoundationModule.IconButton, {
						LayoutOrder = 2,
						testId = "--luau-heap-help-close",
						icon = FoundationModule.Enums.IconName.X,
						size = FoundationModule.Enums.InputSize.XSmall,
						variant = FoundationModule.Enums.ButtonVariant.Utility,
						onActivated = p1.onClose
					}) else nil
				}),
				Explanation = ReactModule.createElement(FoundationModule.ScrollView, {
					LayoutOrder = 2,
					testId = "--luau-heap-help-explanation",
					Size = UDim2.new(1, 0, 0, p1.textHeight),
					scroll = {
						AutomaticCanvasSize = Enum.AutomaticSize.Y,
						CanvasSize = UDim2.fromOffset(0, p1.contentHeight),
						ScrollingDirection = Enum.ScrollingDirection.Y
					},
					selection = { Selectable = true },
					scrollingFrameRef = p1.scrollRef,
					layout = {
						FillDirection = Enum.FillDirection.Vertical,
						SortOrder = Enum.SortOrder.LayoutOrder
					}
				}, {
					Text = ReactModule.createElement(FoundationModule.Text, {
						tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left text-align-y-top content-default",
						Text = p1.text
					})
				})
			})
		})
	})
end