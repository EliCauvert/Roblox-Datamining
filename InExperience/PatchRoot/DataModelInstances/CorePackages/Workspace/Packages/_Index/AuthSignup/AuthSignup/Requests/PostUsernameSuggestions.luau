-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("AuthSignup").Parent
local HttpService = game:GetService("HttpService")
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

return function(Callback, Username, Birthday)
	-- upvalues: UrlBuilder (copy), HttpService (copy)
	assert(type(Username) == "string", "invalid username")
	assert(type(Birthday) == "string", "invalid birthday")
	
	return Callback(UrlBuilder.fromString("auth:v1/validators/username")(), "POST", {
		maxRetryCount = 0,
		postBody = HttpService:JSONEncode({ username = Username, birthday = Birthday })
	})
end