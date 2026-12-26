-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("Groups").Parent
local HttpService = game:GetService("HttpService")
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

return function(Callback, ProfileId)
	-- upvalues: UrlBuilder (copy), HttpService (copy)
	return Callback(UrlBuilder.fromString("apis:profile-platform-api/v1/profiles/get")(), "POST", {
		postBody = HttpService:JSONEncode({
			profileType = "Community",
			profileId = ProfileId,
			components = { { component = "Actions" } }
		})
	}):andThen(function(Result)
		return Result.responseBody
	end)
end