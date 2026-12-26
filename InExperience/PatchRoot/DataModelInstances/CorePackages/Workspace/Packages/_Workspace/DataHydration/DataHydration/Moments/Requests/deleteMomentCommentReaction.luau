-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClientModule = require(Parent.HttpClient)
local _ = require(Parent.MomentsTypes)
local _ = require(DataHydration.Moments.MomentsStoreTypes)
local ConstructApiUrlModule = require(DataHydration.Moments.Util.constructApiUrl)
local IsCanonicalNonzeroUuidModule = require(DataHydration.Moments.Util.isCanonicalNonzeroUuid)

local function reactionPath(p1, p2): string --[[ Line: 14 | Recovered 1 call inlined by the compiler ]]
	return `moment-comments-api/v1/moments/{p1}/comments/{p2}/reactions`
end

return function(p1, p2, EmoteId, Network, StatusCodeActions)
	-- upvalues: IsCanonicalNonzeroUuidModule (copy), ConstructApiUrlModule (copy), HttpClientModule (copy), reactionPath (copy)
	assert(IsCanonicalNonzeroUuidModule(p1), "deleteMomentCommentReaction: feedItemId must be a canonical nonzero UUID")
	assert(IsCanonicalNonzeroUuidModule(p2), "deleteMomentCommentReaction: commentId must be a canonical nonzero UUID")
	assert(IsCanonicalNonzeroUuidModule(EmoteId), "deleteMomentCommentReaction: emoteId must be a canonical nonzero UUID")
	local ConstructApiUrlModuleResult, ConstructApiUrlModuleResult2 = ConstructApiUrlModule(reactionPath(p1, p2))
	
	return HttpClientModule.fetch({
		method = "DELETE",
		analyticsKey = "moments.delete-comment-reaction",
		retry = false,
		url = ConstructApiUrlModuleResult,
		headers = ConstructApiUrlModuleResult2,
		body = { reactionType = "thumbsup", emoteId = EmoteId },
		network = Network,
		statusCodeActions = StatusCodeActions,
		decode = function(_)
			return nil
		end
	})
end