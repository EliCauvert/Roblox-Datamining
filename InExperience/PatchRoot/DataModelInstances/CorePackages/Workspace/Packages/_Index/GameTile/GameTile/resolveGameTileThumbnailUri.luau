-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local GameTile = script:FindFirstAncestor("GameTile")
local FormatExperienceIconModule = require(GameTile.formatExperienceIcon)
local FormatExperienceThumbnailModule = require(GameTile.formatExperienceThumbnail)
local ResolveWideAssetIdModule = require(GameTile.resolveWideAssetId)

return function(p1)
	-- upvalues: ResolveWideAssetIdModule (copy), FormatExperienceThumbnailModule (copy), FormatExperienceIconModule (copy)
	if p1.useGridTile then
		local ResolveWideAssetIdModuleResult = ResolveWideAssetIdModule(p1.perEntryWideAssetId, p1.game, p1.topicId)
		
		if ResolveWideAssetIdModuleResult or p1.placeId then
			return FormatExperienceThumbnailModule(ResolveWideAssetIdModuleResult, p1.placeId, p1.isEmphasized)
		else
			return nil
		end
	elseif p1.universeId then
		return FormatExperienceIconModule(p1.iconUrl, p1.universeId)
	else
		return p1.iconUrl
	end
end