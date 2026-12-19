local SendRequestFunction = require(script:FindFirstAncestor("MockBundledSduiPage").Parent.HttpClient.buildRequest).sendRequest
local config = {
	GetMockBundledSduiPage = {
		analyticsKey = "MockBundledSduiPage",
		base = "apis",
		bodyField = "message",
		encoding = "protobuf",
		method = "POST",
		name = "GetMockBundledSduiPage",
		path = "/mock-bundled-sdui-page/v1/page",
		responseEncoding = "json",
		retry = false
	}
}

local function decodeGetMockBundledSduiPage(p1)
	return p1
end

return {
	definitions = table.freeze(config),
	GetMockBundledSduiPage = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetMockBundledSduiPage (copy)
		return SendRequestFunction(config.GetMockBundledSduiPage, p1, { decode = p2 or decodeGetMockBundledSduiPage })
	end
}