-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Moments = script:FindFirstAncestor("Moments")
local FFlagEnableArgus = require(Moments.Parent.SharedFlags).FFlagEnableArgus
local FStringMomentsFeedMuteVariantModule = require(Moments.Flags.FStringMomentsFeedMuteVariant)
local Config = { PlayButton = "PlayButton", UnderMore = "UnderMore" }

return function()
	-- upvalues: FFlagEnableArgus (copy), Config (copy), FStringMomentsFeedMuteVariantModule (copy)
	return if FFlagEnableArgus then Config[FStringMomentsFeedMuteVariantModule] else nil
end