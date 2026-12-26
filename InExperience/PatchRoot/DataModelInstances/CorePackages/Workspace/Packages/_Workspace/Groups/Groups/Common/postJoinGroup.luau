-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("Groups").Parent
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local Url = require(Parent.Http).Url

return function(Callback, p1)
	-- upvalues: UrlBuilder (copy), Url (copy), HttpService (copy)
	return Callback(UrlBuilder.fromString(Url.GROUPS_URL .. "v1/groups/{id}/users")({ id = tostring(p1) }), "POST", { postBody = HttpService:JSONEncode({}) }):andThen(function(Result)
		return Result.responseBody
	end)
end