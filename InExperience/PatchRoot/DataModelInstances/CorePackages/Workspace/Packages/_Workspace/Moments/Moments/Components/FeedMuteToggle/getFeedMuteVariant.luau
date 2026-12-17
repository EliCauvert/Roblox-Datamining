local Parent = script:FindFirstAncestor("Moments").Parent
local FFlagEnableArgus = require(Parent.SharedFlags).FFlagEnableArgus
local FStringMomentsFeedMuteVariant = require(Parent.SharedFlags).FStringMomentsFeedMuteVariant
local config = { PlayButton = "PlayButton", UnderMore = "UnderMore" }

return function()
	-- upvalues: FFlagEnableArgus (copy), config (copy), FStringMomentsFeedMuteVariant (copy)
	return if FFlagEnableArgus then config[FStringMomentsFeedMuteVariant] else nil
end