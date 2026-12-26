-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Url = require(script:FindFirstAncestor("GameDetailRodux").Parent.Http).Url

return function(Callback)
	-- upvalues: Url (copy)
	return Callback(`{Url.APIS_URL}user-settings-api/v1/user-settings/settings-and-options`, "GET")
end