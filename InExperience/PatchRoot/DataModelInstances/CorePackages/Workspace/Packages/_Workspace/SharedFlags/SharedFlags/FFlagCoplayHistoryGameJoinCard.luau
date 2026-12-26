-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local FFlagJoinabilityCTARefactorModule = require(script.Parent.FFlagJoinabilityCTARefactor)
local FFlagProfileInsightsKeyByRankingStrategyModule = require(script.Parent.FFlagProfileInsightsKeyByRankingStrategy)

return game:DefineFastFlag("CoplayHistoryGameJoinCard_DEV", false) and (FFlagJoinabilityCTARefactorModule and FFlagProfileInsightsKeyByRankingStrategyModule)