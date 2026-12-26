-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local Url = require(Parent.Http).Url
local _ = require(Parent.Http)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

return function(Callback, p1)
	-- upvalues: UrlBuilder (copy), Url (copy)
	return Callback(UrlBuilder.new({ base = Url.USERS_URL, path = `users/{p1}` })(), "GET")
end