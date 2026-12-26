-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local _ = require(Parent.DataHydration.ExperienceGuidelines)
local _ = require(Parent.DataHydration.UniverseActivation)
local UniverseConfigurationModule = require(Parent.DataHydration.UniverseConfiguration)
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local PrivacyType = UniverseConfigurationModule.PrivacyType
local GameConfigurationAudienceUnknown = LocalizationStringsModule.GAME_CONFIGURATION_AUDIENCE_UNKNOWN
local Map = {
	[PrivacyType.Public] = LocalizationStringsModule.GAME_CONFIGURATION_AUDIENCE_PUBLIC,
	[PrivacyType.FriendsOnly] = LocalizationStringsModule.GAME_CONFIGURATION_AUDIENCE_FRIENDS_ONLY,
	[PrivacyType.Private] = LocalizationStringsModule.GAME_CONFIGURATION_AUDIENCE_PRIVATE
}
local Map1 = {
	[PrivacyType.Public] = PrivacyType.Public,
	[PrivacyType.FriendsOnly] = PrivacyType.FriendsOnly,
	[PrivacyType.Private] = PrivacyType.Private
}

local function getDescriptorDisplayName(AgeRecommendationDetails) --[[ Line: 60 | Recovered 1 call inlined by the compiler ]]
	local ExperienceDescriptorUsages = AgeRecommendationDetails and AgeRecommendationDetails.experienceDescriptorUsages
	local Items = ExperienceDescriptorUsages and ExperienceDescriptorUsages.items
	local Item = Items and Items[1]
	local DescriptorDisplayName = Item and Item.descriptorDisplayName
	
	return if DescriptorDisplayName == nil or DescriptorDisplayName == "" then nil else DescriptorDisplayName
end

local function getContentRatingText(p1)
	-- upvalues: getDescriptorDisplayName (copy)
	local AgeRecommendationDetails = p1 and p1.ageRecommendationDetails
	local AgeRecommendationSummary = AgeRecommendationDetails and AgeRecommendationDetails.ageRecommendationSummary
	local AgeRecommendation = AgeRecommendationSummary and AgeRecommendationSummary.ageRecommendation
	
	if AgeRecommendation == nil then
		return nil
	end
	local DisplayName = AgeRecommendation.displayName
	
	if DisplayName == nil or DisplayName == "" then
		DisplayName = AgeRecommendation.contentMaturity
	end
	if DisplayName == nil or DisplayName == "" then
		return DisplayName
	else
		local DescriptorDisplayName = getDescriptorDisplayName(AgeRecommendationDetails)
		
		return if DescriptorDisplayName == nil then DisplayName else `{DisplayName} - {DescriptorDisplayName}`
	end
end

return {
	AudienceTextByPrivacyType = Map,
	UNKNOWN_AUDIENCE_TEXT = GameConfigurationAudienceUnknown,
	getAudience = function(p1)
		-- upvalues: Map1 (copy), UniverseConfigurationModule (copy)
		if p1 == nil then
			return nil
		elseif p1.audiences == nil then
			local PrivacyType = p1.privacyType
			
			return if PrivacyType == nil then nil else Map1[PrivacyType]
		else
			return UniverseConfigurationModule.getPrivacyTypeForAudiences(p1.audiences)
		end
	end,
	getAudienceText = function(p1)
		-- upvalues: Map1 (copy), UniverseConfigurationModule (copy), Map (copy)
		if p1 == nil then
			return nil
		end
		local PrivacyTypeForAudiences = nil
		if p1 == nil then
			PrivacyTypeForAudiences = nil
		elseif p1.audiences == nil then
			local PrivacyType = p1.privacyType
			PrivacyTypeForAudiences = if PrivacyType == nil then nil else Map1[PrivacyType]
		else
			PrivacyTypeForAudiences = UniverseConfigurationModule.getPrivacyTypeForAudiences(p1.audiences)
		end
		return if PrivacyTypeForAudiences == nil then nil else Map[PrivacyTypeForAudiences]
	end,
	getContentRatingText = getContentRatingText,
	getContentMaturityText = function(p1, p2, p3)
		-- upvalues: getContentRatingText (copy)
		if p3 then
			local AgeRecommendationDetails = p2 and p2.ageRecommendationDetails
			local AgeRecommendationSummary = AgeRecommendationDetails and AgeRecommendationDetails.ageRecommendationSummary
			local AgeRecommendation = AgeRecommendationSummary and AgeRecommendationSummary.ageRecommendation
			local DisplayName = AgeRecommendation and AgeRecommendation.displayName
			local DisplayName1 = if DisplayName == nil or DisplayName == "" then nil else DisplayName
			
			if DisplayName1 ~= nil then
				local AgeRecommendationDetails1 = p2 and p2.ageRecommendationDetails
				local ExperienceDescriptorUsages = AgeRecommendationDetails1 and AgeRecommendationDetails1.experienceDescriptorUsages
				local ExperienceDescriptorUsage = ExperienceDescriptorUsages and ExperienceDescriptorUsages[1]
				local DescriptorDisplayName = ExperienceDescriptorUsage and ExperienceDescriptorUsage.descriptorDisplayName
				local DescriptorDisplayName1 = if DescriptorDisplayName == nil or DescriptorDisplayName == "" then nil else DescriptorDisplayName
				
				return if DescriptorDisplayName1 == nil then DisplayName1 else `{DisplayName1} - {DescriptorDisplayName1}`
			end
		end
		return (getContentRatingText(p1))
	end,
	getProvisionalRatingText = function(p1)
		local AgeRecommendationDetails = p1 and p1.ageRecommendationDetails
		local AgeRecommendationSummary = AgeRecommendationDetails and AgeRecommendationDetails.ageRecommendationSummary
		local AgeRecommendation = AgeRecommendationSummary and AgeRecommendationSummary.ageRecommendation
		local DisplayName = AgeRecommendation and AgeRecommendation.displayName
		
		return if DisplayName == nil or DisplayName == "" then nil else DisplayName
	end,
	getProvisionalRatingDescriptor = function(p1)
		local AgeRecommendationDetails = p1 and p1.ageRecommendationDetails
		local ExperienceDescriptorUsages = AgeRecommendationDetails and AgeRecommendationDetails.experienceDescriptorUsages
		local ExperienceDescriptorUsage = ExperienceDescriptorUsages and ExperienceDescriptorUsages[1]
		local DescriptorDisplayName = ExperienceDescriptorUsage and ExperienceDescriptorUsage.descriptorDisplayName
		
		return if DescriptorDisplayName == nil or DescriptorDisplayName == "" then nil else DescriptorDisplayName
	end
}