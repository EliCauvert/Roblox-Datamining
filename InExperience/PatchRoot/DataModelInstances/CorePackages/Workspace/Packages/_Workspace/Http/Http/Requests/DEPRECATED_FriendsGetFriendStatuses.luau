-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Players = game:GetService("Players")
local UrlModule = require(script:FindFirstAncestor("Http").Url)

return function(Callback, List)
	-- upvalues: Players (copy), UrlModule (copy)
	return Callback(string.format("%s/users/%s/friends/statuses?userIds=%s", UrlModule.FRIEND_URL, tostring(Players.LocalPlayer.UserId), (table.concat(List, ","))), "GET")
end