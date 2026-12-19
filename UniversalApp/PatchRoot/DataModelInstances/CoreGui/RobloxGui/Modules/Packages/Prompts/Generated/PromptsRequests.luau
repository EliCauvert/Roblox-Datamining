local SendRequestFunction = require(script:FindFirstAncestor("Prompts").Parent.HttpClient.buildRequest).sendRequest
local config = {
	PostPromptImpression = {
		base = "apis",
		from = "modules/app-common/server-triggered-modals/src/reportPromptImpression.lua:23-56",
		method = "POST",
		name = "PostPromptImpression",
		path = "/modals-api/v1/prompts/impression",
		retry = false,
		shouldSendAnalytics = false,
		body = {
			promptId = { field = "promptId", kind = "field" },
			promptType = { field = "promptType", kind = "field" }
		}
	}
}

local function decodePostPromptImpression(p1)
	return p1
end

return {
	definitions = table.freeze(config),
	PostPromptImpression = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodePostPromptImpression (copy)
		return SendRequestFunction(config.PostPromptImpression, p1, { decode = p2 or decodePostPromptImpression })
	end
}