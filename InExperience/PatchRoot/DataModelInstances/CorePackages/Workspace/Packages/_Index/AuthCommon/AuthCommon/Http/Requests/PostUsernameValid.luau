-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local HttpService = game:GetService("HttpService")
local UrlBuilder = require(AuthCommon.Parent.UrlBuilder).UrlBuilder
local UsernameValidationContextModule = require(AuthCommon.Enums.UsernameValidationContext)

return function(Callback, Username, Birthday, Context)
	-- upvalues: UsernameValidationContextModule (copy), UrlBuilder (copy), HttpService (copy)
	if not Context then
		Context = UsernameValidationContextModule.Unknown
	end
	assert(type(Username) == "string", "invalid username")
	assert(type(Birthday) == "string", "invalid birthday")
	
	return Callback(UrlBuilder.fromString("auth:v2/usernames/validate")(), "POST", {
		postBody = HttpService:JSONEncode({
			username = Username,
			birthday = Birthday,
			context = Context
		})
	})
end