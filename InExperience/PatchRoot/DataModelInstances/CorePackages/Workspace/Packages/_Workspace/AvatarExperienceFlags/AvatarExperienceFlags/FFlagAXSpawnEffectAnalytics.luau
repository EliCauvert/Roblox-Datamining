-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FFlagAXBackgroundGenerationAnalyticsModule = require(script.Parent.FFlagAXBackgroundGenerationAnalytics)
local FFlagAXSpawnEffectsModule = require(script.Parent.FFlagAXSpawnEffects)
local FFlagAXUnifiedImpressionsOnThumbnailModule = require(script.Parent.FFlagAXUnifiedImpressionsOnThumbnail)

return game:DefineFastFlag("AXSpawnEffectAnalytics", false) and (FFlagAXSpawnEffectsModule and (FFlagAXBackgroundGenerationAnalyticsModule and FFlagAXUnifiedImpressionsOnThumbnailModule))