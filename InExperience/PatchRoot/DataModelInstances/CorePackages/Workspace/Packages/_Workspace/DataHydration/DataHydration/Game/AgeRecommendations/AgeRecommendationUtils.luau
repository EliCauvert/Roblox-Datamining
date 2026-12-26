-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local EnumIgrsRating = require(Parent.DiscoveryTypes).EnumIgrsRating
local Map = {
	[EnumIgrsRating.IgrsThirteenPlus] = "rbxasset://textures/ui/LuaApp/icons/GameDetails/contentRating/igrs-13.png",
	[EnumIgrsRating.IgrsFifteenPlus] = "rbxasset://textures/ui/LuaApp/icons/GameDetails/contentRating/igrs-15.png",
	[EnumIgrsRating.IgrsEighteenPlus] = "rbxasset://textures/ui/LuaApp/icons/GameDetails/contentRating/igrs-18.png",
	[EnumIgrsRating.IgrsUnrated] = "rbxasset://textures/ui/LuaApp/icons/GameDetails/contentRating/igrs-pending.png"
}

if require(Parent.SharedFlags).FFlagLuaAppAddIgrsImages then
	if EnumIgrsRating.IgrsThreePlus then
		Map[EnumIgrsRating.IgrsThreePlus] = "rbxasset://textures/ui/LuaApp/icons/GameDetails/contentRating/igrs-3.png"
	end
	if EnumIgrsRating.IgrsSevenPlus then
		Map[EnumIgrsRating.IgrsSevenPlus] = "rbxasset://textures/ui/LuaApp/icons/GameDetails/contentRating/igrs-7.png"
	end
end
return {
	getIgrsImage = function(p1)
		-- upvalues: Map (copy), DiscoveryEventErrorLogger (copy)
		if Map[p1] then
			return Map[p1]
		else
			DiscoveryEventErrorLogger.reportError("getIgrsImage", `Invalid IGRS rating: {p1}`)
			
			return nil
		end
	end
}