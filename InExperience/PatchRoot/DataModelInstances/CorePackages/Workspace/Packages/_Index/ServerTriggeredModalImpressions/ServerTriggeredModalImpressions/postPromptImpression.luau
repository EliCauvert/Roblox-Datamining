-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("ServerTriggeredModalImpressions").Parent
local PromiseModule = require(Parent.Promise)
local NewResult = require(Parent.UrlBuilder).UrlBuilder.new({
	path = "modals-api/v1/prompts/impression",
	base = require(Parent.UrlBuilder).UrlBase.APIS
})

return function(Callback, PromptType, PromptId)
	-- upvalues: NewResult (copy), HttpService (copy), PromiseModule (copy)
	local Success, Result = pcall(function()
		-- upvalues: Callback (copy), NewResult (upval), HttpService (upval), PromptType (copy), PromptId (copy)
		return Callback(NewResult(), "POST", {
			postBody = HttpService:JSONEncode({ promptType = PromptType, promptId = PromptId })
		})
	end)
	
	if Success then
		return Result
	else
		return PromiseModule.reject(Result)
	end
end