local _ = script:FindFirstAncestor("GameTile").Parent

local function getTileBadgeContext(p1)
	local TILEBADGEPOSITIONS = require(script.Parent.GameTileTypes).TILE_BADGE_POSITIONS
	local GetTileBadgeByPositionConfigFromEntryModule = require(script.Parent.getTileBadgeByPositionConfigFromEntry)
	local GetValidTileBadgesModule = require(script.Parent.getValidTileBadges)
	
	if p1.tileBadgeIds then
		return p1.tileBadgeIds
	end
	local TileBadgeByPositionConfigFromEntryModule = GetTileBadgeByPositionConfigFromEntryModule(p1)
	
	if not TileBadgeByPositionConfigFromEntryModule then
		return nil
	end
	local ValidTileBadgesModule = GetValidTileBadgesModule(TileBadgeByPositionConfigFromEntryModule)
	local List = {}
	
	for _, tILEBADGEPOSITION in TILEBADGEPOSITIONS do
		local ValidTileBadgesModuleEntry = ValidTileBadgesModule[tILEBADGEPOSITION]
		
		if ValidTileBadgesModuleEntry and #ValidTileBadgesModuleEntry > 0 then
			local List1 = {}
			
			for _, value in ValidTileBadgesModuleEntry do
				table.insert(List1, value.analyticsId)
			end
			table.insert(List, tILEBADGEPOSITION .. "=" .. table.concat(List1, "+"))
		end
	end
	return if #List > 0 then table.concat(List, "&") else nil
end

local function _(p2)
	return p2.videoThumbnailAssetId or (p2.primaryWideVideoAssetId or "0"), false
end

return function(p2)
	-- upvalues: getTileBadgeContext (copy)
	local GameCollectionItemTypeOverride = p2.gameCollectionItemTypeOverride or "GameTile"
	local config = {
		isBlank = GameCollectionItemTypeOverride == "Blank",
		isSponsored = p2.isSponsored == true,
		sponsoredGamePreviewVideoEligible = p2.sponsoredGamePreviewVideoEligible == true,
		tileType = GameCollectionItemTypeOverride
	}
	
	if config.isBlank then
		return config
	else
		local ThumbnailAssetId = p2.thumbnailAssetId or (p2.primaryWideImageAssetId or p2.primaryWideAssetId)
		local ThumbnailListId = p2.thumbnailListId or (p2.primaryWideImageListId or p2.primaryWideListId)
		local VideoThumbnailAssetId = p2.videoThumbnailAssetId or (p2.primaryWideVideoAssetId or "0")
		local Analytics = p2.footer and p2.footer.analytics
		config.placeId = p2.placeId or 0
		config.universeId = p2.universeId or 0
		config.uiIndex = p2.uiIndex
		config.topicContentsIndex = p2.topicContentsIndex
		config.adId = config.isSponsored and p2.adId or 0
		config.tileBadgeContext = getTileBadgeContext(p2)
		config.thumbnailAssetId = ThumbnailAssetId or "0"
		config.thumbnailListId = ThumbnailListId or "0"
		config.videoAssetId = VideoThumbnailAssetId
		config.videoIsMoment = false
		config.footerTextLiteral = Analytics and Analytics.textLiteral or "0"
		config.footerLocalizationKey = Analytics and Analytics.locKey or "0"
		config.analyticsData = p2.analyticsData
		
		return config
	end
end