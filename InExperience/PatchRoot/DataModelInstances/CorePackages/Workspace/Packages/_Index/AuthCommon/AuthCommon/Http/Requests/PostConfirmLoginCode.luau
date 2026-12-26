-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local HttpService = game:GetService("HttpService")
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

return function(Callback, Code)
	-- upvalues: UrlBuilder (copy), HttpService (copy)
	assert(type(Code) == "string", "invalid login code")
	
	return Callback(UrlBuilder.fromString("apis:auth-token-service/v1/login/validateCode")(), "POST", { postBody = HttpService:JSONEncode({ code = Code }) })
end