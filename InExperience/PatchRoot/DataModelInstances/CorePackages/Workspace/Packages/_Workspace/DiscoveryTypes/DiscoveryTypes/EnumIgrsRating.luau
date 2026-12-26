-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FFlagLuaAppAddIgrsImages = require(script:FindFirstAncestor("DiscoveryTypes").Parent.SharedFlags).FFlagLuaAppAddIgrsImages

return {
	IgrsThirteenPlus = "IGRS_RATING_THIRTEEN_PLUS",
	IgrsFifteenPlus = "IGRS_RATING_FIFTEEN_PLUS",
	IgrsEighteenPlus = "IGRS_RATING_EIGHTEEN_PLUS",
	IgrsUnrated = "IGRS_RATING_UNRATED",
	IgrsThreePlus = if FFlagLuaAppAddIgrsImages then "IGRS_RATING_THREE_PLUS" else nil,
	IgrsSevenPlus = if FFlagLuaAppAddIgrsImages then "IGRS_RATING_SEVEN_PLUS" else nil
}