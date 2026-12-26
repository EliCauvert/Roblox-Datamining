-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script.Parent.Parent.Types)

return function(p1, UserId): boolean
	return p1 ~= nil and UserId ~= nil and p1.userId == UserId
end