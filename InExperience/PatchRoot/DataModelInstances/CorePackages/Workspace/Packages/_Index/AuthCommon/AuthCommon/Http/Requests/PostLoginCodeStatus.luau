-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local HttpService = game:GetService("HttpService")
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local PromiseModule = require(Parent.Promise)

return function(Callback, Code, PrivateKey)
	-- upvalues: UrlBuilder (copy), HttpService (copy), PromiseModule (copy)
	if type(Code) == "string" and type(PrivateKey) == "string" then
		return Callback(UrlBuilder.fromString("apis:auth-token-service/v1/login/status")(), "POST", {
			postBody = HttpService:JSONEncode({ code = Code, privateKey = PrivateKey })
		})
	elseif type(Code) == "string" then
		return PromiseModule.reject("invalid private key")
	else
		return PromiseModule.reject("invalid login code")
	end
end