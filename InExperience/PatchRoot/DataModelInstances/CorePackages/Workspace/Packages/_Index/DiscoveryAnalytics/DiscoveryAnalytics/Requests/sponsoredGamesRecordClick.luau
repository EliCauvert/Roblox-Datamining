-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Url = require(script:FindFirstAncestor("DiscoveryAnalytics").Parent.Http).Url

return function(Callback, Text)
	-- upvalues: Url (copy)
	return Callback(string.format("%sv1/sponsored-games/click", Url.ADS_URL), "POST", { postBody = "\"" .. Text .. "\"" })
end