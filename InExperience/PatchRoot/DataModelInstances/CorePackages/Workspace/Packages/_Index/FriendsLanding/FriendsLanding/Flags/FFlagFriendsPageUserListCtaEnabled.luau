-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SharedFlagsModule = require(script:FindFirstAncestor("FriendsLanding").Parent.SharedFlags)

return game:DefineFastFlag("FriendsPageUserListCtaEnabled", false) and (SharedFlagsModule.FFlagFriendsPageUserListEnabled and (SharedFlagsModule.FFlagUserListCtaIntegrationEnabled and (SharedFlagsModule.FFlagUserListSurfacePresenceWins and SharedFlagsModule.FFlagUserListDefaultCtaWidths)))