-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local SharedFlagsModule = require(script:FindFirstAncestor("UserLib").Parent.SharedFlags)
local GetFFlagOverridePlayerVerifiedBadgeFunction = SharedFlagsModule.getFFlagOverridePlayerVerifiedBadge
local GetFStringWhitelistVerifiedUserIdFunction = SharedFlagsModule.getFStringWhitelistVerifiedUserId

return function(Player)
	-- upvalues: GetFFlagOverridePlayerVerifiedBadgeFunction (copy), GetFStringWhitelistVerifiedUserIdFunction (copy)
	return if GetFFlagOverridePlayerVerifiedBadgeFunction() then true else tostring(Player.UserId) == GetFStringWhitelistVerifiedUserIdFunction() or Player.HasVerifiedBadge ~= nil and Player.HasVerifiedBadge
end