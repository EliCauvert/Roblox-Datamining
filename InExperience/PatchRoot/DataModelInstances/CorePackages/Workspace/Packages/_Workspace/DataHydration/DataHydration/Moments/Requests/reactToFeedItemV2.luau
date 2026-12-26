-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClientModule = require(Parent.HttpClient)
local _ = require(Parent.MomentsTypes)
local _ = require(DataHydration.Moments.MomentsStoreTypes)
local ConstructApiUrlModule = require(DataHydration.Moments.Util.constructApiUrl)

return function(Body, Network)
	-- upvalues: ConstructApiUrlModule (copy), HttpClientModule (copy)
	local ReactToFeedItemV2, ReactToFeedItemV22 = ConstructApiUrlModule("content-captures-api/v2/moments/react-to-feed-item-v2")
	
	return HttpClientModule.fetch({
		method = "POST",
		analyticsKey = "moments.react-to-feed-item-v2",
		url = ReactToFeedItemV2,
		headers = ReactToFeedItemV22,
		body = Body,
		network = Network,
		decode = function(p1)
			return p1 or {}
		end
	})
end