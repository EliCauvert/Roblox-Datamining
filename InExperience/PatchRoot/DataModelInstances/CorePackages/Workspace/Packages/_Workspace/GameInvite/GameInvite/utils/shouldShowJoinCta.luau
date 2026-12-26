-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local GameInvite = script:FindFirstAncestor("GameInvite")
local GameInviteConstantsModule = require(GameInvite.GameInviteConstants)
local _ = require(GameInvite.gameInviteModalType)
local Map = { [GameInviteConstantsModule.Triggers.GameMenu] = true }

return function(p1): boolean
	-- upvalues: Map (copy)
	return Map[p1.trigger] == true
end