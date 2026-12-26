-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local HttpService = game:GetService("HttpService")
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

return function(Callback, Username, Password)
	-- upvalues: UrlBuilder (copy), HttpService (copy)
	assert(type(Username) == "string", "invalid username")
	assert(type(Password) == "string", "invalid password")
	
	return Callback(UrlBuilder.fromString("auth:v2/passwords/validate")(), "POST", {
		postBody = HttpService:JSONEncode({ username = Username, password = Password })
	})
end