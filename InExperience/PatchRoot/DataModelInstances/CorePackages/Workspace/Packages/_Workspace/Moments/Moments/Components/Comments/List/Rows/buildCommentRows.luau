-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local _ = require(Parent.MomentsTypes)
local ShallowEqualFunction = require(Parent.Dash).shallowEqual
local CommentCollectionTypesModule = require(Moments.Components.Comments.GetCommentCollectionStore.CommentCollectionTypes)
local _ = require(script.Parent.CommentRowTypes)
local FFlagMomentsEngagementToastsModule = require(Moments.Flags.FFlagMomentsEngagementToasts)

local function reusePreviousRows(PreviousRows, List)
	-- upvalues: ShallowEqualFunction (copy)
	local T = {}
	
	for _, PreviousRow in PreviousRows do
		T[PreviousRow.key] = PreviousRow
	end
	local Enabled = #List == #PreviousRows
	
	for i, Value in List do
		local Entry = T[Value.key]
		
		if Entry ~= nil and ShallowEqualFunction(Entry, Value) then
			List[i] = Entry
		end
		Enabled = Enabled and List[i] == PreviousRows[i]
	end
	return if Enabled then PreviousRows else List
end

return function(p1)
	-- upvalues: CommentCollectionTypesModule (copy), FFlagMomentsEngagementToastsModule (copy), reusePreviousRows (copy)
	local State = p1.state
	local ResolveCommentFunction = p1.resolveComment
	local PreviousRows = p1.previousRows
	local ExpandedCommentIds = p1.expandedCommentIds
	local Translation = p1.translation
	local Buffer = table.create(#State.orderedCommentIds + (if State.pendingSubmission == nil then 0 else 1))
	local PendingSubmission = State.pendingSubmission
	
	if PendingSubmission ~= nil then
		table.insert(Buffer, {
			type = "pending",
			key = CommentCollectionTypesModule.pendingSentinel(PendingSubmission.clientRequestId),
			text = PendingSubmission.text,
			status = PendingSubmission.status
		})
	end
	for _, OrderedCommentId in State.orderedCommentIds do
		if not CommentCollectionTypesModule.isPendingSentinel(OrderedCommentId) then
			local ResolveCommentResult = ResolveCommentFunction(OrderedCommentId)
			local Text = if ResolveCommentResult == nil then "" else ResolveCommentResult.text or ""
			local TranslatedText = if ResolveCommentResult == nil then nil else ResolveCommentResult.translatedText
			local TranslationState: string? = nil
			
			if Translation ~= nil and TranslatedText ~= nil then
				if (Translation.toggledCommentIds[OrderedCommentId] == true) == Translation.showsTranslationByDefault then
					TranslationState = "Original"
				else
					TranslationState = "Translated"
					Text = TranslatedText
				end
			end
			table.insert(Buffer, {
				type = "comment",
				key = `comment:{OrderedCommentId}`,
				commentId = OrderedCommentId,
				text = Text,
				createdAt = if ResolveCommentResult == nil then "" else ResolveCommentResult.createdAt,
				isExpanded = ExpandedCommentIds ~= nil and ExpandedCommentIds[OrderedCommentId] == true,
				translationState = TranslationState,
				isPinned = FFlagMomentsEngagementToastsModule and State.pinnedCommentId == OrderedCommentId or nil
			})
		end
	end
	return if PreviousRows == nil then Buffer else reusePreviousRows(PreviousRows, Buffer)
end