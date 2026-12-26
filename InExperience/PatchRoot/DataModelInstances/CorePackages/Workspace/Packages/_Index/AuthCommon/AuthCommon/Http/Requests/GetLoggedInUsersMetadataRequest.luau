-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local HttpService = game:GetService("HttpService")
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

return function(Callback, Encrypted_users_data_blob)
	-- upvalues: UrlBuilder (copy), HttpService (copy)
	return Callback(UrlBuilder.fromString("apis:account-switcher/v1/getLoggedInUsersMetadata")(), "POST", {
		postBody = HttpService:JSONEncode({
			remove_invalid_active_user = false,
			encrypted_users_data_blob = Encrypted_users_data_blob
		})
	})
end