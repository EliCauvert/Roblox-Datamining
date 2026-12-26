-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local Url = require(script:FindFirstAncestor("AuthCommon").Parent.Http).Url

return function(Callback, p1)
	-- upvalues: Url (copy)
	return Callback(string.format("%sv2/games/%s/media", Url.GAME_URL, p1), "GET")
end