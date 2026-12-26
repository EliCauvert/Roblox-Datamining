-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local HttpService = game:GetService("HttpService")
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

return function(Callback)
	-- upvalues: UrlBuilder (copy), HttpService (copy)
	return Callback(UrlBuilder.fromString("auth:/v1/logoutfromallsessionsandreauthenticate")(), "POST", {
		postBody = HttpService:JSONEncode({
			SecureAuthenticationIntent = {
				clientPublicKey = "",
				clientEpochTimestamp = "",
				saiSignature = "",
				serverNonce = ""
			}
		})
	})
end