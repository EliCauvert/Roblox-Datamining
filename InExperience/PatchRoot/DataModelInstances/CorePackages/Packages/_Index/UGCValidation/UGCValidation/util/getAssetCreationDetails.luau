-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local APIUtilModule = require(script.Parent.Parent.util.APIUtil)
local HttpService = game:GetService("HttpService")
local Text = string.format("https://itemconfiguration.%s", (APIUtilModule.getBaseDomain())) .. "v1/creations/get-asset-details"

return function(AssetIds)
	-- upvalues: APIUtilModule (copy), Text (copy), HttpService (copy)
	local RequestAndRetryPostResult, RequestAndRetryPostResult2 = APIUtilModule.requestAndRetryPost(Text, HttpService:JSONEncode({ assetIds = AssetIds }))
	
	if RequestAndRetryPostResult then
		return true, HttpService:JSONDecode(RequestAndRetryPostResult2)
	else
		return false, RequestAndRetryPostResult2
	end
end