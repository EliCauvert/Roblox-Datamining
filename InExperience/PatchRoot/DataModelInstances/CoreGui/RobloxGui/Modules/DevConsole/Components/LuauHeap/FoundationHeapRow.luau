-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local CorePackages = game:GetService("CorePackages")
local ReactModule = require(CorePackages.Packages.React)
local FoundationModule = require(CorePackages.Packages.Foundation)
local FoundationHeapCellModule = require(script.Parent.FoundationHeapCell)

return function(p1)
	-- upvalues: ReactModule (copy), FoundationModule (copy), FoundationHeapCellModule (copy)
	local Element = ReactModule.createElement(FoundationModule.Text, {
		Text = p1.name,
		ref = p1.nameRef,
		Size = if p1.tooltipText then UDim2.fromOffset((p1.nameSize or Vector2.zero).X, (p1.nameSize or Vector2.zero).Y) else nil,
		tag = {
			["text-caption-small text-no-wrap text-align-x-left text-truncate-end content-default"] = true,
			["size-full"] = p1.tooltipText == nil
		}
	})
	local Values = p1.values or {}
	local Data = {
		Name = ReactModule.createElement(FoundationHeapCellModule, { column = 1, columnCount = #Values + 1 }, {
			Content = ReactModule.createElement(FoundationModule.View, { tag = "row align-y-center size-full" }, {
				Indent = if p1.depth and p1.depth > 0 then ReactModule.createElement(FoundationModule.View, {
					LayoutOrder = 1,
					Size = UDim2.new(0, p1.depth * p1.tokens.Padding.Medium, 1, 0)
				}) else nil,
				Chevron = if p1.reserveChevron then ReactModule.createElement(FoundationModule.View, {
					tag = "row align-y-center size-400-full",
					LayoutOrder = 2
				}, {
					Icon = if p1.isExpandable then ReactModule.createElement(FoundationModule.Icon, {
						name = if p1.isExpanded then FoundationModule.Enums.IconName.ChevronSmallDown else FoundationModule.Enums.IconName.ChevronSmallRight,
						size = FoundationModule.Enums.IconSize.XSmall
					}) else nil
				}) else nil,
				Label = ReactModule.createElement(FoundationModule.View, {
					tag = "fill size-0-full",
					LayoutOrder = 3,
					onAbsoluteSizeChanged = p1.onNameSizeChanged
				}, {
					Text = if p1.tooltipText then ReactModule.createElement(FoundationModule.Tooltip, {
						title = "",
						hasArrow = false,
						testId = "--luau-heap-row-tooltip",
						text = p1.tooltipText,
						side = FoundationModule.Enums.PopoverSide.Bottom
					}, { Text = Element }) else Element
				})
			})
		})
	}
	
	for i, Value in Values do
		Data[tostring(i)] = ReactModule.createElement(FoundationHeapCellModule, { column = i + 1, columnCount = #Values + 1, text = Value })
	end
	return ReactModule.createElement(FoundationModule.View, {
		tag = "col size-full-500",
		Size = p1.size,
		LayoutOrder = p1.layoutOrder
	}, {
		Divider = if p1.hasDivider == false then nil else ReactModule.createElement(FoundationModule.Divider, { LayoutOrder = 1 }),
		Content = ReactModule.createElement(FoundationModule.View, {
			tag = "row fill size-full-0",
			LayoutOrder = 2,
			onActivated = p1.onActivated,
			selection = { Selectable = p1.onActivated ~= nil },
			stateLayer = {}
		}, Data)
	})
end