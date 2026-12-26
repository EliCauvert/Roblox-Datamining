-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.1ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local ViewRecyclerModule = require(Parent.ViewRecycler)
local CommentsListFooterViewModule = require(script.Parent.Parent.CommentsListFooterView)
local CommentRowContainerModule = require(script.Parent.Parent.Rows.CommentRow.CommentRowContainer)
local _ = require(script.Parent.Parent.Rows.CommentRowTypes)
local CommentsReadOnlyNoticeViewModule = require(Moments.Components.Comments.Panel.CommentsReadOnlyNoticeView)
local PendingCommentRowViewModule = require(script.Parent.Parent.Rows.PendingCommentRowView)
local _ = require(Moments.Components.Comments.GetCommentCollectionStore.CommentCollectionTypes)
local FFlagMomentsCommentsAttachSheetScrollerModule = require(Moments.Flags.FFlagMomentsCommentsAttachSheetScroller)
local FFlagMomentsEngagementToastsModule = require(Moments.Flags.FFlagMomentsEngagementToasts)
local UseCommentsListRowFunction = require(script.Parent.CommentsListRowContext).useCommentsListRow
local SizeFull0AutoYPaddingXMedium: string = if FFlagMomentsCommentsAttachSheetScrollerModule then "size-full-0 auto-y padding-x-medium" else "size-full-0 auto-y padding-x-small"
local SizeFull0AutoYPaddingXXlarge: string = if FFlagMomentsCommentsAttachSheetScrollerModule then "size-full-0 auto-y padding-x-xlarge" else "size-full-0 auto-y padding-x-large"
local Data = {
	readiness = ViewRecyclerModule.RecyclableViewReadiness.ReadyOnCommit
}
local Frozen = table.freeze({
	comment = ViewRecyclerModule.createRecyclableView(function(p1)
		-- upvalues: SignalsReactModule (copy), UseCommentsListRowFunction (copy), ReactModule (copy), FoundationModule (copy), SizeFull0AutoYPaddingXMedium (copy), CommentRowContainerModule (copy), FFlagMomentsEngagementToastsModule (copy)
		local UseSignalStateResult = SignalsReactModule.useSignalState(p1.itemSignal)
		local UseCommentsListRowResult = UseCommentsListRowFunction()
		
		if UseSignalStateResult.type == "comment" then
			return ReactModule.createElement(FoundationModule.View, { tag = SizeFull0AutoYPaddingXMedium }, {
				Row = ReactModule.createElement(CommentRowContainerModule, {
					feedItemId = UseCommentsListRowResult.feedItemId,
					commentId = UseSignalStateResult.commentId,
					text = UseSignalStateResult.text,
					createdAt = UseSignalStateResult.createdAt,
					viewerUsername = UseCommentsListRowResult.viewerUsername,
					thumbsUpEmoteId = UseCommentsListRowResult.thumbsUpEmoteId,
					creatorEnabled = UseCommentsListRowResult.creatorEnabled,
					viewerCanWrite = UseCommentsListRowResult.viewerCanWrite,
					scrollingFrameRef = UseCommentsListRowResult.scrollingFrameRef,
					avatarBackgroundStyle = UseCommentsListRowResult.avatarBackgroundStyle,
					onToggleReaction = UseCommentsListRowResult.onToggleReaction,
					onAddReaction = UseCommentsListRowResult.onAddReaction,
					onReportComment = UseCommentsListRowResult.onReportComment,
					onBlockCommentAuthor = UseCommentsListRowResult.onBlockCommentAuthor,
					onDeleteComment = UseCommentsListRowResult.onDeleteComment,
					isExpanded = UseSignalStateResult.isExpanded,
					onToggleExpanded = UseCommentsListRowResult.onToggleCommentExpanded,
					translationState = UseSignalStateResult.translationState,
					onToggleTranslation = UseCommentsListRowResult.onToggleCommentTranslation,
					isPinned = if FFlagMomentsEngagementToastsModule then UseSignalStateResult.isPinned else nil
				})
			})
		else
			return nil
		end
	end, Data),
	pending = ViewRecyclerModule.createRecyclableView(function(p1)
		-- upvalues: SignalsReactModule (copy), UseCommentsListRowFunction (copy), ReactModule (copy), FoundationModule (copy), SizeFull0AutoYPaddingXMedium (copy), PendingCommentRowViewModule (copy)
		local UseSignalStateResult = SignalsReactModule.useSignalState(p1.itemSignal)
		local UseCommentsListRowResult = UseCommentsListRowFunction()
		
		if UseSignalStateResult.type == "pending" then
			local IsOutcomeUnknown = UseSignalStateResult.status == "OutcomeUnknown"
			
			return ReactModule.createElement(FoundationModule.View, { tag = SizeFull0AutoYPaddingXMedium }, {
				Row = ReactModule.createElement(PendingCommentRowViewModule, {
					rowKey = UseSignalStateResult.key,
					text = UseSignalStateResult.text,
					viewerUsername = UseCommentsListRowResult.viewerUsername,
					avatarBackgroundStyle = UseCommentsListRowResult.avatarBackgroundStyle,
					status = UseSignalStateResult.status,
					onRetry = if IsOutcomeUnknown then UseCommentsListRowResult.onRetryPendingSubmission else nil,
					onEdit = if IsOutcomeUnknown then UseCommentsListRowResult.onEditPendingSubmission else nil
				})
			})
		else
			return nil
		end
	end, Data),
	loadMore = ViewRecyclerModule.createRecyclableView(function(p1)
		-- upvalues: SignalsReactModule (copy), UseCommentsListRowFunction (copy), ReactModule (copy), FoundationModule (copy), SizeFull0AutoYPaddingXXlarge (copy), CommentsListFooterViewModule (copy)
		local UseSignalStateResult = SignalsReactModule.useSignalState(p1.itemSignal)
		local UseCommentsListRowResult = UseCommentsListRowFunction()
		
		if UseSignalStateResult.type == "loadMore" then
			return ReactModule.createElement(FoundationModule.View, { tag = SizeFull0AutoYPaddingXXlarge }, {
				Footer = ReactModule.createElement(CommentsListFooterViewModule, {
					status = UseSignalStateResult.status,
					onRetry = UseCommentsListRowResult.onRetryLoadMore
				})
			})
		else
			return nil
		end
	end),
	readOnlyNotice = ViewRecyclerModule.createRecyclableView(function(_)
		-- upvalues: ReactModule (copy), FoundationModule (copy), SizeFull0AutoYPaddingXXlarge (copy), CommentsReadOnlyNoticeViewModule (copy)
		return ReactModule.createElement(FoundationModule.View, { tag = SizeFull0AutoYPaddingXXlarge }, {
			Notice = ReactModule.createElement(CommentsReadOnlyNoticeViewModule)
		})
	end)
})

