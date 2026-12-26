-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local FindAvatarHeadshotByIdFunction = require(script.Parent.Parent.connectors.PlayerConnector).findAvatarHeadshotById
local _ = require(script.Parent.Parent.generatedTypes)

return {
	default = {
		Player = {
			avatarHeadshot = function(p1, _, p2, _)
				-- upvalues: FindAvatarHeadshotByIdFunction (copy)
				return FindAvatarHeadshotByIdFunction(p1.id, p2.fetchImpl)
			end
		}
	}
}