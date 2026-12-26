-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local Moments = script:FindFirstAncestor("Moments")
local _ = require(Moments.Components.Feed.FeedTypes)
local FFlagMomentsCommentLevelEventsModule = require(Moments.Flags.FFlagMomentsCommentLevelEvents)

local function defaultGenerateEventId()
	return game:GetService("HttpService"):GenerateGUID(false)
end

return function(Callback2, Tbl, MomentsSessionId, p1, Sink, p2)
	-- upvalues: defaultGenerateEventId (copy), FFlagMomentsCommentLevelEventsModule (copy)
	local Callback = p1 or os.clock
	local Callback1 = p2 or defaultGenerateEventId
	local Copy = table.clone(Tbl)
	local v1 = nil
	local Flag = false
	local Data = if FFlagMomentsCommentLevelEventsModule and Sink ~= nil then { sink = Sink, visibleComments = {}, openImpressions = {} } else nil
	
	local function syncImpressions()
		-- upvalues: Data (copy), v1 (ref), Flag (ref), Callback (copy), Copy (copy), Callback1 (copy)
		if Data == nil then return end
		local Sink = Data.sink
		local VisibleComments = Data.visibleComments
		local OpenImpressions = Data.openImpressions
		local NoFlag: boolean = v1 ~= nil and not Flag
		local CallbackResult = Callback()
		
		for CommentId, OpenImpression in OpenImpressions do
			if not NoFlag or VisibleComments[CommentId] == nil then
				OpenImpressions[CommentId] = nil
				Sink.logImpression({
					eventId = OpenImpression.eventId,
					commentId = CommentId,
					feedItemId = Copy.itemId,
					commentPosition = OpenImpression.position,
					durationSeconds = math.max(0, CallbackResult - OpenImpression.startedAt),
					sourceSurface = Sink.sourceSurface
				})
			end
		end
		if NoFlag then
			for i, VisibleComment in VisibleComments do
				if OpenImpressions[i] == nil then
					OpenImpressions[i] = {
						eventId = Callback1(),
						position = VisibleComment,
						startedAt = CallbackResult
					}
				end
			end
		end
	end
	
	return {
		startView = function()
			-- upvalues: Flag (ref), v1 (ref), Callback (copy), FFlagMomentsCommentLevelEventsModule (upval), syncImpressions (copy)
			if not Flag and v1 == nil then
				v1 = Callback()
				
				if FFlagMomentsCommentLevelEventsModule then
					syncImpressions()
				end
			end
		end,
		finishView = function()
			-- upvalues: v1 (ref), FFlagMomentsCommentLevelEventsModule (upval), syncImpressions (copy), Flag (ref), Callback2 (copy), Copy (copy), MomentsSessionId (copy), Callback (copy)
			local v2 = v1
			v1 = nil
			
			if FFlagMomentsCommentLevelEventsModule then
				syncImpressions()
			end
			if v2 ~= nil and not Flag then
				Callback2("CommentSectionOpen", Copy, {
					momentsSessionId = MomentsSessionId,
					commentSectionOpenDurationSeconds = math.max(0, Callback() - v2)
				})
			end
		end,
		cancel = function()
			-- upvalues: Flag (ref), v1 (ref), FFlagMomentsCommentLevelEventsModule (upval), Data (copy)
			Flag = true
			v1 = nil
			
			if FFlagMomentsCommentLevelEventsModule and Data ~= nil then
				table.clear(Data.openImpressions)
				table.clear(Data.visibleComments)
			end
		end,
		logComment = function(CommentText)
			-- upvalues: Flag (ref), Callback2 (copy), Copy (copy), MomentsSessionId (copy)
			if not Flag then
				Callback2("Comment", Copy, {
					momentsSessionId = MomentsSessionId,
					commentText = CommentText
				})
			end
		end,
		logCommentDelete = function()
			-- upvalues: Flag (ref), Callback2 (copy), Copy (copy), MomentsSessionId (copy)
			if not Flag then
				Callback2("CommentDelete", Copy, { momentsSessionId = MomentsSessionId })
			end
		end,
		setVisibleComments = function(List)
			-- upvalues: Flag (ref), Data (copy), syncImpressions (copy)
			if Flag or Data == nil then return end
			local VisibleComments = Data.visibleComments
			table.clear(VisibleComments)
			
			for _, Value in List do
				VisibleComments[Value.commentId] = Value.position
			end
			syncImpressions()
		end,
		logCommentAction = function(CommentId, ActionType, ReactionType, IsOwnComment)
			-- upvalues: Flag (ref), Sink (copy), Callback1 (copy), Copy (copy)
			if not Flag and Sink ~= nil then
				Sink.logAction({
					eventId = Callback1(),
					commentId = CommentId,
					feedItemId = Copy.itemId,
					actionType = ActionType,
					reactionType = ReactionType,
					isOwnComment = IsOwnComment,
					sourceSurface = Sink.sourceSurface
				})
			end
		end
	}
end