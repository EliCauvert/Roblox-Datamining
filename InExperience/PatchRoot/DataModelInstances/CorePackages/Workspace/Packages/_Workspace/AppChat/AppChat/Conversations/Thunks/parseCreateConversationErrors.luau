-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local HttpService = game:GetService("HttpService")

return function(p1): string
	-- upvalues: HttpService (copy)
	if p1.StatusCode == 403 then
		local Success, Result = pcall(function()
			-- upvalues: HttpService (upval), p1 (copy)
			return HttpService:JSONDecode(p1.Body)
		end)
		
		if Success and Result and Result.reason_code == "participant_chat_disabled" then
			return "participant_chat_disabled"
		end
	end
	return "unknown"
end