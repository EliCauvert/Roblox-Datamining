-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local ReactModule = require(AvatarExperienceProfilePictureEditor.Parent.React)
local _ = require(script.Parent.VirtualizedFeedView)
local _ = require(script.Parent.AssetPickerTile)
local GetGridMetricsModule = require(AvatarExperienceProfilePictureEditor.Utils.getGridMetrics)

return function(Frame)
	-- upvalues: ReactModule (copy), GetGridMetricsModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(Frame.initialContainerWidth)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: GetGridMetricsModule (upval), UseStateResult (copy), Frame (copy)
		return GetGridMetricsModule({
			containerWidth = UseStateResult,
			minTileSize = Frame.minTileSize,
			gap = Frame.gap,
			horizontalPadding = Frame.horizontalPadding,
			strokeInset = Frame.strokeInset
		})
	end, {
		UseStateResult,
		Frame.minTileSize,
		Frame.gap,
		Frame.horizontalPadding,
		Frame.strokeInset
	})
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: Frame (copy), UseMemoResult (copy)
		local T = {}
		
		for i, Item in Frame.items do
			local NewFlooredItemsPerRow = math.floor((i - 1) / UseMemoResult.itemsPerRow) + 1
			local List = T[NewFlooredItemsPerRow]
			
			if List == nil then
				List = {}
				T[NewFlooredItemsPerRow] = List
			end
			table.insert(List, Item)
		end
		return T
	end, { Frame.items, UseMemoResult.itemsPerRow })
	local UseResult = ReactModule.useCallback(function(p1)
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(p1)
	end, {})
	local UseRefResult = ReactModule.useRef(nil)
	
	return {
		rows = UseMemoResult1,
		itemsPerRow = UseMemoResult.itemsPerRow,
		gap = Frame.gap,
		selectedId = Frame.selectedId,
		onSelect = Frame.onSelect,
		onDetailsActivated = Frame.onDetailsActivated,
		labels = Frame.labels,
		onContainerWidthChanged = UseResult,
		onEndReached = ReactModule.useCallback(function()
			-- upvalues: Frame (copy), UseRefResult (copy)
			if Frame.hasMoreItems and not Frame.isLoadingMore and not Frame.hasLoadMoreError and UseRefResult.current ~= Frame.items then
				UseRefResult.current = Frame.items
				Frame.onMoreItems()
			end
		end, {
			Frame.items,
			Frame.hasMoreItems,
			Frame.isLoadingMore,
			Frame.hasLoadMoreError,
			Frame.onMoreItems
		}),
		isLoadingMore = Frame.isLoadingMore,
		hasLoadMoreError = Frame.hasLoadMoreError,
		onRetryLoadMore = Frame.onRetryLoadMore,
		listHeaderComponent = Frame.listHeaderComponent,
		listFooterComponent = Frame.listFooterComponent,
		horizontalPadding = Frame.horizontalPadding + Frame.strokeInset,
		LayoutOrder = Frame.LayoutOrder
	}
end