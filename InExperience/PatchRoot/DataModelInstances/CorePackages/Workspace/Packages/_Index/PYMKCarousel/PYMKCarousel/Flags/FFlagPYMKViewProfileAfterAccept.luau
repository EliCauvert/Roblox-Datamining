-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local SharedFlagsModule = require(script.Parent.Parent.Parent.SharedFlags)

return game:DefineFastFlag("PYMKViewProfileAfterAccept", false) and (SharedFlagsModule.FFlagUserListCtaIntegrationEnabled or SharedFlagsModule.FFlagFriendsPageViewBtnEnabled)