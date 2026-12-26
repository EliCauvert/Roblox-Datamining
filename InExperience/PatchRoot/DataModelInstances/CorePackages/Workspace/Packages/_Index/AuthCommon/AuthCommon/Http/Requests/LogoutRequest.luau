-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local Url = require(Parent.Http).Url
local FFlagEnableLogoutV3 = require(Parent.SharedFlags).FFlagEnableLogoutV3

return function(Callback)
	-- upvalues: FFlagEnableLogoutV3 (copy), Url (copy)
	return Callback(if FFlagEnableLogoutV3 then string.format("%sv3/logout", Url.AUTH_URL) else string.format("%sv1/logout", Url.AUTH_URL), "POST", {
		maxRetryCount = 0,
		postBody = if FFlagEnableLogoutV3 then "{}" else ""
	})
end