local function getItemType(p1, _)
	-- upvalues: Frozen (copy)
	local FrozenEntry = Frozen[p1.type]
	assert(FrozenEntry ~= nil, `CommentsListItems: unknown item type "{tostring(p4.type)}"`)
	
	return FrozenEntry
end

local function getItemKey(p1, _)
	return p1.key
end

local LoadMoreInfos = {}
local ReadOnlyNoticeInfo = { type = "readOnlyNotice", key = "footer:read-only-notice" }
table.freeze(ReadOnlyNoticeInfo)

return table.freeze({
	getItemType = getItemType,
	getItemKey = getItemKey,
	loadMore = function(Status)
		-- upvalues: LoadMoreInfos (copy)
		local LoadMoreInfo = LoadMoreInfos[Status]
		
		if LoadMoreInfo == nil then
			local LoadMoreInfo1 = {
				type = "loadMore",
				key = "footer:load-more",
				status = Status
			}
			table.freeze(LoadMoreInfo1)
			LoadMoreInfos[Status] = LoadMoreInfo1
			
			return LoadMoreInfo1
		else
			return LoadMoreInfo
		end
	end,
	readOnlyNotice = function()
		-- upvalues: ReadOnlyNoticeInfo (copy)
		return ReadOnlyNoticeInfo
	end
})