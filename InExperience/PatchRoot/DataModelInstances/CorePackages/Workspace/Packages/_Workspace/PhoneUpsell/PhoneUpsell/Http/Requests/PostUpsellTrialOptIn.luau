-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local HttpService = game:GetService("HttpService")
local Url = require(script:FindFirstAncestor("PhoneUpsell").Parent.Http).Url

return function(Callback, UpsellCardType)
	-- upvalues: Url (copy), HttpService (copy)
	return Callback(string.format("%supsellcard/trial-opt-in", Url.APIS_URL), "POST", {
		postBody = HttpService:JSONEncode({ upsellCardType = UpsellCardType })
	})
end