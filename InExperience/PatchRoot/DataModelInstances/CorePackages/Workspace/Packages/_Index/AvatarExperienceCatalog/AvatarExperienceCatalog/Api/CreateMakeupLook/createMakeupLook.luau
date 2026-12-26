-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local Url = require(Parent.Http).Url
local _ = require(Parent.LuauPolyfill)

return function(Callback, Input)
	-- upvalues: Url (copy), HttpService (copy)
	local Post, Post2 = Callback(`{Url.AVATAR_URL}v3/outfits/create`, "POST", { postBody = HttpService:JSONEncode(Input) })
	
	return Post, Post2
end