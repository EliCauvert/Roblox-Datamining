-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpService = game:GetService("HttpService")
local HttpModule = require(Parent.Http)
local HttpClientModule = require(Parent.HttpClient)
local SharedFlagsModule = require(Parent.SharedFlags)
local ExtractCommentsByFeedItemIdModule = require(DataHydration.Moments.Util.extractCommentsByFeedItemId)
local _ = require(DataHydration.Moments.MomentsStoreTypes)
local ConstructApiUrlModule = require(DataHydration.Moments.Util.constructApiUrl)
local ConvertApiMomentsToMomentItemsModule = require(DataHydration.Moments.Util.convertApiMomentsToMomentItems)
local ExtractReactionsByMomentIdModule = require(DataHydration.Moments.Util.extractReactionsByMomentId)
local ExtractShareInfoByMomentIdModule = require(DataHydration.Moments.Util.extractShareInfoByMomentId)

return function(Input, Input1, Network)
	-- upvalues: ConstructApiUrlModule (copy), HttpModule (copy), HttpService (copy), HttpClientModule (copy), ConvertApiMomentsToMomentItemsModule (copy), ExtractReactionsByMomentIdModule (copy), ExtractShareInfoByMomentIdModule (copy), SharedFlagsModule (copy), ExtractCommentsByFeedItemIdModule (copy)
	local SearchMoments, SearchMoments2 = ConstructApiUrlModule("content-captures-api/v2/moments/search-moments")
	
	return HttpClientModule.fetch({
		method = "GET",
		analyticsKey = "moments.search-moments",
		url = `{SearchMoments}?{HttpModule.Url:makeQueryString({
			q = HttpService:UrlEncode(Input),
			paginationContext = if Input1 then HttpService:UrlEncode(Input1) else nil
		})}`,
		headers = SearchMoments2,
		network = Network,
		decode = function(p1)
			-- upvalues: ConvertApiMomentsToMomentItemsModule (upval), ExtractReactionsByMomentIdModule (upval), ExtractShareInfoByMomentIdModule (upval), SharedFlagsModule (upval), ExtractCommentsByFeedItemIdModule (upval)
			return {
				moments = ConvertApiMomentsToMomentItemsModule(p1.items),
				nextCursor = if p1.paginationContext == "" then nil else p1.paginationContext,
				reactionsByMomentId = ExtractReactionsByMomentIdModule(p1.items),
				shareInfoByMomentId = ExtractShareInfoByMomentIdModule(p1.items),
				commentsByFeedItemId = if SharedFlagsModule.FFlagMomentsComments then ExtractCommentsByFeedItemIdModule(p1.items) else nil
			}
		end
	})
end