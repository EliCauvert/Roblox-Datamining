-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.7ms ]]

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("TopicContentsRodux").Parent
local DiscoveryTypesModule = require(Parent.DiscoveryTypes)
local ParseBooleanStringFunction = require(Parent.DiscoveryUtils).parseBooleanString
local OmniRecommendationsContentType = DiscoveryTypesModule.OmniRecommendationsContentType
local ResultModule = require(Parent.Result)
local FFlagEnableTopSongsSort = require(Parent.SharedFlags).FFlagEnableTopSongsSort
local FFlagLuaAppEnableNxMRoduxApportioning = require(Parent.SharedFlags).FFlagLuaAppEnableNxMRoduxApportioning
local FFlagLuaAppEnableOneByTwoTileFunnelTelemetry = require(Parent.SharedFlags).FFlagLuaAppEnableOneByTwoTileFunnelTelemetry
local FFlagLuaAppSponsoredGamePreviewVideo = require(Parent.SharedFlags).FFlagLuaAppSponsoredGamePreviewVideo
local FFlagLuaAppSponsoredTileFootnoteText = require(Parent.SharedFlags).FFlagLuaAppSponsoredTileFootnoteText
local T = if FFlagLuaAppEnableOneByTwoTileFunnelTelemetry then {} else nil
local Module = {
	new = function()
		return {}
	end,
	mock = function(p1)
		-- upvalues: OmniRecommendationsContentType (copy), FFlagLuaAppEnableOneByTwoTileFunnelTelemetry (copy)
		local Data = {
			contentType = OmniRecommendationsContentType.Game,
			contentId = p1 or "149757",
			isSponsored = false
		}
		Data.isShowSponsoredLabel = Data.isSponsored
		Data.adId = nil
		Data.payerName = nil
		Data.logoAssetId = nil
		Data.logoAspectRatio = nil
		Data.headline = nil
		Data.subtitle = nil
		Data.ctaText = nil
		Data.tileVariant = nil
		Data.footnoteText = nil
		Data.badgePosition = nil
		Data.badgeAnalyticsId = nil
		Data.badgeType = nil
		Data.badgeText = nil
		Data.badgeIcon = nil
		Data.badgeComponentType = nil
		Data.componentType = nil
		Data.alignmentType = nil
		Data.minRowPadding = nil
		Data.placeIdOverride = nil
		Data.launchDataOverride = nil
		Data.analyticsData = nil
		Data.primaryWideImageAssetId = nil
		Data.primaryWideImageListId = nil
		Data.primaryWideVideoAssetId = nil
		Data.sponsoredGamePreviewVideoEligible = nil
		Data.primaryImageAssetId = nil
		Data.primaryVideoAssetId = nil
		Data.attributionThumbnailAssetId = nil
		Data.clickoutUrl = nil
		
		if FFlagLuaAppEnableOneByTwoTileFunnelTelemetry then
			Data.oneByTwoTileFlowId = nil
			Data.recommendationsRequestId = nil
		end
		return Data
	end
}

function Module.fromGamesApiData(p1)
	-- upvalues: ResultModule (copy), Module (copy), OmniRecommendationsContentType (copy)
	if type(p1.universeId) ~= "number" and type(p1.universeId) ~= "string" then
		return ResultModule.error("TopicContentsEntryModel.fromGamesApiData expects universeId to be a number or a string")
	end
	local NewModule = Module.new()
	NewModule.contentType = OmniRecommendationsContentType.Game
	NewModule.contentId = tostring(p1.universeId)
	NewModule.isSponsored = p1.isSponsored
	NewModule.isShowSponsoredLabel = nil
	
	if p1.isShowSponsoredLabel == nil then
		NewModule.isShowSponsoredLabel = true
	else
		NewModule.isShowSponsoredLabel = p1.isShowSponsoredLabel
	end
	NewModule.adId = p1.nativeAdData
	
	if p1.contentMetadata then
		local ContentMetadata = p1.contentMetadata
		NewModule.badgePosition = ContentMetadata.badgePosition
		NewModule.badgeAnalyticsId = ContentMetadata.badgeAnalyticsId
		NewModule.badgeType = ContentMetadata.badgeType
		NewModule.badgeText = ContentMetadata.badgeText
		NewModule.badgeIcon = ContentMetadata.badgeIcon
		NewModule.badgeComponentType = ContentMetadata.badgeComponentType
	end
	return ResultModule.success(NewModule)
