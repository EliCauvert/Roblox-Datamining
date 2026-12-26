-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 15.5ms ]]

local HttpService = game:GetService("HttpService")
local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClientModule = require(Parent.HttpClient)
local _ = require(Parent.MomentsTypes)
local _ = require(DataHydration.Moments.MomentsStoreTypes)
local IsCanonicalNonzeroUuidModule = require(DataHydration.Moments.Util.isCanonicalNonzeroUuid)
local CommentFixturesModule = require(script.Parent.CommentFixtures)
local MockCommentsPagesModule = require(script.Parent.MockCommentsPages)

local function parseQuery(Text: string)
	local T = {}
	local FoundAt: number? = string.find(Text, "?", 1, true)
	
	if FoundAt == nil then
		return T
	end
	for i in string.gmatch(string.sub(Text, FoundAt + 1), "[^&]+") do
		local Match, Match2 = string.match(i, "([^=]+)=?(.*)")
		
		if Match ~= nil then
			T[Match] = Match2 or ""
		end
	end
	return T
end

local function feedItemIdFromCommentsUrl(Text: string): string --[[ Line: 54 | Recovered 3 calls inlined by the compiler ]]
	return string.match(Text, "/moments/([^/]+)/comments") or "feed-1"
end

local function commentIdFromDeleteUrl(Text: string): string
	return string.match(Text, "/comments/([^/?]+)$")
end

local function reactionIdsFromUrl(Text: string): string
	return string.match(Text, "/moments/([^/]+)/comments/([^/]+)/reactions$")
end

local function commentKey(FeedItemId, CommentId): string --[[ Line: 67 | Recovered 9 calls inlined by the compiler ]]
	return `{FeedItemId}:{CommentId}`
end

local function decodeBody(Body)
	-- upvalues: HttpService (copy)
	if type(Body) == "string" and Body ~= "" then
		local Success, Result = pcall(HttpService.JSONDecode, HttpService, Body)
		
		return if Success then Result else {}
	else
		return {}
	end
end

local function json(StatusCode, Input, Headers)
	-- upvalues: HttpService (copy)
	return {
		statusCode = StatusCode,
		headers = Headers,
		responseBody = if Input == nil then nil else HttpService:JSONEncode(Input)
	}
end

local function toApiComment(Comment)
	return {
		commentId = Comment.commentId,
		feedItemId = Comment.feedItemId,
		authorUserId = if Comment.author == nil then nil else Comment.author.userId,
		text = Comment.text,
		translatedText = Comment.translatedText,
		createdAt = Comment.createdAt,
		isAuthoredByViewer = Comment.isAuthoredByViewer,
		reactions = Comment.reactions
	}
end

