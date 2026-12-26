-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local UserModel = require(script:FindFirstAncestor("SocialLibraries").dependencies).UserModel
local Map = {
	[UserModel.PresenceType.IN_GAME] = 3,
	[UserModel.PresenceType.ONLINE] = 2,
	[UserModel.PresenceType.IN_STUDIO] = 1,
	[UserModel.PresenceType.OFFLINE] = 0
}

return function(p1, p2): boolean
	-- upvalues: Map (copy)
	local p3 = p1 or {}
	local p4 = p2 or {}
	local Presence = p3.presence
	local Presence1 = p4.presence
	
	return if Presence and Presence1 and Map[Presence] ~= Map[Presence1] then Map[Presence1] < Map[Presence] else p3.displayName < p4.displayName
end