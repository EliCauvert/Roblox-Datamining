-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local HttpService = game:GetService("HttpService")
local Url = require(script:FindFirstAncestor("AssetFavorites").Parent.Http).Url

return function(Callback, p1, p2)
	-- upvalues: Url (copy), HttpService (copy)
	return Callback(string.format("%s/v1/favorites/users/%s/assets/%s/favorite", Url.CATALOG_URL, p1, p2), "DELETE", { postBody = HttpService:JSONEncode({}) })
end