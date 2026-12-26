-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local GameInvite = script:FindFirstAncestor("GameInvite")
local Parent = GameInvite.Parent
local FFlagPioneerEnabledLegacyInviteFriendsListModule = require(GameInvite.Flags.FFlagPioneerEnabledLegacyInviteFriendsList)
local IsPioneerLaunch = if FFlagPioneerEnabledLegacyInviteFriendsListModule then require(Parent.PioneerUtils).isPioneerLaunch else nil
local IsPioneerLaunch1 = if FFlagPioneerEnabledLegacyInviteFriendsListModule then IsPioneerLaunch() else false

return function()
	-- upvalues: IsPioneerLaunch1 (copy)
	return IsPioneerLaunch1
end