local Parent = script:FindFirstAncestor("CollectionViewsDev").Parent.Parent
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)
local ItemListOfModule = require(Parent.CollectionViews.itemListOf)

return function()
	-- upvalues: ConstantGetterModule (copy), ItemListOfModule (copy)
	local t = {}
	
	for i = 1, 6 do
		t[i] = { index = i, ref = function() end }
	end
	local List = {}
	
	for i1 = 1, 2 do
		table.insert(List, {
			kind = "band",
			estimatedHeight = 152,
			key = "grid:band" .. tostring(i1),
			firstIndex = i1,
			lastIndex = i1,
			gapBefore = if i1 > 1 then 12 else nil
		})
	end
	return {
		testId = ConstantGetterModule(nil),
		Position = ConstantGetterModule(nil),
		LayoutOrder = ConstantGetterModule(nil),
		ZIndex = ConstantGetterModule(nil),
		containerRef = ConstantGetterModule(nil),
		getItemHeight = ConstantGetterModule(function(p1: number): number
			return p1 + 40
		end),
		subtitle = ConstantGetterModule(nil),
		tooltipInfoText = ConstantGetterModule(nil),
		header = ConstantGetterModule(nil),
		headerMenu = ConstantGetterModule(nil),
		headerTag = ConstantGetterModule(nil),
		hasHeaderAction = ConstantGetterModule(false),
		hideHeaderButton = ConstantGetterModule(true),
		itemsPerRow = ConstantGetterModule(3),
		containerWidth = ConstantGetterModule(ConstantGetterModule(360)),
		highestPossibleRow = ConstantGetterModule(2),
		itemRecords = ConstantGetterModule((ItemListOfModule(t))),
		listRows = ConstantGetterModule(List),
		onMountBand = function()
			return function() end
		end,
		showMoreText = ConstantGetterModule("Show More"),
		isBandBound = ConstantGetterModule(function(_, _): boolean
			return true
		end),
		boundBandsChanges = ConstantGetterModule(function(): number
			return 0
		end),
		geometry = ConstantGetterModule({
			itemWidth = 112,
			itemHeight = 152,
			gutter = 12,
			rowGap = 12
		}),
		isItemBound = ConstantGetterModule(function(_, _): boolean
			return true
		end),
		hasBoundBands = ConstantGetterModule(function(): boolean
			return true
		end),
		isDrawnAsList = ConstantGetterModule(function(): boolean
			return false
		end),
		totalRowCount = ConstantGetterModule(2),
		shownRowCount = ConstantGetterModule(2),
		hasMoreRows = ConstantGetterModule(false),
		focusTarget = ConstantGetterModule(nil),
		focusTargetIndex = ConstantGetterModule(nil),
		onFocusTargetTaken = function() end,
		onRevealMore = function()
			return nil
		end,
		onContainerSizeChanged = function() end,
		onActivateHeader = function() end,
		onActivateInfoIcon = function() end
	}
end