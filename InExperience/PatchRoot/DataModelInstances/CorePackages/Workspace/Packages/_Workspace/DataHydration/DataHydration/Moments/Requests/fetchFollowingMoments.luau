-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpModule = require(Parent.Http)
local HttpClientModule = require(Parent.HttpClient)
local SharedFlagsModule = require(Parent.SharedFlags)
local _ = require(DataHydration.Moments.MomentsStoreTypes)
local ConvertApiMomentsToMomentItemsModule = require(DataHydration.Moments.Util.convertApiMomentsToMomentItems)
local ExtractCommentsByFeedItemIdModule = require(DataHydration.Moments.Util.extractCommentsByFeedItemId)
local ExtractReactionsByMomentIdModule = require(DataHydration.Moments.Util.extractReactionsByMomentId)
local ExtractShareInfoByMomentIdModule = require(DataHydration.Moments.Util.extractShareInfoByMomentId)
local ConstructApiUrlModule = require(DataHydration.Moments.Util.constructApiUrl)
local FFlagMomentsComments = SharedFlagsModule.FFlagMomentsComments

return function(PaginationContext, Network)
	-- upvalues: ConstructApiUrlModule (copy), HttpModule (copy), HttpClientModule (copy), ConvertApiMomentsToMomentItemsModule (copy), ExtractReactionsByMomentIdModule (copy), ExtractShareInfoByMomentIdModule (copy), FFlagMomentsComments (copy), ExtractCommentsByFeedItemIdModule (copy)
	local GetFollowingMoments, GetFollowingMoments2 = ConstructApiUrlModule("content-captures-api/v2/moments/get-following-moments")
	local QueryString = HttpModule.Url:makeQueryString({ paginationContext = PaginationContext })
	local GetFollowingMoments1 = if QueryString == "" then GetFollowingMoments else `{GetFollowingMoments}?{QueryString}`
	
	return HttpClientModule.fetch({
		method = "GET",
		analyticsKey = "moments.get-following-moments",
		url = GetFollowingMoments1,
		headers = GetFollowingMoments2,
		network = Network,
		decode = function(p1)
			-- upvalues: ConvertApiMomentsToMomentItemsModule (upval), ExtractReactionsByMomentIdModule (upval), ExtractShareInfoByMomentIdModule (upval), FFlagMomentsComments (upval), ExtractCommentsByFeedItemIdModule (upval)
			local PaginationContext = p1.paginationContext
			
			return {
				moments = ConvertApiMomentsToMomentItemsModule(p1.items),
				nextCursor = if PaginationContext == nil or PaginationContext == "" then nil else PaginationContext,
				reactionsByMomentId = ExtractReactionsByMomentIdModule(p1.items),
				shareInfoByMomentId = ExtractShareInfoByMomentIdModule(p1.items),
				commentsByFeedItemId = if FFlagMomentsComments then ExtractCommentsByFeedItemIdModule(p1.items) else nil
			}
		end
	})
end