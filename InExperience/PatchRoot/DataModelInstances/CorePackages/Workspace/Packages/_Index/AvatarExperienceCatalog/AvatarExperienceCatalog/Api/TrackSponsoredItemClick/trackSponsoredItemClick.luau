-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local HttpService = game:GetService("HttpService")
local Url = require(script:FindFirstAncestor("AvatarExperienceCatalog").Parent.Http).Url

return function(Callback, EncryptedAdTrackingData)
	-- upvalues: Url (copy), HttpService (copy)
	return Callback(string.format("%sv2/tracking/click", Url.AD_CONFIGURATION_URL), "POST", {
		postBody = HttpService:JSONEncode({
			campaignTargetType = "Asset",
			placementLocation = "AvatarShop",
			encryptedAdTrackingData = EncryptedAdTrackingData
		})
	})
end