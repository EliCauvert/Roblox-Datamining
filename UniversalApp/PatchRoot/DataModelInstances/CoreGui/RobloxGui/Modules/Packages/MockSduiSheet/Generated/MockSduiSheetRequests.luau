local SendRequestFunction = require(script:FindFirstAncestor("MockSduiSheet").Parent.HttpClient.buildRequest).sendRequest
local config = {
	GetMockSduiPage = {
		analyticsKey = "MockSduiSheet",
		base = "apis",
		bodyField = "message",
		encoding = "protobuf",
		method = "POST",
		name = "GetMockSduiPage",
		path = "/mock-sdui-page/v1/page",
		responseEncoding = "json",
		retry = false
	}
}

local function decodeGetMockSduiPage(p1)
	return p1
end

return {
	definitions = table.freeze(config),
	GetMockSduiPage = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetMockSduiPage (copy)
		return SendRequestFunction(config.GetMockSduiPage, p1, { decode = p2 or decodeGetMockSduiPage })
	end
}