local SendRequestFunction = require(script:FindFirstAncestor("PlaceDetails").Parent.HttpClient.buildRequest).sendRequest
local config = {
	GetPlaceDetails = {
		analyticsKey = "place-details.multiget",
		base = "games",
		from = "modules/app-common/data-hydration/src/PlaceDetails/fetchPlaceDetails.lua:17-37",
		method = "GET",
		name = "GetPlaceDetails",
		path = "/v1/games/multiget-place-details",
		query = { placeIds = { field = "placeIds", kind = "field" } }
	}
}

local function decodeGetPlaceDetails(p1)
	return p1
end

return {
	definitions = table.freeze(config),
	GetPlaceDetails = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetPlaceDetails (copy)
		return SendRequestFunction(config.GetPlaceDetails, p1, { decode = p2 or decodeGetPlaceDetails })
	end
}