local _ = script:FindFirstAncestor("Components").Parent.Parent
local GetTwoByOneDestinationModule = require(script.Parent.getTwoByOneDestination)
local TwoByOneTileTypeModule = require(script.Parent.twoByOneTileType)

local function _(p1): boolean
	return p1 ~= nil and p1 ~= ""
end

local function hasSameContentFields(p1, InputsResult): boolean
	return p1.titleText == InputsResult.titleText and (p1.subtitle == InputsResult.subtitle and (p1.imageAssetId == InputsResult.imageAssetId and (p1.logoAssetId == InputsResult.logoAssetId and (p1.logoAspectRatio == InputsResult.logoAspectRatio and (p1.ctaText == InputsResult.ctaText and (p1.footnoteText == InputsResult.footnoteText and (p1.ageRatingText == InputsResult.ageRatingText and (p1.badgeText == InputsResult.badgeText and (p1.badgeAnalyticsId == InputsResult.badgeAnalyticsId and p1.selectionOrder == InputsResult.selectionOrder))))))))) and p1.rootPlaceId == InputsResult.rootPlaceId
end

return table.freeze({
	createDestination = function(p1)
		-- upvalues: GetTwoByOneDestinationModule (copy)
		local v1 = nil
		local v2 = nil
		
		return function(p2)
			-- upvalues: p1 (copy), v1 (ref), v2 (ref), GetTwoByOneDestinationModule (upval)
			local InputsResult = p1.inputs(p2)
			local v3 = v1
			local v4 = v2
			
			if v4 == nil or v3 == nil or v3.contentType ~= InputsResult.contentType or v3.clickoutUrl ~= InputsResult.clickoutUrl or v3.universeId ~= InputsResult.universeId or v3.ctaText ~= InputsResult.ctaText then
				local TwoByOneDestinationModule = GetTwoByOneDestinationModule(InputsResult.contentType, InputsResult.clickoutUrl, InputsResult.universeId or "", InputsResult.ctaText)
				v1 = InputsResult
				v2 = TwoByOneDestinationModule
				
				return TwoByOneDestinationModule
			else
				return v4
			end
		end
	end,
	createContent = function(p1, Callback)
		-- upvalues: hasSameContentFields (copy)
		local v1 = nil
		local v2 = nil
		local v3 = nil
		
		return function(p2)
			-- upvalues: p1 (copy), Callback (copy), v1 (ref), v3 (ref), v2 (ref), hasSameContentFields (upval)
			local InputsResult = p1.inputs(p2)
			local CallbackResult = Callback(p2)
			local v4 = v1
			local v5 = v3
			
			if v5 == nil or v4 == nil or v2 ~= CallbackResult or not hasSameContentFields(v4, InputsResult) then
				local LogoAspectRatio: number = InputsResult.logoAspectRatio
				local FootnoteText = InputsResult.footnoteText
				local IsNotFootnoteTextMatch: boolean = FootnoteText ~= nil and FootnoteText ~= ""
				local AgeRatingText = InputsResult.ageRatingText
				local IsNotAgeRatingTextMatch: boolean = AgeRatingText ~= nil and AgeRatingText ~= ""
				local config = {
					titleText = InputsResult.titleText,
					subtitle = InputsResult.subtitle,
					imageAssetId = InputsResult.imageAssetId,
					logoAssetId = InputsResult.logoAssetId,
					logoAspectRatio = if LogoAspectRatio == nil or LogoAspectRatio <= 0 then 1 else LogoAspectRatio,
					ctaText = if CallbackResult.hasCta then InputsResult.ctaText else nil,
					footnoteText = if IsNotFootnoteTextMatch then InputsResult.footnoteText else nil,
					ageRatingText = if IsNotAgeRatingTextMatch and not CallbackResult.isAdLink then InputsResult.ageRatingText else nil,
					badgeText = if InputsResult.badgeText == nil or InputsResult.badgeAnalyticsId == nil then nil else InputsResult.badgeText,
					badgeAnalyticsId = if InputsResult.badgeText == nil then nil else InputsResult.badgeAnalyticsId,
					selectionOrder = InputsResult.selectionOrder,
					thumbnailPlaceId = InputsResult.rootPlaceId
				}
				v1 = InputsResult
				v2 = CallbackResult
				v3 = config
				
				return config
			else
				return v5
			end
		end
	end,
	createAdViewability = function(p1, Callback, Callback1)
		-- upvalues: TwoByOneTileTypeModule (copy)
		local v1 = nil
		
		return function(p2)
			-- upvalues: Callback (copy), Callback1 (copy), p1 (copy), v1 (ref), TwoByOneTileTypeModule (upval)
			if not Callback(p2) or Callback1(p2) then
				return nil
			end
			local NativeAdData = p1.inputs(p2).nativeAdData
			local v2 = v1
			
			if NativeAdData == nil then
				return nil
			elseif v2 == nil or v2.encryptedAdTrackingData ~= NativeAdData then
				local config = {
					mediaType = "image",
					encryptedAdTrackingData = NativeAdData,
					tileType = TwoByOneTileTypeModule
				}
				v1 = config
				
				return config
			else
				return v2
			end
		end
	end
})