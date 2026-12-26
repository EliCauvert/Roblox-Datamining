-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local _ = require(Parent.MomentsTypes)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local FFlagMomentsCommentsRevealAfterMeasureModule = require(Moments.Flags.FFlagMomentsCommentsRevealAfterMeasure)
local FFlagMomentsCommentsAttachSheetScrollerModule = require(Moments.Flags.FFlagMomentsCommentsAttachSheetScroller)
local FFlagMomentsCommentLevelEventsModule = require(Moments.Flags.FFlagMomentsCommentLevelEvents)
local GetCommentCollectionStoreModule = require(Moments.Components.Comments.GetCommentCollectionStore)
local GetCommentsListCoordinatorModule = require(Moments.Components.Comments.List.getCommentsListCoordinator)
local _ = require(script.Parent.Parent.getCommentsPanelState)
local _ = require(script.Parent.CommentsPanelBodyView)
local UseVisibleContentHeightModule = require(script.Parent.useVisibleContentHeight)

return function(p1)
	-- upvalues: ReactModule (copy), GetCommentCollectionStoreModule (copy), SignalsReactModule (copy), GetCommentsListCoordinatorModule (copy), UseVisibleContentHeightModule (copy), FFlagMomentsCommentsRevealAfterMeasureModule (copy), FFlagMomentsCommentsAttachSheetScrollerModule (copy), FFlagMomentsCommentLevelEventsModule (copy)
	local FeedItemId = p1.feedItemId
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), FeedItemId (copy)
		return if p1.isOpen and FeedItemId ~= nil and FeedItemId ~= "" then { feedItemId = FeedItemId, sessionId = p1.sessionId } else nil
	end, { p1.isOpen, p1.sessionId, FeedItemId })
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local CommentCollectionStoreModule = GetCommentCollectionStoreModule(false)
	local FeedItemId1 = FeedItemId or ""
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: CommentCollectionStoreModule (copy), FeedItemId1 (copy)
		return CommentCollectionStoreModule.getState(FeedItemId1)
	end, { CommentCollectionStoreModule, FeedItemId1 })))
	local CommentsListCoordinatorModule = GetCommentsListCoordinatorModule(false)
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult (copy), CommentsListCoordinatorModule (copy), UseStateResult2 (copy)
		if UseMemoResult == nil then return end
		local AcquireSessionResult = CommentsListCoordinatorModule.acquireSession(UseMemoResult.feedItemId, UseMemoResult.sessionId)
		UseStateResult2(UseMemoResult)
		
		return AcquireSessionResult
	end, { CommentsListCoordinatorModule, UseMemoResult })
	local Comments = p1.comments
	local NoComments = Comments == nil or Comments.viewerCanRead
	local PendingSubmission = UseSignalStateResult.pendingSubmission
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult (copy), UseStateResult (copy), NoComments (copy), CommentsListCoordinatorModule (copy)
		if UseMemoResult ~= nil and UseStateResult == UseMemoResult and NoComments then
			CommentsListCoordinatorModule.ensureInitialLoad(UseMemoResult.feedItemId, UseMemoResult.sessionId)
		end
	end, {
		UseStateResult, CommentsListCoordinatorModule, UseMemoResult, NoComments,
		UseSignalStateResult.initialLoadStatus, UseSignalStateResult.loadMoreStatus,
		if PendingSubmission == nil then "" else PendingSubmission.clientRequestId,
		if PendingSubmission == nil then "" else PendingSubmission.status
	})
	local PanelState = p1.panelState
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult (copy), UseStateResult (copy), PanelState (copy), p1 (copy)
		if UseMemoResult ~= nil and UseStateResult == UseMemoResult and PanelState.shouldClose then
			p1.onClose()
		end
	end, {
		UseStateResult,
		p1.onClose,
		PanelState.shouldClose,
		UseMemoResult
	})
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: FeedItemId (copy), CommentsListCoordinatorModule (copy), p1 (copy)
		if FeedItemId ~= nil and FeedItemId ~= "" then
			CommentsListCoordinatorModule.retryInitial(FeedItemId, p1.sessionId)
		end
	end, { CommentsListCoordinatorModule, p1.sessionId, FeedItemId })
	local UseVisibleContentHeightModuleResult = UseVisibleContentHeightModule(p1.scrollingFrameRef, p1.actionsFrame)
	local IsListRevealed = true
	local UseResult1 = nil
	local RevealPlaceholdersVisible = nil
	
	if FFlagMomentsCommentsRevealAfterMeasureModule then
		local Text: string = `{FeedItemId or ""}:{p1.sessionId}`
		local UseStateResult1, UseStateResult2_1 = ReactModule.useState(nil)
		IsListRevealed = UseStateResult1 == Text
		local Callback = nil
		
		if FFlagMomentsCommentsAttachSheetScrollerModule then
			RevealPlaceholdersVisible, Callback = ReactModule.useBinding(true)
			ReactModule.useLayoutEffect(function()
				-- upvalues: IsListRevealed (ref), Callback (ref)
				if not IsListRevealed then
					Callback(true)
				end
			end, { IsListRevealed })
		end
		UseResult1 = ReactModule.useCallback(function()
			-- upvalues: Callback (ref), UseStateResult2_1 (copy), Text (copy)
			if Callback ~= nil then
				Callback(false)
			end
			UseStateResult2_1(Text)
		end, { Text })
		local HasFeedItemId: boolean = PanelState.contentState == "list" and FeedItemId ~= nil
		ReactModule.useEffect(function()
			-- upvalues: HasFeedItemId (copy), UseStateResult2_1 (copy)
			if not HasFeedItemId then
				UseStateResult2_1(nil)
			end
		end, { HasFeedItemId })
	end
	return {
		contentState = PanelState.contentState,
		isReadOnly = PanelState.isReadOnly,
		canRetryInitial = PanelState.canRetryInitial,
		feedItemId = FeedItemId,
		sessionId = p1.sessionId,
		stateMinHeight = UseVisibleContentHeightModuleResult,
		onRetryInitial = UseResult,
		isListRevealed = IsListRevealed,
		onListRevealed = UseResult1,
		scrollingFrame = if FFlagMomentsCommentsAttachSheetScrollerModule then p1.scrollingFrame else nil,
		revealPlaceholdersVisible = RevealPlaceholdersVisible,
		actionsFrame = if FFlagMomentsCommentLevelEventsModule then p1.actionsFrame else nil
	}
end