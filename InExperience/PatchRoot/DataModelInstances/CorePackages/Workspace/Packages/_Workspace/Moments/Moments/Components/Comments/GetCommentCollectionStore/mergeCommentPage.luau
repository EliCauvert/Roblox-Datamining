-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local _ = require(script.Parent.CommentCollectionTypes)
local Config = {
	sessionHiddenCommentIds = {},
	recentlyBlockedAuthorIds = {}
}

return function(p1)
	-- upvalues: Config (copy)
	local Filters = p1.filters or Config
	local StickyPostedCommentIds = p1.stickyPostedCommentIds or {}
	local VisibleIdsBeforeReconciliation = p1.visibleIdsBeforeReconciliation or {}
	local T = {}
	local List = {}
	
	if p1.pendingSentinel ~= nil then
		table.insert(List, p1.pendingSentinel)
		T[p1.pendingSentinel] = true
	end
	for _, StickyPostedCommentId in StickyPostedCommentIds do
		if not T[StickyPostedCommentId] then
			table.insert(List, StickyPostedCommentId)
			T[StickyPostedCommentId] = true
		end
	end
	local PinnedCommentId = p1.pinnedCommentId
	
	if PinnedCommentId ~= nil and not T[PinnedCommentId] and Filters.sessionHiddenCommentIds[PinnedCommentId] ~= true then
		table.insert(List, PinnedCommentId)
		T[PinnedCommentId] = true
	end
	if not p1.replace then
		for _, ExistingId in p1.existingIds do
			if not T[ExistingId] then
				table.insert(List, ExistingId)
				T[ExistingId] = true
			end
		end
	end
	local AddedIds = {}
	
	for _, PageComment in p1.pageComments do
		if PageComment.status == "Active" and not T[PageComment.commentId] and Filters.sessionHiddenCommentIds[PageComment.commentId] ~= true then
			local UserId = if PageComment.author == nil then nil else PageComment.author.userId
			
			if UserId == nil or Filters.recentlyBlockedAuthorIds[UserId] ~= true then
				table.insert(List, PageComment.commentId)
				T[PageComment.commentId] = true
				
				if not VisibleIdsBeforeReconciliation[PageComment.commentId] then
					table.insert(AddedIds, PageComment.commentId)
				end
			end
		end
	end
	return {
		orderedCommentIds = List,
		addedIds = AddedIds,
		visibleCount = #AddedIds,
		shouldContinuePaging = p1.hasMore == true and #AddedIds == 0
	}
end