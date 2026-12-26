-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local HttpClientModule = require(DataHydration.Parent.HttpClient)
local FFlagMomentsDeleteCommentDisableRetryModule = require(DataHydration.Moments.FFlagMomentsDeleteCommentDisableRetry)
local _ = require(DataHydration.Moments.MomentsStoreTypes)
local ConstructApiUrlModule = require(DataHydration.Moments.Util.constructApiUrl)

local function commentPath(p1, p2): string --[[ Line: 12 | Recovered 1 call inlined by the compiler ]]
	return `moment-comments-api/v1/moments/{p1}/comments/{p2}`
end

return function(p1, p2, Network)
	-- upvalues: ConstructApiUrlModule (copy), HttpClientModule (copy), FFlagMomentsDeleteCommentDisableRetryModule (copy), commentPath (copy)
	local ConstructApiUrlModuleResult, ConstructApiUrlModuleResult2 = ConstructApiUrlModule(commentPath(p1, p2))
	
	return HttpClientModule.fetch({
		method = "DELETE",
		analyticsKey = "moments.delete-comment",
		url = ConstructApiUrlModuleResult,
		headers = ConstructApiUrlModuleResult2,
		network = Network,
		retry = not FFlagMomentsDeleteCommentDisableRetryModule and nil,
		decode = function(_)
			return nil
		end
	})
end