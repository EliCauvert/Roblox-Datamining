-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SharedFlagsModule = require(script:FindFirstAncestor("GameInvite").Parent.SharedFlags)
local FFlagGameInviteInExpUserListRendererModule = require(script.Parent.FFlagGameInviteInExpUserListRenderer)

return SharedFlagsModule.FFlagGameInviteInExpJoinCta3 and (FFlagGameInviteInExpUserListRendererModule and (SharedFlagsModule.FFlagUserListCtaIntegrationEnabled and SharedFlagsModule.FFlagGameJoinCardOptionalActions))