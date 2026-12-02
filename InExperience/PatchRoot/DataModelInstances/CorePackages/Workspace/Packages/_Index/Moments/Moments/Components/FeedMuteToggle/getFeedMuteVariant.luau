local Moments = script:FindFirstAncestor("Moments")
local FFlagEnableArgus = require(Moments.Parent.SharedFlags).FFlagEnableArgus
local FStringMomentsFeedMuteVariantModule = require(Moments.Flags.FStringMomentsFeedMuteVariant)
local config = { PlayButton = "PlayButton", UnderMore = "UnderMore" }

return function()
	-- upvalues: FFlagEnableArgus (copy), config (copy), FStringMomentsFeedMuteVariantModule (copy)
	return if FFlagEnableArgus then config[FStringMomentsFeedMuteVariantModule] else nil
end