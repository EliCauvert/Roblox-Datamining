local SendRequestFunction = require(script:FindFirstAncestor("MockGameTile").Parent.HttpClient.buildRequest).sendRequest
local config = {
	GetMockGameTilePage = {
		analyticsKey = "MockGameTile",
		base = "apis",
		bodyField = "message",
		encoding = "protobuf",
		method = "POST",
		name = "GetMockGameTilePage",
		path = "/mock-game-tile/v1/page",
		retry = false
	}
}

local function decodeGetMockGameTilePage(p1)
	return p1
end

return {
	definitions = table.freeze(config),
	GetMockGameTilePage = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetMockGameTilePage (copy)
		return SendRequestFunction(config.GetMockGameTilePage, p1, { decode = p2 or decodeGetMockGameTilePage })
	end
}