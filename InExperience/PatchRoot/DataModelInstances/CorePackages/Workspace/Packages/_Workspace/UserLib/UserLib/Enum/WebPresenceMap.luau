-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local UserModule = require(script:FindFirstAncestor("UserLib").Models.User)

return {
	[0] = UserModule.PresenceType.OFFLINE,
	[1] = UserModule.PresenceType.ONLINE,
	[2] = UserModule.PresenceType.IN_GAME,
	[3] = UserModule.PresenceType.IN_STUDIO
}