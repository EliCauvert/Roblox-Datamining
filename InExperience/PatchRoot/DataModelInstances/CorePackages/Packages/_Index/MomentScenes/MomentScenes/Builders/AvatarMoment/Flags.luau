-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local SafeFlagsModule = require(script:FindFirstAncestor("MomentScenes").Parent.SafeFlags)

return {
	MomentScenesAvatarMomentUserId = SafeFlagsModule.createGetFFlag("MomentScenesAvatarMomentUserId")(),
	MomentScenesAvatarMomentDefaultClothing = SafeFlagsModule.createGetFFlag("MomentScenesAvatarMomentDefaultClothing")()
}