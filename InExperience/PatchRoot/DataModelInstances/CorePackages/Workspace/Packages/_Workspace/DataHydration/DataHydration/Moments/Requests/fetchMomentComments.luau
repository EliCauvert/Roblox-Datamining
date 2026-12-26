-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpModule = require(Parent.Http)
local HttpClientModule = require(Parent.HttpClient)
local _ = require(Parent.MomentsTypes)
local _ = require(DataHydration.Moments.MomentsStoreTypes)
local ConstructApiUrlModule = require(DataHydration.Moments.Util.constructApiUrl)
local ConvertApiCommentToCommentModule = require(DataHydration.Moments.Util.convertApiCommentToComment)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagEnableMomentsCommentReporting = SharedFlagsModule.FFlagEnableMomentsCommentReporting
local FFlagMomentsCommentsListCountRefresh = SharedFlagsModule.FFlagMomentsCommentsListCountRefresh

local function commentsPath(FeedItemId): string --[[ Line: 26 | Recovered 1 call inlined by the compiler ]]
	return `moment-comments-api/v1/moments/{FeedItemId}/comments`
end

local function decodeCommentsPage(p1)
	-- upvalues: ConvertApiCommentToCommentModule (copy), FFlagMomentsCommentsListCountRefresh (copy), FFlagEnableMomentsCommentReporting (copy)
	local Comments = {}
	
	if type(p1) == "table" and type(p1.comments) == "table" then
		for _, Comment in p1.comments do
			local ConvertApiCommentToCommentModuleResult = ConvertApiCommentToCommentModule(Comment)
			
			if ConvertApiCommentToCommentModuleResult ~= nil then
				table.insert(Comments, ConvertApiCommentToCommentModuleResult)
			end
		end
	end
	local IsBoolean: boolean = FFlagMomentsCommentsListCountRefresh and (type(p1) == "table" and (type(p1.commentCount) == "number" and p1.commentCount >= 0) and type(p1.commentCountIsCapped) == "boolean")
	
	return {
		comments = Comments,
		channelId = if FFlagEnableMomentsCommentReporting and type(p1) == "table" and type(p1.channelId) == "string" and p1.channelId ~= "" then p1.channelId else nil,
		nextCursor = if type(p1) == "table" and type(p1.nextCursor) == "string" then p1.nextCursor else nil,
		hasMore = type(p1) == "table" and p1.hasMore == true,
		commentCount = if IsBoolean then p1.commentCount else nil,
		commentCountIsCapped = if IsBoolean then p1.commentCountIsCapped else nil
	}
end

return function(p2, Network)
	-- upvalues: ConstructApiUrlModule (copy), HttpModule (copy), HttpClientModule (copy), decodeCommentsPage (copy), commentsPath (copy)
	local ConstructApiUrlModuleResult, ConstructApiUrlModuleResult2 = ConstructApiUrlModule(commentsPath(p2.feedItemId))
	local QueryString = HttpModule.Url:makeQueryString({ cursor = p2.cursor, limit = p2.limit, sort = p2.sort })
	local ConstructApiUrlModuleResult1 = if QueryString == "" then ConstructApiUrlModuleResult else `{ConstructApiUrlModuleResult}?{QueryString}`
	
	return HttpClientModule.fetch({
		method = "GET",
		analyticsKey = "moments.get-comments",
		url = ConstructApiUrlModuleResult1,
		headers = ConstructApiUrlModuleResult2,
		network = Network,
		decode = decodeCommentsPage
	})
end