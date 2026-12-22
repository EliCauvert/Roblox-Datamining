local Parent = script:FindFirstAncestor("DiscoverySdui").Parent
local FindAnalyticsFieldInAncestorsModule = require(Parent.SduiBuilder.findAnalyticsFieldInAncestors)
local CreateVideoAnalyticsModule = require(Parent.SduiVideoPlayback.Analytics.createVideoAnalytics)

local function _(p1)
	return if p1 == nil then nil else tostring(p1)
end

local _ = function(p1)
	return if typeof(p1) == "boolean" then p1 else p1 == "true" or p1 ~= "false" and nil
end

return function(p1, p2)
	-- upvalues: CreateVideoAnalyticsModule (copy), FindAnalyticsFieldInAncestorsModule (copy)
	return CreateVideoAnalyticsModule({
		isIndexIgnored = true,
		pageContext = p2.pageContext,
		entryAt = function()
			-- upvalues: p1 (copy), FindAnalyticsFieldInAncestorsModule (upval), p2 (copy)
			local CollectionData = if p1.getCollectionData then p1:getCollectionData() else nil
			local VideoAssetId = FindAnalyticsFieldInAncestorsModule("videoAssetId", p1)
			local IsMoment = FindAnalyticsFieldInAncestorsModule("isMoment", p1)
			local config = {
				clickoutUrl = nil,
				videoAssetId = if VideoAssetId == nil then nil else tostring(VideoAssetId),
				isMoment = (if typeof(IsMoment) == "boolean" then IsMoment else IsMoment == "true" or IsMoment ~= "false" and nil) == true,
				universeId = p2.universeId,
				rootPlaceId = p2.placeId,
				nativeAdData = if NativeAdData == nil then nil else tostring(NativeAdData),
				tileType = if TileType == nil then nil else tostring(TileType),
				contentType = if ContentType == nil then nil else tostring(ContentType)
			}
			local NativeAdData = FindAnalyticsFieldInAncestorsModule("nativeAdData", p1) or FindAnalyticsFieldInAncestorsModule("adId", p1)
			local TileType = FindAnalyticsFieldInAncestorsModule("tileType", p1)
			local ContentType = FindAnalyticsFieldInAncestorsModule("contentType", p1)
			local Text = nil
			
			if CollectionData then
				local CollectionId = CollectionData.collectionId
				Text = if CollectionId == nil then nil else tostring(CollectionId)
			else
				Text = nil
			end
			config.gameSetTypeId = Text
			config.sortPos = if CollectionData then CollectionData.collectionPosition else nil
			
			return config
		end
	})
end