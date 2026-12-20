local SendRequestFunction = require(script:FindFirstAncestor("MockRootDiscovery").Parent.HttpClient.buildRequest).sendRequest
local config = {
	GetGreeting = {
		analyticsKey = "MockRootDiscovery",
		base = "apis",
		method = "GET",
		name = "GetGreeting",
		path = "/hello-page/v1/greeting"
	}
}

local function decodeGetGreeting(p1)
	return p1
end

return {
	definitions = table.freeze(config),
	GetGreeting = function(p1)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetGreeting (copy)
		return SendRequestFunction(config.GetGreeting, nil, { decode = p1 or decodeGetGreeting })
	end
}