local SendRequestFunction = require(script:FindFirstAncestor("GameTile").Parent.HttpClient.buildRequest).sendRequest
local config = {
	PostUserSignal = {
		base = "apis",
		from = "modules/discovery/user-signals/src/PostSendUserSignal.lua:82-111",
		method = "POST",
		name = "PostUserSignal",
		path = "/user-signal-http-gateway/v1/user-signal/ingest",
		retry = false,
		shouldSendAnalytics = false,
		body = {
			userSignalEvents = { field = "userSignalEvents", kind = "field" }
		}
	}
}

local function decodePostUserSignal(p1)
	return p1
end

return {
	definitions = table.freeze(config),
	PostUserSignal = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodePostUserSignal (copy)
		return SendRequestFunction(config.PostUserSignal, p1, { decode = p2 or decodePostUserSignal })
	end
}