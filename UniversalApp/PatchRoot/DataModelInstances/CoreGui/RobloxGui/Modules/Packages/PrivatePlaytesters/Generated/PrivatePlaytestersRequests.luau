local SendRequestFunction = require(script:FindFirstAncestor("PrivatePlaytesters").Parent.HttpClient.buildRequest).sendRequest
local config = {
	GetIsPrivatePlaytester = {
		analyticsKey = "universe-private-playtester.get",
		base = "apis",
		from = "modules/app-common/data-hydration/src/PrivatePlaytesters/IsPrivatePlaytester/fetchIsPrivatePlaytester.lua:15-38",
		method = "GET",
		name = "GetIsPrivatePlaytester",
		path = "/universes/v1/universes/{universeId}/is-private-playtester"
	}
}

local function decodeGetIsPrivatePlaytester(p1)
	return p1
end

return {
	definitions = table.freeze(config),
	GetIsPrivatePlaytester = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetIsPrivatePlaytester (copy)
		return SendRequestFunction(config.GetIsPrivatePlaytester, p1, { decode = p2 or decodeGetIsPrivatePlaytester })
	end
}