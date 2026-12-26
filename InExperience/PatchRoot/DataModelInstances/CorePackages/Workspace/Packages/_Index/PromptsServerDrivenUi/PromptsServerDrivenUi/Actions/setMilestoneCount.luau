-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("PromptsServerDrivenUi").Parent
local HttpService = game:GetService("HttpService")
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

return function(Callback, MilestoneId, Count)
	-- upvalues: UrlBuilder (copy), HttpService (copy)
	return Callback(UrlBuilder.fromString("apis:modals-api/v1/prompts/milestones/set")(), "POST", {
		postBody = HttpService:JSONEncode({ milestoneId = MilestoneId, count = Count })
	})
end