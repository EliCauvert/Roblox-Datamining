-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FFlagDataHydrationAccountResetModule = require(script.Parent.FFlagDataHydrationAccountReset)
local FFlagProfileInsightsKeyByRankingStrategyModule = require(script.Parent.FFlagProfileInsightsKeyByRankingStrategy)

return game:DefineFastFlag("TrustedFriendCandidatesSection_v2", false) and (FFlagDataHydrationAccountResetModule and FFlagProfileInsightsKeyByRankingStrategyModule)