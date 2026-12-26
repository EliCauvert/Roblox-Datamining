-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local GameTileConstantsModule = require(GameTile.GameTileConstants)
local SharedFlagsModule = require(Parent.SharedFlags)
local TileOverflowMenuItems = GameTileConstantsModule.TileOverflowMenuItems
local FFlagLuaAppContinueSortInstantPlay = SharedFlagsModule.FFlagLuaAppContinueSortInstantPlay
local FFlagLuaAppEnableReportExperience = SharedFlagsModule.FFlagLuaAppEnableReportExperience

return function(p1)
	-- upvalues: TileOverflowMenuItems (copy), FFlagLuaAppContinueSortInstantPlay (copy), FFlagLuaAppEnableReportExperience (copy)
	local T = {}
	
	if p1.isSponsored then
		if p1.enableSponsoredFeedback then
			T[TileOverflowMenuItems.WhyThisAd] = true
		end
		if p1.enableReportAd then
			T[TileOverflowMenuItems.ReportAd] = true
		end
	end
	if p1.enableExplicitFeedback then
		T[TileOverflowMenuItems.NotInterested] = true
	end
	if FFlagLuaAppContinueSortInstantPlay and p1.enableGameDetails then
		T[TileOverflowMenuItems.GameDetails] = true
	end
	if FFlagLuaAppEnableReportExperience and p1.enableReportExperience and not p1.isSponsored then
		T[TileOverflowMenuItems.ReportExperience] = true
	end
	return T
end