end

function Module.fromOmniAutocompleteApi(p1)
	-- upvalues: ResultModule (copy), Module (copy), OmniRecommendationsContentType (copy)
	if type(p1.universeId) ~= "number" and type(p1.universeId) ~= "string" then
		return ResultModule.error("TopicContentsEntryModel.fromOmniAutocomplete expects universeId to be a number or a string")
	end
	local NewModule = Module.new()
	NewModule.contentType = OmniRecommendationsContentType.Game
	NewModule.contentId = tostring(p1.universeId)
	
	if p1.contentMetadata then
		local ContentMetadata = p1.contentMetadata
		NewModule.badgePosition = ContentMetadata.badgePosition
		NewModule.badgeAnalyticsId = ContentMetadata.badgeAnalyticsId
		NewModule.badgeType = ContentMetadata.badgeType
		NewModule.badgeText = ContentMetadata.badgeText
		NewModule.badgeIcon = ContentMetadata.badgeIcon
		NewModule.badgeComponentType = ContentMetadata.badgeComponentType
	end
	return ResultModule.success(NewModule)
end

function Module.fromExploreApiData(p1)
	-- upvalues: ResultModule (copy), Module (copy), OmniRecommendationsContentType (copy)
	if type(p1.universeId) ~= "number" and type(p1.universeId) ~= "string" then
		return ResultModule.error("TopicContentsEntryModel.fromExploreApiData expects universeId to be a number or a string")
	end
	local NewModule = Module.new()
	NewModule.contentType = OmniRecommendationsContentType.Game
	NewModule.contentId = tostring(p1.universeId)
	NewModule.isSponsored = p1.isSponsored
	NewModule.adId = p1.nativeAdData
	NewModule.isShowSponsoredLabel = nil
	
	if p1.contentMetadata then
		local ContentMetadata = p1.contentMetadata
		NewModule.badgePosition = ContentMetadata.badgePosition
		NewModule.badgeAnalyticsId = ContentMetadata.badgeAnalyticsId
		NewModule.badgeType = ContentMetadata.badgeType
		NewModule.badgeText = ContentMetadata.badgeText
		NewModule.badgeIcon = ContentMetadata.badgeIcon
		NewModule.badgeComponentType = ContentMetadata.badgeComponentType
	end
	return ResultModule.success(NewModule)
end

if FFlagEnableTopSongsSort then
	function Module.songFromExploreApiData(p1)
		-- upvalues: ResultModule (copy), Module (copy), OmniRecommendationsContentType (copy)
		if type(p1.assetId) == "number" or type(p1.assetId) == "string" then
			local NewModule = Module.new()
			NewModule.contentType = OmniRecommendationsContentType.Song
			NewModule.contentId = tostring(p1.assetId)
			NewModule.isSponsored = false
			
			return ResultModule.success(NewModule)
		else
			return ResultModule.error("TopicContentsEntryModel.songFromExploreApiData expects assetId to be a number or a string")
		end
	end
