local ListContentTagsModule = require(script:FindFirstAncestor("SduiVerticalFeed").Parent.SduiVerticalFeed.listContentTags)

return table.freeze({
	inputs = function(p1, p2)
		-- upvalues: ListContentTagsModule (copy)
		local PropsResult = p1.props(p2)
		local SduiContextResult = p1.sduiContext(p2)
		
		return {
			sduiContext = SduiContextResult,
			debugName = PropsResult.debugName,
			feedItems = PropsResult.feedItems,
			contentTag = PropsResult.contentTag,
			defaultContentTag = PropsResult.defaultContentTag,
			stickyItems = PropsResult.stickyItems,
			stickyContentTag = ListContentTagsModule.stickyContentTagOf({
				stickyContentTag = PropsResult.stickyContentTag,
				defaultStickyContentTag = PropsResult.defaultStickyContentTag
			}),
			stickyBackgroundStyle = PropsResult.stickyBackgroundStyle,
			stickyPaddingTop = PropsResult.stickyPaddingTop,
			stickyPaddingBottom = PropsResult.stickyPaddingBottom,
			gapBetweenStickyItems = PropsResult.gapBetweenStickyItems,
			gapAfterStickyItems = PropsResult.gapAfterStickyItems,
			impressionsTag = ListContentTagsModule.impressionsTagOf({ impressionsTag = PropsResult.impressionsTag }, SduiContextResult.routeName, SduiContextResult.appPage),
			selectionBehaviorLeft = PropsResult.selectionBehaviorLeft,
			selectionBehaviorRight = PropsResult.selectionBehaviorRight,
			refreshSignal = PropsResult.refreshSignal,
			onRefresh = PropsResult.onRefresh,
			gapBetweenFeedItems = PropsResult.gapBetweenFeedItems,
			samePoolFeedItemGap = PropsResult.samePoolFeedItemGap,
			gapAfterFirstFeedItem = PropsResult.gapAfterFirstFeedItem,
			feedTopMargin = PropsResult.feedTopMargin,
			pageBottomPadding = PropsResult.pageBottomPadding,
			enableBackToTop = PropsResult.enableBackToTop,
			scrollPerformanceIntervalName = PropsResult.scrollPerformanceIntervalName,
			initialNumToRender = PropsResult.initialNumToRender,
			progressiveFillRate = PropsResult.progressiveFillRate,
			progressiveFillIntervalMs = PropsResult.progressiveFillIntervalMs,
			progressiveFillOnScroll = PropsResult.progressiveFillOnScroll,
			thresholdFromEnd = PropsResult.thresholdFromEnd,
			onScrollToEnd = PropsResult.onScrollToEnd,
			defaultFocusRef = PropsResult.defaultFocusRef,
			layoutOrder = PropsResult.layoutOrder,
			backgroundStyle = PropsResult.backgroundStyle,
			isRootFeed = p1.inherited(p2).verticalScrollingFrameRef == nil
		}
	end
})