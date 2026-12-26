-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local HttpService = game:GetService("HttpService")
local Url = require(Parent.Http).Url
local _ = require(Parent.Http)
local NewResult = require(Parent.UrlBuilder).UrlBuilder.new({ path = "usernames/users", base = Url.USERS_URL })

return function(Callback, p1, p2)
	-- upvalues: NewResult (copy), HttpService (copy)
	return Callback(NewResult(), "POST", {
		postBody = HttpService:JSONEncode({ usernames = { p1 }, excludeBannedUsers = p2 or false })
	})
end