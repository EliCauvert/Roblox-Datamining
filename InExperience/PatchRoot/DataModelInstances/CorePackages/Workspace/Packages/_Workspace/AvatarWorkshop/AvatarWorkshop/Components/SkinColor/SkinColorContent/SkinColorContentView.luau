local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local FFlagAvatarWorkshopGamepadSupportModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopGamepadSupport)
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local ItemSlotsLayoutContextModule = require(AvatarWorkshop.Components.Layouts.ItemSlotsLayoutContext)
local SkinColorSliderModule = require(AvatarWorkshop.Components.SkinColor.SkinColorSlider)
local SkinColorSwatchModule = require(AvatarWorkshop.Components.SkinColor.SkinColorSwatch)
local VirtualizedGridModule = require(AvatarWorkshop.Components.VirtualizedGrid.VirtualizedGrid)
local _ = require(script.Parent.SkinColorContentTypes)
local View = FoundationModule.View
local Divider = FoundationModule.Divider
local UseTokensFunction = FoundationModule.Hooks.useTokens

return function(p1)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), ItemSlotsLayoutContextModule (copy), SkinColorSwatchModule (copy), View (copy), Divider (copy), SkinColorSliderModule (copy), VirtualizedGridModule (copy), FFlagAvatarWorkshopGamepadSupportModule (copy)
	local UseContextResult = ReactModule.useContext(ItemSlotsLayoutContextModule)
	
	return ReactModule.createElement(View, { tag = "size-full", testId = "SkinColorContentView" }, {
		SwatchList = ReactModule.createElement(View, { tag = "size-full" }, {
			Grid = ReactModule.createElement(VirtualizedGridModule, {
				data = p1.swatchItems,
				fallbackNumColumns = p1.fallbackNumColumns,
				minItemWidth = p1.minItemWidth,
				minColumns = p1.minColumns,
				lastMeasuredGridWidth = p1.lastMeasuredGridWidth,
				onGridWidthChanged = p1.onGridWidthChanged,
				rowGap = p1.rowGap,
				columnGap = p1.columnGap,
				contentPaddingTop = UseTokensFunction().Padding.XSmall + UseContextResult.contentInsetTop,
				onScroll = UseContextResult.onContentScrolled,
				selectionInsetTop = if FFlagAvatarWorkshopGamepadSupportModule then UseContextResult.contentInsetTop else nil,
				renderItem = function(p2, _)
					-- upvalues: ReactModule (upval), SkinColorSwatchModule (upval)
					return ReactModule.createElement(SkinColorSwatchModule, {
						color = p2.color,
						isSelected = p2.isSelected,
						onActivated = p2.onActivated
					})
				end,
				keyExtractor = function(p2)
					return p2.id
				end,
				ListFooterSlot = ReactModule.createElement(View, {
					tag = "col gap-medium size-full-0 auto-y padding-x-xsmall padding-top-medium"
				}, {
					Divider = ReactModule.createElement(Divider, { LayoutOrder = 1 }),
					ColorSlider = ReactModule.createElement(SkinColorSliderModule, {
						LayoutOrder = 2,
						value = p1.sliderValue,
						colorSequence = p1.colorSequence,
						onValueChanged = p1.onSliderValueChanged,
						onDragEnded = p1.onSliderDragEnded
					})
				})
			})
		})
	})
end