-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FFlagFriendsStoreSortOnlineFriendsByRankModule = require(script.Parent.FFlagFriendsStoreSortOnlineFriendsByRank)
local FFlagDataHydrationAccountResetModule = require(script.Parent.FFlagDataHydrationAccountReset)

return game:DefineFastFlag("SduiSocialDataMigrateOffLegacyPresence2", false) and (FFlagFriendsStoreSortOnlineFriendsByRankModule and FFlagDataHydrationAccountResetModule)