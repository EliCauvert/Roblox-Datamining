-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local APIUtilModule = require(script.Parent.Parent.util.APIUtil)
local HttpService = game:GetService("HttpService")
local Text = string.format("https://apis.%s", (APIUtilModule.getBaseDomain())) .. "assets/rcc/v1/assets/%s"

return function(p1)
	-- upvalues: Text (copy), APIUtilModule (copy), HttpService (copy)
	local RequestAndRetryGetResult, RequestAndRetryGetResult2 = APIUtilModule.requestAndRetryGet((string.format(Text, p1)))
	
	if RequestAndRetryGetResult then
		return true, HttpService:JSONDecode(RequestAndRetryGetResult2)
	else
		return false, RequestAndRetryGetResult2
	end
end