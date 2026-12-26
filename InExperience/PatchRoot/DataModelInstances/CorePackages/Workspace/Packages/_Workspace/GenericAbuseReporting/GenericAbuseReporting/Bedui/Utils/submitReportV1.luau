-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local HttpService = game:GetService("HttpService")
local Url = require(Parent.Http).Url

return function(Callback, Input)
	-- upvalues: HttpService (copy), Url (copy)
	local Success, Result = pcall(function()
		-- upvalues: HttpService (upval), Input (copy)
		return HttpService:JSONEncode(Input)
	end)
	
	if not Success then
		warn("Failed to encode v1 report body")
	end
	return Callback(Url.APIS_URL .. "abuse-reporting/v1/abuse-report", "POST", { postBody = Result })
end