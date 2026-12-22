local SendRequestFunction = require(script:FindFirstAncestor("Home").Parent.HttpClient.buildRequest).sendRequest
local config = {
	GetHomePage = {
		analyticsKey = "Home",
		base = "apis",
		bodyField = "message",
		encoding = "protobuf",
		method = "POST",
		name = "GetHomePage",
		path = "/discovery-api/v2/home-page",
		retry = false
	}
}

local function decodeGetHomePage(p1)
	return p1
end

return {
	definitions = table.freeze(config),
	GetHomePage = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetHomePage (copy)
		return SendRequestFunction(config.GetHomePage, p1, { decode = p2 or decodeGetHomePage })
	end
}