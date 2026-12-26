-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ViewRecyclerModule = require(Parent.ViewRecycler)
local CommentsListItemsModule = require(script.Parent.CommentsListItems)
local CommentsListRowContextModule = require(script.Parent.CommentsListRowContext)
local _ = require(script.Parent.Parent.Rows.CommentRowTypes)
local FFlagMomentsCommentsAttachSheetScrollerModule = require(Moments.Flags.FFlagMomentsCommentsAttachSheetScroller)

local function AttachedCommentsListView(p1)
	-- upvalues: ReactModule (copy), CommentsListRowContextModule (copy), ViewRecyclerModule (copy), CommentsListItemsModule (copy)
	return ReactModule.createElement(CommentsListRowContextModule.CommentsListRowContext.Provider, { value = p1.row }, {
		List = ReactModule.createElement(ViewRecyclerModule.VirtualList, {
			overscan = 2,
			endReachedThreshold = 240,
			autoScrollThreshold = 33,
			scrollingFrame = p1.scrollingFrame,
			data = p1.data,
			layout = p1.layout,
			axis = ViewRecyclerModule.Axis.Y,
			itemType = CommentsListItemsModule.getItemType,
			onEndReached = p1.onEndReached,
			onViewportChanged = p1.onViewportChanged,
			onContentLengthChanged = p1.onContentLengthChanged,
			onVisibleRangeChanged = p1.onVisibleRangeChanged,
			onScrollOffsetChanged = p1.onScrollOffsetChanged,
			onVisibleItemsPresented = p1.onVisibleItemsPresented,
			autoScrollOnChange = ViewRecyclerModule.AutoScrollPolicy.WhenAtStart,
			scrollingFrameRef = p1.listScrollingFrameRef,
			listRef = p1.listRef
		})
	})
end

return function(p1)
	-- upvalues: FFlagMomentsCommentsAttachSheetScrollerModule (copy), ReactModule (copy), AttachedCommentsListView (copy), FoundationModule (copy), CommentsListRowContextModule (copy), ViewRecyclerModule (copy), CommentsListItemsModule (copy)
	if FFlagMomentsCommentsAttachSheetScrollerModule then
		return ReactModule.createElement(AttachedCommentsListView, p1)
	else
		local _UDim = UDim.new(0, p1.rowBleed * -2)
		
		return ReactModule.createElement(FoundationModule.View, {
			testId = "moments-comments-list",
			Size = UDim2.fromScale(1, 1),
			padding = { left = _UDim, right = _UDim }
		}, {
			Rows = ReactModule.createElement(CommentsListRowContextModule.CommentsListRowContext.Provider, { value = p1.row }, {
				List = ReactModule.createElement(ViewRecyclerModule.VirtualList, {
					overscan = 2,
					endReachedThreshold = 240,
					autoScrollThreshold = 33,
					data = p1.data,
					layout = p1.layout,
					axis = ViewRecyclerModule.Axis.Y,
					itemType = CommentsListItemsModule.getItemType,
					onEndReached = p1.onEndReached,
					onViewportChanged = p1.onViewportChanged,
					onContentLengthChanged = p1.onContentLengthChanged,
					onVisibleRangeChanged = p1.onVisibleRangeChanged,
					onScrollOffsetChanged = p1.onScrollOffsetChanged,
					autoScrollOnChange = ViewRecyclerModule.AutoScrollPolicy.WhenAtStart,
					scrollingFrameRef = p1.listScrollingFrameRef,
					listRef = p1.listRef,
					scrollingFrameProps = {
						Name = "MomentsCommentsListScrollingFrame",
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						ScrollBarThickness = 0,
						Selectable = false,
						ScrollingEnabled = p1.isScrollingEnabled
					}
				})
			})
		})
	end
end