local function cloneReactions(p1)
	local Buffer = table.create(#p1.counts)
	
	for _, Count in p1.counts do
		table.insert(Buffer, table.clone(Count))
	end
	return {
		counts = Buffer,
		userReaction = if p1.userReaction == nil then nil else table.clone(p1.userReaction)
	}
end

local function scheduleDelay(Delay, p2)
	local DelayedThread = task.delay(Delay, p2)
	
	return function()
		-- upvalues: DelayedThread (copy)
		if coroutine.status(DelayedThread) == "suspended" then
			task.cancel(DelayedThread)
		end
	end
end

return function(p2)
	-- upvalues: CommentFixturesModule (copy), MockCommentsPagesModule (copy), toApiComment (copy), cloneReactions (copy), HttpClientModule (copy), decodeBody (copy), IsCanonicalNonzeroUuidModule (copy), HttpService (copy), parseQuery (copy), scheduleDelay (copy), commentKey (copy), feedItemIdFromCommentsUrl (copy)
	local p3 = p2 or {}
	local UnixTimestamp = DateTime.now().UnixTimestamp
	local Comments = {}
	local T = {}
	local T1 = {}
	local T2 = {}
	local T3 = {}
	
	local function indexVisibleComment(ApiComment) --[[ Line: 132 | Recovered 4 calls inlined by the compiler ]]
		-- upvalues: T2 (copy)
		local Entry = T2[ApiComment.feedItemId]
		
		if Entry == nil then
			Entry = {}
			T2[ApiComment.feedItemId] = Entry
		end
		Entry[ApiComment.commentId] = ApiComment
	end
	
	local function visibleComment(p4, CommentId) --[[ Line: 141 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: T2 (copy), T1 (copy), commentKey (upval)
		local Entry = T2[p4]
		
		return if Entry == nil or T1[commentKey(p4, CommentId)] then nil else Entry[CommentId]
	end
	
	for _, Value in {
		CommentFixturesModule.REACTION_IDS.feedItemId,
		CommentFixturesModule.REACTION_IDS.otherFeedItemId
	} do
		for _, Comment in MockCommentsPagesModule.reactionPage(Value, UnixTimestamp).comments do
			indexVisibleComment(Comment)
		end
	end
	local function findComment(Str, Match)
		-- upvalues: T1 (copy), T2 (copy), MockCommentsPagesModule (upval), UnixTimestamp (copy), visibleComment (copy), commentKey (upval)
		if T1[commentKey(Str, Match)] then
			return nil
		end
		local VisibleCommentResult = visibleComment(Str, Match)
		
		if VisibleCommentResult ~= nil then
			return VisibleCommentResult
		end
		for _, Value in {
			"",
			MockCommentsPagesModule.EMPTY_HAS_MORE_CURSOR,
			MockCommentsPagesModule.PAGE_3_CURSOR
		} do
			for _, Comment in MockCommentsPagesModule.pageForCursor(Str, Value, UnixTimestamp).comments do
				if Comment.commentId == Match then
					return Comment
				end
			end
		end
		return nil
	end
	
	local function pageWithMutations(Str, Cursor, PageForCursorResult)
		-- upvalues: T (copy), T1 (copy), T2 (copy), toApiComment (upval), T3 (copy), p3 (copy), cloneReactions (upval), indexVisibleComment (copy), commentKey (upval)
		local List = {}
		
		if Cursor == nil or Cursor == "" then
			local Entry = T[Str]
			
			if Entry ~= nil then
				for _, ApiComment in Entry do
					if not T1[commentKey(ApiComment.feedItemId, ApiComment.commentId)] then
						table.insert(List, ApiComment)
					end
				end
			end
		end
		for _, Comment in PageForCursorResult.comments do
			if not T1[commentKey(Comment.feedItemId, Comment.commentId)] then
				table.insert(List, Comment)
			end
		end
		local Comments = {}
		
		for _, ApiComment in List do
			indexVisibleComment(ApiComment)
			local ApiComment1 = toApiComment(ApiComment)
			local Entry = T3[commentKey(ApiComment.feedItemId, ApiComment.commentId)] or (p3.reactionProjectionsByCommentId or {})[ApiComment.commentId]
			
			if Entry ~= nil then
				ApiComment1.reactions = cloneReactions(Entry)
			end
			table.insert(Comments, ApiComment1)
		end
		return {
			comments = Comments,
			nextCursor = PageForCursorResult.nextCursor,
			hasMore = PageForCursorResult.hasMore
		}
	end
	
	local MockNetwork = HttpClientModule.createMockNetwork({
		routes = {
			{
				pattern = "/reactions",
				respond = function(p4)
					-- upvalues: decodeBody (upval), IsCanonicalNonzeroUuidModule (upval), HttpService (upval), T2 (copy), T1 (copy), p3 (copy), CommentFixturesModule (upval), T3 (copy), cloneReactions (upval), visibleComment (copy), commentKey (upval)
					local Match, Match2 = string.match(p4.url, "/moments/([^/]+)/comments/([^/]+)/reactions$")
					local DecodeBodyResult = decodeBody(p4.body)
					
					if Match == nil or Match2 == nil or not IsCanonicalNonzeroUuidModule(Match) or not IsCanonicalNonzeroUuidModule(Match2) or DecodeBodyResult.reactionType ~= "thumbsup" or not IsCanonicalNonzeroUuidModule(DecodeBodyResult.emoteId) then
						local Config = {
							errorCode = "InvalidRequest",
							message = "invalid reaction request"
						}
						
						return {
							statusCode = 400,
							headers = nil,
							responseBody = if Config == nil then nil else HttpService:JSONEncode(Config)
						}
					end
					local VisibleCommentResult = visibleComment(Match, Match2)
					
					if VisibleCommentResult == nil then
						local Config = {
							errorCode = "CommentNotFound",
							message = "comment was not found for the requested moment"
						}
						
						return {
							statusCode = 404,
							headers = nil,
							responseBody = if Config == nil then nil else HttpService:JSONEncode(Config)
						}
					end
					local ReactionOutcome = p3.reactionOutcome or "success"
					
					if ReactionOutcome == "timeout" then
						error("createCommentsMockNetwork: simulated reaction timeout")
					end
					if ReactionOutcome == "ViewerNotEligibleToReact" then
						local ViewerNotEligibleToReact = CommentFixturesModule.ERRORS.ViewerNotEligibleToReact
						
						return {
							statusCode = 403,
							headers = nil,
							responseBody = if ViewerNotEligibleToReact == nil then nil else HttpService:JSONEncode(ViewerNotEligibleToReact)
						}
					end
					if ReactionOutcome == "RateLimited" then
						local RateLimited = CommentFixturesModule.ERRORS.RateLimited
						
						return {
							statusCode = 429,
							headers = { ["retry-after"] = p3.reactionRetryAfter or "10" },
							responseBody = if RateLimited == nil then nil else HttpService:JSONEncode(RateLimited)
						}
					end
					local CommentKeyResult: string = commentKey(Match, Match2)
					local CloneReactionsResult = cloneReactions(T3[CommentKeyResult] or ((p3.reactionProjectionsByCommentId or {})[Match2] or (VisibleCommentResult.reactions or { counts = {} })))
					local EmoteId = if CloneReactionsResult.userReaction == nil then nil else CloneReactionsResult.userReaction.emoteId
					
					if p4.method == "PUT" then
						if EmoteId ~= nil and EmoteId ~= DecodeBodyResult.emoteId then
							local Config = {
								errorCode = "ReactionTypeConflict",
								message = "a different reaction is selected"
							}
							
							return {
								statusCode = 409,
								headers = nil,
								responseBody = if Config == nil then nil else HttpService:JSONEncode(Config)
							}
						end
						if EmoteId == nil then
							local Flag = false
							
							for _, Count1 in CloneReactionsResult.counts do
								if Count1.emoteId == DecodeBodyResult.emoteId then
									Count1.count += 1
									Flag = true
								end
							end
							if not Flag then
								table.insert(CloneReactionsResult.counts, { count = 1, emoteId = DecodeBodyResult.emoteId })
							end
							CloneReactionsResult.userReaction = { emoteId = DecodeBodyResult.emoteId }
						end
					else
						if p4.method ~= "DELETE" then
							local Data = {
								errorCode = "CommentsUnavailable",
								message = `unsupported reaction method {p4.method}`
							}
							
							return {
								statusCode = 405,
								headers = nil,
								responseBody = if Data == nil then nil else HttpService:JSONEncode(Data)
							}
						end
						if EmoteId == DecodeBodyResult.emoteId then
							for _, Count in CloneReactionsResult.counts do
								if Count.emoteId == DecodeBodyResult.emoteId then
									Count.count = math.max(0, Count.count - 1)
								end
							end
							CloneReactionsResult.userReaction = nil
						end
					end
					T3[CommentKeyResult] = CloneReactionsResult
					
					return { statusCode = 204, responseBody = nil }
				end
			},
			{
				pattern = "/comments",
				respond = function(p5)
					-- upvalues: findComment (copy), HttpService (upval), T2 (copy), toApiComment (upval), T3 (copy), p3 (copy), cloneReactions (upval), parseQuery (upval), MockCommentsPagesModule (upval), UnixTimestamp (copy), pageWithMutations (copy), decodeBody (upval), CommentFixturesModule (upval), Comments (copy), T (copy), T1 (copy), indexVisibleComment (copy), feedItemIdFromCommentsUrl (upval), commentKey (upval)
					local Method = p5.method
					
					if Method == "GET" then
						local FeedItemIdFromCommentsUrlResult: string = feedItemIdFromCommentsUrl(p5.url)
						local Match: string? = string.match(p5.url, "/comments/([^/?]+)$")
						
						if Match == nil then
							local ParseQueryResult = parseQuery(p5.url)
							local PageWithMutationsResult = pageWithMutations(FeedItemIdFromCommentsUrlResult, ParseQueryResult.cursor, (MockCommentsPagesModule.pageForCursor(FeedItemIdFromCommentsUrlResult, ParseQueryResult.cursor, UnixTimestamp)))
							
							return {
								statusCode = 200,
								headers = nil,
								responseBody = if PageWithMutationsResult == nil then nil else HttpService:JSONEncode(PageWithMutationsResult)
							}
						end
						local Comment = findComment(FeedItemIdFromCommentsUrlResult, Match)
						
						if Comment == nil then
							local Config = {
								errorCode = "CommentNotFound",
								message = "comment was not found for the requested moment"
							}
							
							return {
								statusCode = 404,
								headers = nil,
								responseBody = if Config == nil then nil else HttpService:JSONEncode(Config)
							}
						end
						indexVisibleComment(Comment)
						local ApiComment = toApiComment(Comment)
						local Entry1 = T3[commentKey(FeedItemIdFromCommentsUrlResult, Match)] or (p3.reactionProjectionsByCommentId or {})[Match]
						
						if Entry1 ~= nil then
							ApiComment.reactions = cloneReactions(Entry1)
						end
						return {
							statusCode = 200,
							headers = nil,
							responseBody = if ApiComment == nil then nil else HttpService:JSONEncode(ApiComment)
						}
					elseif Method == "POST" then
						local DecodeBodyResult = decodeBody(p5.body)
						local ClientRequestId = DecodeBodyResult.clientRequestId
						local FeedItemIdFromCommentsUrlResult: string = feedItemIdFromCommentsUrl(p5.url)
						local CommentKeyResult = if type(ClientRequestId) == "string" then commentKey(FeedItemIdFromCommentsUrlResult, ClientRequestId) else nil
						local PostOutcome = p3.postOutcome or "success"
						
						if PostOutcome == "timeout" then
							error("createCommentsMockNetwork: simulated timeout")
						end
						if PostOutcome == "TextFilterRejected" then
							local TextFilterRejected = CommentFixturesModule.ERRORS.TextFilterRejected
							
							return {
								statusCode = 422,
								headers = nil,
								responseBody = if TextFilterRejected == nil then nil else HttpService:JSONEncode(TextFilterRejected)
							}
						end
						if PostOutcome == "RateLimited" then
							local RateLimited = CommentFixturesModule.ERRORS.RateLimited
							
							return {
								statusCode = 429,
								headers = nil,
								responseBody = if RateLimited == nil then nil else HttpService:JSONEncode(RateLimited)
							}
						end
						if CommentKeyResult ~= nil and Comments[CommentKeyResult] ~= nil then
							local ApiComment = toApiComment(Comments[CommentKeyResult])
							
							return {
								statusCode = 200,
								headers = nil,
								responseBody = if ApiComment == nil then nil else HttpService:JSONEncode(ApiComment)
							}
						end
						local Copy = table.clone(CommentFixturesModule.AUTHORS.roblox)
						Copy.userId = p3.postAuthorUserId or Copy.userId
						local Comment = CommentFixturesModule.makeComment({
							isAuthoredByViewer = true,
							commentId = `posted-{FeedItemIdFromCommentsUrlResult}-{ClientRequestId or HttpService:GenerateGUID(false)}`,
							feedItemId = FeedItemIdFromCommentsUrlResult,
							text = if type(DecodeBodyResult.text) == "string" then DecodeBodyResult.text else "",
							createdAt = DateTime.now():ToIsoDate(),
							author = Copy
						})
						
						if CommentKeyResult ~= nil then
							Comments[CommentKeyResult] = Comment
						end
						local Entry = T[FeedItemIdFromCommentsUrlResult] or {}
						table.insert(Entry, 1, Comment)
						T[FeedItemIdFromCommentsUrlResult] = Entry
						indexVisibleComment(Comment)
						if PostOutcome == "replay" then
							local ApiComment = toApiComment(Comment)
							
							return {
								statusCode = 200,
								headers = nil,
								responseBody = if ApiComment == nil then nil else HttpService:JSONEncode(ApiComment)
							}
						else
							local ApiComment = toApiComment(Comment)
							
							return {
								statusCode = 201,
								headers = nil,
								responseBody = if ApiComment == nil then nil else HttpService:JSONEncode(ApiComment)
							}
						end
					else
						if Method ~= "DELETE" then
							local Data = {
								errorCode = "CommentsUnavailable",
								message = `unsupported method {Method}`
							}
							
							return {
								statusCode = 405,
								headers = nil,
								responseBody = if Data == nil then nil else HttpService:JSONEncode(Data)
							}
						end
						local FeedItemIdFromCommentsUrlResult1: string = feedItemIdFromCommentsUrl(p5.url)
						local Match1: string? = string.match(p5.url, "/comments/([^/?]+)$")
						
						if Match1 == nil then
							local Config = {
								errorCode = "CommentsUnavailable",
								message = "invalid author-comment DELETE path"
							}
							
							return {
								statusCode = 405,
								headers = nil,
								responseBody = if Config == nil then nil else HttpService:JSONEncode(Config)
							}
						end
						T1[commentKey(FeedItemIdFromCommentsUrlResult1, Match1)] = true
						local Entry = T2[FeedItemIdFromCommentsUrlResult1]
						
						if Entry ~= nil then
							Entry[Match1] = nil
						end
						return { statusCode = 204, responseBody = nil }
					end
				end
			}
		}
	})
	
	local function latencyForRequest(p5) --[[ Line: 414 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: p3 (copy)
		if string.find(p5.url, "/reactions", 1, true) then
			return p3.reactionLatencySeconds or p3.latencySeconds
		else
			local Method = p5.method
			
			return (if Method == "GET" then p3.fetchLatencySeconds else Method == "POST" and p3.postLatencySeconds) or p3.latencySeconds
		end
	end
	
	return {
		request = function(p5, p6)
			-- upvalues: p3 (copy), MockNetwork (copy), scheduleDelay (upval), latencyForRequest (copy)
			local LatencyForRequestResult = latencyForRequest(p5)
			if type(LatencyForRequestResult) ~= "number" or LatencyForRequestResult <= 0 then
				return MockNetwork.request(p5, p6)
			else
				local Flag = false
				local RequestResult = nil
				local Callback = (p3.schedule or scheduleDelay)(LatencyForRequestResult, function()
					-- upvalues: Flag (ref), RequestResult (ref), MockNetwork (upval), p5 (copy), p6 (copy)
					if not Flag then
						RequestResult = MockNetwork.request(p5, p6)
					end
				end)
				
				return function()
					-- upvalues: Flag (ref), Callback (copy), RequestResult (ref)
					if Flag then return end
					Flag = true
					Callback()
					
					if RequestResult ~= nil then
						RequestResult()
					end
				end
			end
		end
	}
end