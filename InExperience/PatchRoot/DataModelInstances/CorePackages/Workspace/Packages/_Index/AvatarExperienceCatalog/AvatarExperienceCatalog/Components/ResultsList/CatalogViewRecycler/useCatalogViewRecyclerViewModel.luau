-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local ReactModule = require(Parent.React)
local UseTokensFunction = require(Parent.Foundation).Hooks.useTokens
local _ = require(Parent.AppCommonLib)
local _ = require(Parent.AvatarExperienceUIKit.RecycledFeedTypes)
local ConstantsModule = require(AvatarExperienceCatalog.Constants)
local CatalogViewRecyclerRowsModule = require(script.Parent.CatalogViewRecyclerRows)
local CatalogViewRecyclerRowViewsModule = require(script.Parent.CatalogViewRecyclerRowViews)
local _ = require(script.Parent.CatalogViewRecyclerTypes)
local AXCatalogViewRecyclerOverscan = game:DefineFastInt("AXCatalogViewRecyclerOverscan", 2)

return function(Current)
	-- upvalues: ReactModule (copy), UseTokensFunction (copy), CatalogViewRecyclerRowsModule (copy), CatalogViewRecyclerRowViewsModule (copy), AXCatalogViewRecyclerOverscan (copy), ConstantsModule (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseRefResult2 = ReactModule.useRef(Current)
	UseRefResult2.current = Current
	local UseTokensResult = UseTokensFunction()
	local NewItemHeight = if Current.itemHeight == nil then nil else Current.itemHeight + UseTokensResult.Size.Size_400
	local UseRefResult3 = ReactModule.useRef(nil)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: CatalogViewRecyclerRowsModule (upval), Current (copy), UseRefResult3 (copy)
		return CatalogViewRecyclerRowsModule.buildCatalogFeedItems(Current.renderInfo, Current.listHeaderComponent, Current.listFooterComponent, UseRefResult3.current)
	end, {
		Current.renderInfo,
		Current.listHeaderComponent,
		Current.listFooterComponent
	})
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseRefResult3 (copy), UseMemoResult (copy)
		UseRefResult3.current = UseMemoResult
	end, { UseMemoResult })
	local UseRefResult4 = ReactModule.useRef(nil)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult4 (copy)
		if UseRefResult4.current then
			UseRefResult4.current:Disconnect()
			UseRefResult4.current = nil
		end
	end, {})
	local UseResult1 = ReactModule.useCallback(function(Current)
		-- upvalues: UseResult (copy), UseRefResult1 (copy), UseRefResult4 (copy), UseRefResult2 (copy)
		UseResult()
		UseRefResult1.current = Current
		
		if Current ~= nil then
			UseRefResult4.current = Current:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
				-- upvalues: UseRefResult2 (upval), Current (copy)
				local OnScrollFunction: (any) -> () = UseRefResult2.current.onScroll
				
				if OnScrollFunction then
					OnScrollFunction(Current.CanvasPosition.Y)
				end
			end)
			local OnScrollingFrameChangedFunction: (any) -> () = UseRefResult2.current.onScrollingFrameChanged
			
			if OnScrollingFrameChangedFunction then
				OnScrollingFrameChangedFunction(Current)
			end
		end
	end, { UseResult })
	ReactModule.useEffect(function()
		-- upvalues: UseResult (copy)
		return UseResult
	end, { UseResult })
	ReactModule.useImperativeHandle(Current.flatListRef, function()
		-- upvalues: UseRefResult (copy), UseRefResult1 (copy)
		return {
			scrollToOffset = function(_, Animated)
				-- upvalues: UseRefResult (upval)
				local Current = UseRefResult.current
				
				if Current then
					Current.scrollToOffset(Animated.offset or 0, Animated.animated)
				end
			end,
			getNativeScrollRef = function(_)
				-- upvalues: UseRefResult1 (upval)
				return { _nativeRef = UseRefResult1 }
			end,
			captureScrollAnchorSnapshot = function(_)
				-- upvalues: UseRefResult (upval)
				local Current = UseRefResult.current
				
				return if Current then Current.captureScrollAnchorSnapshot() else nil
			end,
			restoreScrollAnchorSnapshot = function(_, p1)
				-- upvalues: UseRefResult (upval)
				local Current = UseRefResult.current
				
				return if Current then Current.restoreScrollAnchorSnapshot(p1) else false
			end
		}
	end, {})
	
	return {
		propagateEstimates = false,
		hideUntilMeasured = false,
		clipsDescendants = false,
		clearRemovedRows = true,
		tag = "data-testid=catalog-view-recycler",
		items = UseMemoResult.items,
		rowViews = CatalogViewRecyclerRowViewsModule.rowViews,
		estimatedRowLength = NewItemHeight,
		overscan = AXCatalogViewRecyclerOverscan,
		onEndReached = Current.onEndReached,
		endReachedThreshold = Current.onEndReachedThreshold,
		requestImpressionsSignal = Current.requestImpressionsSignal,
		scrollingFrameRef = UseResult1,
		feedRef = UseRefResult,
		scrollingFrameName = ConstantsModule.CATALOG_SCROLLING_FRAME_NAME,
		scrollingEnabled = Current.scrollingEnabled
	}
end