end
function Module.fromOmniRecommendations(p1, RecommendationsRequestId)
	-- upvalues: Module (copy), FFlagLuaAppSponsoredTileFootnoteText (copy), FFlagLuaAppSponsoredGamePreviewVideo (copy), ParseBooleanStringFunction (copy), FFlagLuaAppEnableNxMRoduxApportioning (copy), FFlagLuaAppEnableOneByTwoTileFunnelTelemetry (copy), T (copy), HttpService (copy), ResultModule (copy)
	local NewModule = Module.new()
	NewModule.contentType = p1.contentType
	NewModule.contentId = tostring(p1.contentId)
	
	if p1.contentMetadata then
		NewModule.adId = p1.contentMetadata.EncryptedAdTrackingData or nil
		NewModule.isSponsored = NewModule.adId ~= nil and NewModule.adId ~= ""
		NewModule.isShowSponsoredLabel = nil
		NewModule.payerName = p1.contentMetadata.PayerName or nil
		NewModule.logoAssetId = p1.contentMetadata.LogoAssetId
		NewModule.logoAspectRatio = p1.contentMetadata.LogoAspectRatio
		NewModule.headline = p1.contentMetadata.Headline
		NewModule.subtitle = p1.contentMetadata.Subtitle
		NewModule.ctaText = p1.contentMetadata.CtaText
		NewModule.tileVariant = p1.contentMetadata.TileVariant
		
		if FFlagLuaAppSponsoredTileFootnoteText then
			NewModule.footnoteText = p1.contentMetadata.FootnoteText
		end
		NewModule.badgePosition = p1.contentMetadata.badgePosition
		NewModule.badgeAnalyticsId = p1.contentMetadata.badgeAnalyticsId
		NewModule.badgeType = p1.contentMetadata.badgeType
		NewModule.badgeText = p1.contentMetadata.badgeText
		NewModule.badgeIcon = p1.contentMetadata.badgeIcon
		NewModule.badgeComponentType = p1.contentMetadata.badgeComponentType
		NewModule.componentType = p1.contentMetadata.ComponentType
		NewModule.alignmentType = p1.contentMetadata.AlignmentType
		NewModule.minRowPadding = p1.contentMetadata.MinRowPadding
		NewModule.placeIdOverride = if p1.contentMetadata.PlaceIdOverride then tostring(p1.contentMetadata.PlaceIdOverride) else nil
		NewModule.launchDataOverride = p1.contentMetadata.LaunchDataOverride
		NewModule.primaryWideImageAssetId = if p1.contentMetadata.PrimaryWideImageAssetId and p1.contentMetadata.PrimaryWideImageAssetId ~= "" then p1.contentMetadata.PrimaryWideImageAssetId else nil
		NewModule.primaryWideImageListId = p1.contentMetadata.PrimaryWideImageListId
		NewModule.primaryWideVideoAssetId = p1.contentMetadata.PrimaryWideVideoAssetId
		
		if FFlagLuaAppSponsoredGamePreviewVideo then
			local SponsoredGamePreviewVideoEligible = p1.contentMetadata.SponsoredGamePreviewVideoEligible
			NewModule.sponsoredGamePreviewVideoEligible = if SponsoredGamePreviewVideoEligible then ParseBooleanStringFunction(SponsoredGamePreviewVideoEligible) == true else false
		end
		NewModule.primaryImageAssetId = if FFlagLuaAppEnableNxMRoduxApportioning then p1.contentMetadata.PrimaryImageAssetId else nil
		NewModule.primaryVideoAssetId = if FFlagLuaAppEnableNxMRoduxApportioning then p1.contentMetadata.PrimaryVideoAssetId else nil
		NewModule.attributionThumbnailAssetId = if FFlagLuaAppEnableNxMRoduxApportioning then p1.contentMetadata.AttributionThumbnailAssetId else nil
		NewModule.clickoutUrl = if FFlagLuaAppEnableNxMRoduxApportioning then p1.contentMetadata.ClickoutUrl else nil
	else
		NewModule.adId = nil
		NewModule.isSponsored = false
		NewModule.isShowSponsoredLabel = nil
		NewModule.payerName = nil
		NewModule.placeIdOverride = nil
		NewModule.launchDataOverride = nil
	end
	NewModule.analyticsData = p1.analyticsData
	
	if FFlagLuaAppEnableOneByTwoTileFunnelTelemetry then
		local ContentMetadata = p1.contentMetadata
		
		if ContentMetadata and ContentMetadata.ComponentType == "OneByTwoTile" then
			local Formatted = string.format("%s:%s:%s", RecommendationsRequestId or "", tostring(p1.contentId), ContentMetadata.EncryptedAdTrackingData or "")
			local Entry = T[Formatted]
			
			if Entry == nil then
				Entry = HttpService:GenerateGUID(false):lower()
				T[Formatted] = Entry
			end
			NewModule.oneByTwoTileFlowId = Entry
			NewModule.recommendationsRequestId = RecommendationsRequestId
		end
	end
	return ResultModule.success(NewModule)
end

return Module