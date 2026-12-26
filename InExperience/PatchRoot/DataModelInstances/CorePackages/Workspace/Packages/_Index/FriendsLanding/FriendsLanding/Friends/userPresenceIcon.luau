-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local PresenceType = require(script:FindFirstAncestor("FriendsLanding").dependencies).RoduxPresence.Enums.PresenceType

return {
	[PresenceType.Offline] = nil,
	[PresenceType.Online] = "component_assets/circle_16",
	[PresenceType.InGame] = "icons/menu/games_small",
	[PresenceType.InStudio] = "icons/logo/studiologo_small"
}