local FFlagAXSpawnEffectsModule = require(script.Parent.FFlagAXSpawnEffects)
local FFlagAXTooltipAlignAndMaxWidthModule = require(script.Parent.FFlagAXTooltipAlignAndMaxWidth)

return game:DefineFastFlag("AXSpawnEffectsTileTooltip", false) and (FFlagAXSpawnEffectsModule and FFlagAXTooltipAlignAndMaxWidthModule)