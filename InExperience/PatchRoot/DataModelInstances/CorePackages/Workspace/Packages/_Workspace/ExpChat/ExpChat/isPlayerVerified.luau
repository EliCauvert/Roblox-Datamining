-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local GetFFlagOverridePlayerVerifiedBadgeModule = require(ExpChat.Flags.getFFlagOverridePlayerVerifiedBadge)
local GetFStringWhitelistVerifiedUserIdModule = require(ExpChat.Flags.getFStringWhitelistVerifiedUserId)

return function(Player)
	-- upvalues: GetFFlagOverridePlayerVerifiedBadgeModule (copy), GetFStringWhitelistVerifiedUserIdModule (copy)
	return if GetFFlagOverridePlayerVerifiedBadgeModule() then true else tostring(Player.UserId) == GetFStringWhitelistVerifiedUserIdModule() or Player.HasVerifiedBadge
end