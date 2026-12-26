-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local _ = require(script.Parent.Parent.Parent.Enums.BadgeType)
local _ = require(script.Parent.Parent.Parent.Enums.VirtualItemBadgeType)
local ExperimentVariant = { PlusPromotion = "plusPromotion" }

return {
	ExperimentVariant = ExperimentVariant,
	normalizeExperimentVariant = function(PlusPromotion)
		-- upvalues: ExperimentVariant (copy)
		return if PlusPromotion == ExperimentVariant.PlusPromotion then "plusPromotion" else nil
	end
}