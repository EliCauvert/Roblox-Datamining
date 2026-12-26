-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local HttpService = game:GetService("HttpService")
local UrlBuilder = require(script:FindFirstAncestor("SduiSharedContent").Parent.UrlBuilder).UrlBuilder

return function(Callback, PromptType, PromptId)
	-- upvalues: UrlBuilder (copy), HttpService (copy)
	return Callback(UrlBuilder.fromString("apis:modals-api/v1/prompts/dismiss")(), "POST", {
		postBody = HttpService:JSONEncode({ promptType = PromptType, promptId = PromptId })
	})
end