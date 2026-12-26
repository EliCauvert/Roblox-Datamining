-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local NewResult = require(script:FindFirstAncestor("AppChat").Logger):new(script.Name)
local SeedConversationTopModalSduiPayloadModule = require(script.Parent.seedConversationTopModalSduiPayload)

return function(Promise, p1)
	-- upvalues: SeedConversationTopModalSduiPayloadModule (copy), NewResult (copy)
	return Promise:andThen(function(Result)
		-- upvalues: SeedConversationTopModalSduiPayloadModule (upval), p1 (copy), NewResult (upval)
		local ResponseBody = Result and Result.responseBody
		local Success, Result1 = pcall(SeedConversationTopModalSduiPayloadModule, ResponseBody and ResponseBody.sdui, p1)
		
		if not Success then
			NewResult:warning(`Error seeding conversationTopModal SDUI payload: {tostring(Result1)}`)
		end
		return Result
	end)
end