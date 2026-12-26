-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("PhoneUpsell").Parent
local HttpService = game:GetService("HttpService")
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

return function(Callback, LayerName, DisplayTime, UserIgnored, p1)
	-- upvalues: HttpService (copy), UrlBuilder (copy)
	local Json = HttpService:JSONEncode({
		layerName = LayerName,
		displayTime = DisplayTime,
		userIgnored = UserIgnored
	})
	
	return Callback(UrlBuilder.fromString("apis:upsellcard/v1/phone-verification/display-time")(), "POST", if p1 then { postBody = Json } else Json)
end