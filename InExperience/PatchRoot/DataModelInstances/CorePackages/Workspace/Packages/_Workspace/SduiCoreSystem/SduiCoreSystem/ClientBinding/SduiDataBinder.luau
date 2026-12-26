-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 23.1ms ]]

local LocalizationService = game:GetService("LocalizationService")
local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local _ = require(Parent.ServiceContractsProto)
local DataHydrationModule = require(Parent.DataHydration)
local _ = require(Parent.Signals)
local DisplayModule = require(Parent.Display)
local ResponsiveModule = require(Parent.Responsive)
local SduiDataBindingResponsiveFieldName = require(SduiCoreSystem.ClientBinding.SduiDataBindingFieldNames).SduiDataBindingResponsiveFieldName
local TryGetPathFromDataModule = require(SduiCoreSystem.ClientBinding.tryGetPathFromData)
local SduiDataBindingContentTypeModule = require(SduiCoreSystem.ClientBinding.SduiDataBindingContentType)
local SduiDataBinderTransformUtilsModule = require(SduiCoreSystem.ClientBinding.SduiDataBinderTransformUtils)
local GetZendeskUrlFunction = require(Parent.DiscoveryUtils).getZendeskUrl
local GetSduiPolicyStoreModule = require(SduiCoreSystem.ClientBinding.getSduiPolicyStore)
local ResolveSduiPolicyFieldModule = require(SduiCoreSystem.ClientBinding.resolveSduiPolicyField)
local GetSduiServiceDependenciesStoreModule = require(SduiCoreSystem.ClientBinding.getSduiServiceDependenciesStore)
local GetSduiClientPageScopeModule = require(SduiCoreSystem.ClientBinding.getSduiClientPageScope)
local SduiCapabilitiesModule = require(SduiCoreSystem.ClientBinding.SduiCapabilities)
local _ = require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)
local _ = require(SduiCoreSystem.SduiBuilderTypes)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagLuaAppMediaGalleryGamepadSupport = SharedFlagsModule.FFlagLuaAppMediaGalleryGamepadSupport
local FFlagLuaAppEdpKeepFullPageOnPortraitRotation = SharedFlagsModule.FFlagLuaAppEdpKeepFullPageOnPortraitRotation
local FFlagSduiMarketplaceCatalogCategorySupport = SharedFlagsModule.FFlagSduiMarketplaceCatalogCategorySupport
local FFlagSduiMarketplaceCatalogSortSupport = SharedFlagsModule.FFlagSduiMarketplaceCatalogSortSupport
local FFlagSduiAddMarketplaceEntityDataHydration = SharedFlagsModule.FFlagSduiAddMarketplaceEntityDataHydration
local FFlagSduiAddCollectibleItemDataHydration = SharedFlagsModule.FFlagSduiAddCollectibleItemDataHydration
local FFlagSduiLeaderboardComponent = SharedFlagsModule.FFlagSduiLeaderboardComponent
local FFlagSduiCapabilityBindings = SharedFlagsModule.FFlagSduiCapabilityBindings
local FFlagSduiSupportRatingNoPercent = SharedFlagsModule.FFlagSduiSupportRatingNoPercent
local FFlagSduiAddMarketplaceItemFavoriteHydrationModule = require(SduiCoreSystem.FFlagSduiAddMarketplaceItemFavoriteHydration)
local FFlagSduiUniverseOnlyFetchFetchableFields = SharedFlagsModule.FFlagSduiUniverseOnlyFetchFetchableFields
local FFlagSduiBuyRobuxHydration = SharedFlagsModule.FFlagSduiBuyRobuxHydration
local FFlagSduiToggleGamePassVote = SharedFlagsModule.FFlagSduiToggleGamePassVote
local FFlagEnableGroupSidebarSdui = SharedFlagsModule.FFlagEnableGroupSidebarSdui
local DataStatus = DataHydrationModule.DataHydrationTypes.DataStatus
local ProtobufTimestampToLocalTimeStringFunction = SduiDataBinderTransformUtilsModule.protobufTimestampToLocalTimeString

local function updateBadgesInfoStore(Badge) --[[ Line: 81 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: DataHydrationModule (copy)
	DataHydrationModule.Badges.getBadgeInfoStore(false).updateBadges(Badge)
end

local function updateCreatorInfoStore(Creator) --[[ Line: 85 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: DataHydrationModule (copy)
	DataHydrationModule.Creator.getCreatorInfoStore(false).updateCreatorInfos(Creator)
end

local function updateGameInfos(Universe) --[[ Line: 89 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: DataHydrationModule (copy)
	DataHydrationModule.Game.getGameInfoStore(false).updateGameInfos(Universe, false)
end

local function updateAgeRecommendations(AgeRecommendation) --[[ Line: 95 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: DataHydrationModule (copy)
	DataHydrationModule.Game.getAgeRecommendationStore(false).updateAgeRecommendations(AgeRecommendation)
end

local function updateSocialLinkInfos(SocialLink) --[[ Line: 99 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: DataHydrationModule (copy)
	DataHydrationModule.SocialLink.getSocialLinkInfoStore(false).updateSocialLinkInfos(SocialLink)
end

local function updateMediaAssetStore(MediaAsset) --[[ Line: 103 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: DataHydrationModule (copy)
	DataHydrationModule.MediaAsset.getMediaAssetStore(false).updateMediaAssets(MediaAsset)
end

local function updateExperienceEventInfoStore(Event) --[[ Line: 107 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: DataHydrationModule (copy)
	DataHydrationModule.ExperienceEvents.getExperienceEventInfoStore(false).updateExperienceEventInfos(Event)
end

local function updateMarketplaceCatalogCategoryStore(MarketplaceCatalogCategory) --[[ Line: 111 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: DataHydrationModule (copy)
	DataHydrationModule.MarketplaceCatalogCategory.getMarketplaceCatalogCategoryStore(false).updateMarketplaceCatalogCategories(MarketplaceCatalogCategory)
end

local function updateMarketplaceCatalogSortStore(CatalogSort) --[[ Line: 117 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: DataHydrationModule (copy)
	DataHydrationModule.MarketplaceCatalogSort.getMarketplaceCatalogSortStore(false).updateMarketplaceCatalogSorts(CatalogSort)
end

local function updateMarketplaceAssetInfoStore(MarketplaceAsset) --[[ Line: 121 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: DataHydrationModule (copy)
	DataHydrationModule.MarketplaceAsset.getMarketplaceAssetStore(false).updateMarketplaceAssetInfos(MarketplaceAsset)
end

local function updateMarketplaceBundleInfoStore(MarketplaceBundle) --[[ Line: 125 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: DataHydrationModule (copy)
	DataHydrationModule.MarketplaceBundle.getMarketplaceBundleStore(false).updateMarketplaceBundleInfos(MarketplaceBundle)
end

local function updateMarketplaceLookInfoStore(MarketplaceLook) --[[ Line: 129 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: DataHydrationModule (copy)
	DataHydrationModule.MarketplaceLook.getMarketplaceLookStore(false).updateMarketplaceLookInfos(MarketplaceLook)
end

local function updateMarketplaceAssetFavoriteStore(MarketplaceAssetUserFavorite) --[[ Line: 133 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: DataHydrationModule (copy)
	DataHydrationModule.MarketplaceItemFavorite.getMarketplaceAssetFavoriteStore(false).updateItems(MarketplaceAssetUserFavorite)
end

local function updateMarketplaceBundleFavoriteStore(MarketplaceBundleUserFavorite) --[[ Line: 137 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: DataHydrationModule (copy)
	DataHydrationModule.MarketplaceItemFavorite.getMarketplaceBundleFavoriteStore(false).updateItems(MarketplaceBundleUserFavorite)
end

local function updateCollectibleItemInfoStore(CollectibleItem) --[[ Line: 141 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: DataHydrationModule (copy)
	DataHydrationModule.CollectibleItem.getCollectibleItemStore(false).updateCollectibleItemInfos(CollectibleItem)
end

local function updateLeaderboardStatsStore(LeaderboardStats) --[[ Line: 145 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: DataHydrationModule (copy)
	DataHydrationModule.LeaderboardStats.getLeaderboardStatsStore(false).updateLeaderboardStatsBatch(LeaderboardStats)
end

local function updateGamePassStore(GamePass) --[[ Line: 149 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: DataHydrationModule (copy)
	DataHydrationModule.Game.getGamePassStore(false).updateGamePassInfos(GamePass)
end

local function updateGamePassVoteStore(GamePassVote)
	-- upvalues: DataHydrationModule (copy)
	local T = {}
	
	for i, Value in GamePassVote do
		T[i] = {
			totalUpVotes = tonumber(Value.totalUpVotes) or 0,
			totalDownVotes = tonumber(Value.totalDownVotes) or 0,
			userVote = Value.userVote
		}
	end
	DataHydrationModule.Game.getGamePassVoteStore(false).updateGamePassVotes(T)
end

local function updatePlayabilityStore(Playability) --[[ Line: 172 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: DataHydrationModule (copy)
	DataHydrationModule.Game.getPlayabilityStore(false).updatePlayabilities(Playability)
end

local function updateGameDeveloperProductStore(GameDeveloperProduct) --[[ Line: 176 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: DataHydrationModule (copy)
	DataHydrationModule.Game.getGameDeveloperProductStore(false).updateGameDeveloperProductInfos(GameDeveloperProduct)
end

local function updateGameSubscriptionStore(GameSubscription) --[[ Line: 180 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: DataHydrationModule (copy)
	DataHydrationModule.Game.getGameSubscriptionStore(false).updateGameSubscriptionInfos(GameSubscription)
end

local function updateNotificationBadgeStore(NotificationBadge) --[[ Line: 184 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: DataHydrationModule (copy)
	DataHydrationModule.NotificationBadge.getNotificationBadgeStore(false).updateNotificationBadges(NotificationBadge)
end

local function updateBuyRobuxStores(p1)
	-- upvalues: DataHydrationModule (copy)
	local BuyRobux = DataHydrationModule.BuyRobux
	
	if p1.buyRobuxOneTimeProduct then
		BuyRobux.getOneTimeProductStore(false).updateInfos(p1.buyRobuxOneTimeProduct)
	end
	if p1.buyRobuxSubscriptionProduct then
		BuyRobux.getSubscriptionProductStore(false).updateInfos(p1.buyRobuxSubscriptionProduct)
	end
	if p1.buyRobuxPendingTransfer then
		BuyRobux.getPendingTransferStore(false).updateInfos(p1.buyRobuxPendingTransfer)
	end
	if p1.buyRobuxBonusItem then
		BuyRobux.getBonusItemStore(false).updateInfos(p1.buyRobuxBonusItem)
	end
end

local function updateFavoritesStore(UniverseUserFavorite) --[[ Line: 209 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: DataHydrationModule (copy)
	DataHydrationModule.Game.getFavoritesStore(false).updateItems(UniverseUserFavorite)
end

local function updateUserVoteStore(UniverseUserVote) --[[ Line: 213 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: DataHydrationModule (copy)
	DataHydrationModule.Game.getVotesStore(false).updateUserVoteItems(UniverseUserVote)
end

local function updateVoteCountsFromUniverses(Universe)
	-- upvalues: DataHydrationModule (copy)
	local T = {}
	local Flag = false
	
	for i, Value in Universe do
		local Number: number? = tonumber(Value.totalUpVotes)
		local Number1: number? = tonumber(Value.totalDownVotes)
		
		if Number and Number1 then
			T[i] = { upVotes = Number, downVotes = Number1 }
			Flag = true
		end
	end
	if Flag then
		DataHydrationModule.Game.getVotesStore(false).updateVoteItems(T)
	end
end

local function updateGroupInfoStore(Community) --[[ Line: 240 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: DataHydrationModule (copy)
	DataHydrationModule.Group.getGroupInfoStore(false).updateGroupInfos(Community)
end

local function calculateBadgeDerivedField(p1, p2, _)
	-- upvalues: ProtobufTimestampToLocalTimeStringFunction (copy)
	if p1 == "created_time_formatted" then
		local CreatedTime = p2 and (p2.created_time or p2.createdTime)
		
		return CreatedTime and ProtobufTimestampToLocalTimeStringFunction(CreatedTime)
	elseif p1 == "updated_time_formatted" then
		local UpdatedTime = p2 and (p2.updated_time or p2.updatedTime)
		
		return UpdatedTime and ProtobufTimestampToLocalTimeStringFunction(UpdatedTime)
	elseif p1 == "awarded_time_formatted" then
		local AwardedTime = p2 and (p2.awarded_time or p2.awardedTime)
		
		return AwardedTime and ProtobufTimestampToLocalTimeStringFunction(AwardedTime)
	else
		return nil
	end
end

local function calculateUniverseDerivedField(p1, p2, _)
	-- upvalues: DataHydrationModule (copy), FFlagSduiSupportRatingNoPercent (copy), LocalizationService (copy), GetZendeskUrlFunction (copy)
	if p1 == "rating_text_formatted_brief" then
		local Number: number = tonumber(p2.totalUpVotes) or 0
		local Number1: number = tonumber(p2.totalDownVotes) or 0
		
		return DataHydrationModule.Game.VotesUtils.getRatingDisplayText({
			upVotes = Number,
			downVotes = Number1,
			rating = DataHydrationModule.Game.VotesUtils.calculateRating(Number, Number1)
		})
	elseif FFlagSduiSupportRatingNoPercent and p1 == "rating_text_no_percent" then
		local Number: number = tonumber(p2.totalUpVotes) or 0
		local Number2: number = tonumber(p2.totalDownVotes) or 0
		
		return DataHydrationModule.Game.VotesUtils.getRatingDisplayText({
			upVotes = Number,
			downVotes = Number2,
			rating = DataHydrationModule.Game.VotesUtils.calculateRating(Number, Number2)
		}, true)
	elseif p1 == "refund_policy_learn_more_url" then
		return GetZendeskUrlFunction(nil, LocalizationService.RobloxLocaleId, p2 and p2.refund_article_id)
	else
		return nil
	end
end

local function calculateAgeRecommendationDerivedField(p1, p2, _)
	-- upvalues: DataHydrationModule (copy)
	if p1 == "content_rating_image" then
		local IgrsRating = p2 and p2.igrsRating
		
		return IgrsRating and DataHydrationModule.Game.AgeRecommendationUtils.getIgrsImage(IgrsRating)
	end
	if p1 == "filtered_descriptors" then
		local List = {}
		
		if p2 and p2.descriptors then
			for _, Descriptor in p2.descriptors do
				if Descriptor.contains == true and Descriptor.displayName and Descriptor.displayName ~= "" then
					table.insert(List, { displayName = Descriptor.displayName })
				end
			end
		end
		return List
	else
		if p1 ~= "contains_strong_language" then
			return nil
		end
		if p2 and p2.descriptors then
			for _, Descriptor in p2.descriptors do
				if Descriptor.contains == true and Descriptor.name == "strong-language" then
					return true
				end
			end
		end
		return false
	end
end

local function getDataObjectSignal(Community, _, p3, p4)
	-- upvalues: DataHydrationModule (copy), SduiDataBindingContentTypeModule (copy), FFlagEnableGroupSidebarSdui (copy), FFlagSduiToggleGamePassVote (copy), FFlagSduiMarketplaceCatalogCategorySupport (copy), FFlagSduiMarketplaceCatalogSortSupport (copy), FFlagSduiAddMarketplaceEntityDataHydration (copy), FFlagSduiAddMarketplaceItemFavoriteHydrationModule (copy), FFlagSduiAddCollectibleItemDataHydration (copy), FFlagSduiLeaderboardComponent (copy), FFlagSduiBuyRobuxHydration (copy)
	if Community == "badge" then
		return DataHydrationModule.Badges.getBadgeInfoStore(false).getBadgeInfo((tostring(p3)))
	elseif Community == "creator" then
		return DataHydrationModule.Creator.getCreatorInfoStore(false).getCreatorInfo(p3)
	elseif Community == "universe" then
		if p4 then
			return DataHydrationModule.Game.getGameInfoStore(false).getAndFetchGameInfo(p3)
		else
			return DataHydrationModule.Game.getGameInfoStore(false).getGameInfo(p3)
		end
	elseif Community == "ageRecommendation" then
		if p4 then
			return DataHydrationModule.Game.getAgeRecommendationStore(false).getAndFetchAgeRecommendation(p3)
		else
			return DataHydrationModule.Game.getAgeRecommendationStore(false).getAgeRecommendation(p3)
		end
	elseif Community == "socialLink" then
		return DataHydrationModule.SocialLink.getSocialLinkInfoStore(false).getSocialLinkInfo(p3)
	elseif Community == "mediaAsset" then
		return DataHydrationModule.MediaAsset.getMediaAssetStore(false).getMediaAsset(p3)
	elseif Community == "playability" then
		if p4 then
			return DataHydrationModule.Game.getPlayabilityStore(false).getAndFetchPlayability((tostring(p3)))
		else
			return DataHydrationModule.Game.getPlayabilityStore(false).getPlayability((tostring(p3)))
		end
	elseif Community == SduiDataBindingContentTypeModule.universeUserVote then
		return DataHydrationModule.Game.getVotesStore(false).getUserVote(p3)
	elseif Community == SduiDataBindingContentTypeModule.universeUserFavorite then
		if p4 then
			return DataHydrationModule.Game.getFavoritesStore(false).getAndFetchFavorite(p3)
		else
			return DataHydrationModule.Game.getFavoritesStore(false).getFavorite(p3)
		end
	elseif Community == SduiDataBindingContentTypeModule.universeUserFollow then
		if p4 then
			return DataHydrationModule.Game.getFollowingsStore(false).getAndFetchFollowing(p3)
		else
			return DataHydrationModule.Game.getFollowingsStore(false).getFollowing(p3)
		end
	elseif Community == SduiDataBindingContentTypeModule.universeUserVoteFeedbackMetadata then
		if p4 then
			return DataHydrationModule.Game.getUserVoteFeedbackMetadataStore(false).getAndFetchUserVoteFeedbackMetadata((tostring(p3)))
		else
			return DataHydrationModule.Game.getUserVoteFeedbackMetadataStore(false).getUserVoteFeedbackMetadata((tostring(p3)))
		end
	elseif FFlagEnableGroupSidebarSdui and Community == SduiDataBindingContentTypeModule.community then
		return DataHydrationModule.Group.getGroupInfoStore(false).getGroupInfo(p3)
	elseif Community == "gamePass" then
		return DataHydrationModule.Game.getGamePassStore(false).getGamePassInfo((tostring(p3)))
	elseif FFlagSduiToggleGamePassVote and Community == SduiDataBindingContentTypeModule.gamePassVote then
		return DataHydrationModule.Game.getGamePassVoteStore(false).getGamePassVote((tostring(p3)))
	elseif Community == "event" then
		return DataHydrationModule.ExperienceEvents.getExperienceEventInfoStore(false).getExperienceEventInfo(p3)
	elseif FFlagSduiMarketplaceCatalogCategorySupport and Community == "marketplaceCatalogCategory" then
		return DataHydrationModule.MarketplaceCatalogCategory.getMarketplaceCatalogCategoryStore(false).getMarketplaceCatalogCategory(p3)
	elseif FFlagSduiMarketplaceCatalogSortSupport and Community == "marketplaceCatalogSort" then
		return DataHydrationModule.MarketplaceCatalogSort.getMarketplaceCatalogSortStore(false).getMarketplaceCatalogSort(p3)
	elseif Community == "song" then
		return DataHydrationModule.Song.getSongInfoStore(false).getSongInfo((tostring(p3)))
	elseif FFlagSduiAddMarketplaceEntityDataHydration then
		if Community == "marketplaceAsset" then
			return DataHydrationModule.MarketplaceAsset.getMarketplaceAssetStore(false).getMarketplaceAssetInfo(p3)
		elseif Community == "marketplaceBundle" then
			return DataHydrationModule.MarketplaceBundle.getMarketplaceBundleStore(false).getMarketplaceBundleInfo(p3)
		elseif Community == "marketplaceLook" then
			return DataHydrationModule.MarketplaceLook.getMarketplaceLookStore(false).getMarketplaceLookInfo(p3)
		end
	end
	if FFlagSduiAddMarketplaceItemFavoriteHydrationModule then
		if Community == SduiDataBindingContentTypeModule.marketplaceAssetUserFavorite then
			local MarketplaceAssetFavoriteStore = DataHydrationModule.MarketplaceItemFavorite.getMarketplaceAssetFavoriteStore(false)
			
			return if p4 then MarketplaceAssetFavoriteStore.getAndFetchFavorite((tostring(p3))) else MarketplaceAssetFavoriteStore.getFavorite((tostring(p3)))
		elseif Community == SduiDataBindingContentTypeModule.marketplaceBundleUserFavorite then
			local MarketplaceBundleFavoriteStore = DataHydrationModule.MarketplaceItemFavorite.getMarketplaceBundleFavoriteStore(false)
			
			return if p4 then MarketplaceBundleFavoriteStore.getAndFetchFavorite((tostring(p3))) else MarketplaceBundleFavoriteStore.getFavorite((tostring(p3)))
		end
	end
	if FFlagSduiAddCollectibleItemDataHydration and Community == "collectibleItem" then
		return DataHydrationModule.CollectibleItem.getCollectibleItemStore(false).getCollectibleItemInfo(p3)
	elseif FFlagSduiLeaderboardComponent and Community == "leaderboardStats" then
		return DataHydrationModule.LeaderboardStats.getLeaderboardStatsStore(false).getLeaderboardStats((tostring(p3)))
	elseif Community == "gameDeveloperProduct" then
		return DataHydrationModule.Game.getGameDeveloperProductStore(false).getGameDeveloperProductInfo((tostring(p3)))
	elseif Community == "gameSubscription" then
		return DataHydrationModule.Game.getGameSubscriptionStore(false).getGameSubscriptionInfo((tostring(p3)))
	elseif Community == "notificationBadge" then
		return DataHydrationModule.NotificationBadge.getNotificationBadgeStore(false).getNotificationBadge((tostring(p3)))
	elseif FFlagSduiBuyRobuxHydration then
		if Community == "buyRobuxOneTimeProduct" then
			return DataHydrationModule.BuyRobux.getOneTimeProductStore(false).getInfo((tostring(p3)))
		elseif Community == "buyRobuxSubscriptionProduct" then
			return DataHydrationModule.BuyRobux.getSubscriptionProductStore(false).getInfo((tostring(p3)))
		elseif Community == "buyRobuxPendingTransfer" then
			return DataHydrationModule.BuyRobux.getPendingTransferStore(false).getInfo((tostring(p3)))
		elseif Community == "buyRobuxBonusItem" then
			return DataHydrationModule.BuyRobux.getBonusItemStore(false).getInfo((tostring(p3)))
		end
	end
	return nil
end

local Data = {
	responsive = true,
	policy = true,
	clientPageScope = true,
	capability = if FFlagSduiCapabilityBindings then true else nil
}

local function calculateDerivedFieldValue(GamePassVote, p3, DataResult, p4)
	-- upvalues: calculateBadgeDerivedField (copy), calculateUniverseDerivedField (copy), calculateAgeRecommendationDerivedField (copy), SduiDataBindingContentTypeModule (copy), DataHydrationModule (copy), FFlagSduiToggleGamePassVote (copy), GetSduiServiceDependenciesStoreModule (copy)
	if GamePassVote == "badge" then
		return (calculateBadgeDerivedField(p3, DataResult, p4))
	elseif GamePassVote == "universe" then
		return calculateUniverseDerivedField(p3, DataResult, p4)
	elseif GamePassVote == "ageRecommendation" then
		return (calculateAgeRecommendationDerivedField(p3, DataResult, p4))
	elseif GamePassVote == SduiDataBindingContentTypeModule.universeUserVoteFeedbackMetadata then
		return DataHydrationModule.Game.getUserVoteFeedbackMetadataStore(false).calculateDerivedField(p3, DataResult, p4)
	elseif FFlagSduiToggleGamePassVote and GamePassVote == SduiDataBindingContentTypeModule.gamePassVote then
		return DataHydrationModule.Game.getGamePassVoteStore(false).calculateDerivedField(p3, DataResult, p4)
	elseif GamePassVote == "event" then
		return DataHydrationModule.ExperienceEvents.getExperienceEventInfoStore(false).calculateDerivedField(p3, DataResult, p4, GetSduiServiceDependenciesStoreModule().getDependencies("SduiDataBinder").localization)
	else
		return nil
	end
end

local function getUniverseIcon(p3, p4, Large)
	-- upvalues: DataHydrationModule (copy)
	local AndFetchGameIcon = DataHydrationModule.Game.getGameIconStore(false).getAndFetchGameIcon(tostring(p3), Large)
	local DataResult = AndFetchGameIcon.data(p4)
	local StatusResult = AndFetchGameIcon.status(p4)
	
	if DataResult and DataResult.url then
		return DataResult.url, StatusResult
	else
		return nil, StatusResult
	end
end

local function getUniverseVoteRatingText(p3, p4, p5)
	-- upvalues: DataHydrationModule (copy)
	local Vote = DataHydrationModule.Game.getVotesStore(false).getVote(p3)
	local DataResult = Vote.data(p4)
	local StatusResult = Vote.status(p4)
	local UpVotes = if DataResult then DataResult.upVotes else 0
	local DownVotes = if DataResult then DataResult.downVotes else 0
	
	return DataHydrationModule.Game.VotesUtils.getRatingDisplayText({
		upVotes = UpVotes,
		downVotes = DownVotes,
		rating = DataHydrationModule.Game.VotesUtils.calculateRating(UpVotes, DownVotes)
	}, p5), StatusResult
end

local function resolveFieldFromData(p3, Entry, p4, p5)
	-- upvalues: TryGetPathFromDataModule (copy), calculateDerivedFieldValue (copy)
	if p4 == nil then
		return false, nil
	end
	local TryGetPathFromDataModuleResult, TryGetPathFromDataModuleResult2 = TryGetPathFromDataModule(p4, Entry, 2)
	
	if TryGetPathFromDataModuleResult then
		return true, TryGetPathFromDataModuleResult2
	elseif #Entry == 2 then
		local DerivedFieldValue = calculateDerivedFieldValue(p3, Entry[2], p4, p5)
		
		return DerivedFieldValue ~= nil, DerivedFieldValue
	else
		return false, nil
	end
end

local function getDataHydrationField(p3, Entry, p4, p5, p6)
	-- upvalues: getDataObjectSignal (copy), TryGetPathFromDataModule (copy), calculateDerivedFieldValue (copy)
	if #Entry < 2 then
		return nil, nil
	end
	local DataObjectSignal = getDataObjectSignal(p3, Entry, p4, p6)
	
	if not DataObjectSignal then
		error(`No available data object for {p3} {table.concat(Entry, ".")} for id: {p4}`)
	end
	local DataResult = DataObjectSignal.data(p5)
	local StatusResult = DataObjectSignal.status(p5)
	
	if not DataResult then
		return nil, StatusResult
	end
	local TryGetPathFromDataModuleResult, TryGetPathFromDataModuleResult2 = TryGetPathFromDataModule(DataResult, Entry, 2)
	
	if TryGetPathFromDataModuleResult then
		return TryGetPathFromDataModuleResult2, StatusResult
	elseif #Entry == 2 then
		return calculateDerivedFieldValue(p3, Entry[2], DataResult, p5), StatusResult
	else
		return nil, StatusResult
	end
end

local Data1 = {
	badge = getDataHydrationField,
	creator = getDataHydrationField,
	universe = function(p7, Entry, p8, p9, p10)
		-- upvalues: getUniverseIcon (copy), DataHydrationModule (copy), getUniverseVoteRatingText (copy), FFlagSduiSupportRatingNoPercent (copy), getDataHydrationField (copy), TryGetPathFromDataModule (copy), calculateDerivedFieldValue (copy), FFlagSduiUniverseOnlyFetchFetchableFields (copy), DataStatus (copy)
		if #Entry == 2 then
			if Entry[2] == "icon" then
				return getUniverseIcon(p8, p9)
			end
			if Entry[2] == "largeIcon" then
				return getUniverseIcon(p8, p9, DataHydrationModule.Game.GameIconSize.Large)
			end
			if Entry[2] == "rating_text_formatted_brief" then
				return getUniverseVoteRatingText(p8, p9)
			end
			if FFlagSduiSupportRatingNoPercent and Entry[2] == "rating_text_no_percent" then
				return getUniverseVoteRatingText(p8, p9, true)
			end
		end
		if not p10 then
			return getDataHydrationField(p7, Entry, p8, p9, p10)
		end
		local GameInfoStore = DataHydrationModule.Game.getGameInfoStore(false)
		local GameInfo, GameInfo2 = GameInfoStore.getGameInfo(p8)
		local DataResult = GameInfo.data(p9)
		local StatusResult = GameInfo.status(p9)
		local v1 = nil
		local Flag = nil
		
		if DataResult == nil then
			Flag = false
			v1 = nil
		else
			local TryGetPathFromDataModuleResult, TryGetPathFromDataModuleResult2 = TryGetPathFromDataModule(DataResult, Entry, 2)
			
			if TryGetPathFromDataModuleResult then
				Flag = true
				v1 = TryGetPathFromDataModuleResult2
			elseif #Entry == 2 then
				local DerivedFieldValue = calculateDerivedFieldValue(p7, Entry[2], DataResult, p9)
				Flag = DerivedFieldValue ~= nil
				v1 = DerivedFieldValue
			else
				Flag = false
				v1 = nil
			end
		end
		if Flag then
			return v1, StatusResult
		end
		local NoFetchableFields = if FFlagSduiUniverseOnlyFetchFetchableFields then not GameInfoStore.fetchableFields or GameInfoStore.fetchableFields[Entry[2]] == true else nil
		
		if GameInfo2 and (not FFlagSduiUniverseOnlyFetchFetchableFields or FFlagSduiUniverseOnlyFetchFetchableFields and (DataResult == nil or NoFetchableFields)) then
			GameInfoStore.getAndFetchGameInfo(p8)
			
			return nil, DataStatus.NotReady
		else
			return nil, StatusResult
		end
	end,
	ageRecommendation = getDataHydrationField,
	mediaAsset = getDataHydrationField,
	socialLink = getDataHydrationField,
	event = getDataHydrationField,
	marketplaceCatalogCategory = if FFlagSduiMarketplaceCatalogCategorySupport then getDataHydrationField else nil,
	marketplaceCatalogSort = if FFlagSduiMarketplaceCatalogSortSupport then getDataHydrationField else nil,
	marketplaceAsset = if FFlagSduiAddMarketplaceEntityDataHydration then getDataHydrationField else nil,
	marketplaceBundle = if FFlagSduiAddMarketplaceEntityDataHydration then getDataHydrationField else nil,
	marketplaceLook = if FFlagSduiAddMarketplaceEntityDataHydration then getDataHydrationField else nil,
	marketplaceAssetUserFavorite = if FFlagSduiAddMarketplaceItemFavoriteHydrationModule then getDataHydrationField else nil,
	marketplaceBundleUserFavorite = if FFlagSduiAddMarketplaceItemFavoriteHydrationModule then getDataHydrationField else nil,
	collectibleItem = if FFlagSduiAddCollectibleItemDataHydration then getDataHydrationField else nil,
	leaderboardStats = if FFlagSduiLeaderboardComponent then getDataHydrationField else nil,
	song = getDataHydrationField,
	gamePass = getDataHydrationField,
	gamePassVote = if FFlagSduiToggleGamePassVote then getDataHydrationField else nil,
	gameDeveloperProduct = getDataHydrationField,
	gameSubscription = getDataHydrationField,
	playability = getDataHydrationField,
	universeUserVote = getDataHydrationField,
	universeUserFavorite = getDataHydrationField,
	universeUserFollow = getDataHydrationField,
	universeUserVoteFeedbackMetadata = getDataHydrationField,
	userProfile = DataHydrationModule.UserProfile and DataHydrationModule.UserProfile.resolveField,
	community = if FFlagEnableGroupSidebarSdui then getDataHydrationField else nil,
	notificationBadge = getDataHydrationField,
	buyRobuxOneTimeProduct = if FFlagSduiBuyRobuxHydration then getDataHydrationField else nil,
	buyRobuxSubscriptionProduct = if FFlagSduiBuyRobuxHydration then getDataHydrationField else nil,
	buyRobuxPendingTransfer = if FFlagSduiBuyRobuxHydration then getDataHydrationField else nil,
	buyRobuxBonusItem = if FFlagSduiBuyRobuxHydration then getDataHydrationField else nil
}

return {
	updateDataStores = function(p7)
		-- upvalues: DataHydrationModule (copy), updateVoteCountsFromUniverses (copy), FFlagEnableGroupSidebarSdui (copy), FFlagSduiToggleGamePassVote (copy), updateGamePassVoteStore (copy), FFlagSduiMarketplaceCatalogCategorySupport (copy), FFlagSduiMarketplaceCatalogSortSupport (copy), FFlagSduiAddMarketplaceEntityDataHydration (copy), FFlagSduiAddMarketplaceItemFavoriteHydrationModule (copy), FFlagSduiAddCollectibleItemDataHydration (copy), FFlagSduiLeaderboardComponent (copy), FFlagSduiBuyRobuxHydration (copy), updateBuyRobuxStores (copy), updateBadgesInfoStore (copy), updateCollectibleItemInfoStore (copy), updateCreatorInfoStore (copy), updateGameInfos (copy), updateAgeRecommendations (copy), updateGameSubscriptionStore (copy), updateSocialLinkInfos (copy), updateMediaAssetStore (copy), updatePlayabilityStore (copy), updateFavoritesStore (copy), updateUserVoteStore (copy), updateGroupInfoStore (copy), updateGamePassStore (copy), updateExperienceEventInfoStore (copy), updateMarketplaceCatalogCategoryStore (copy), updateMarketplaceCatalogSortStore (copy), updateMarketplaceAssetInfoStore (copy), updateMarketplaceBundleInfoStore (copy), updateMarketplaceLookInfoStore (copy), updateMarketplaceAssetFavoriteStore (copy), updateMarketplaceBundleFavoriteStore (copy), updateLeaderboardStatsStore (copy), updateGameDeveloperProductStore (copy), updateNotificationBadgeStore (copy)
		if p7.badge then
			updateBadgesInfoStore(p7.badge)
		end
		if p7.creator then
			updateCreatorInfoStore(p7.creator)
		end
		if p7.universe then
			updateGameInfos(p7.universe)
			updateVoteCountsFromUniverses(p7.universe)
		end
		if p7.ageRecommendation then
			updateAgeRecommendations(p7.ageRecommendation)
		end
		if p7.socialLink then
			updateSocialLinkInfos(p7.socialLink)
		end
		if p7.mediaAsset then
			updateMediaAssetStore(p7.mediaAsset)
		end
		if p7.playability then
			updatePlayabilityStore(p7.playability)
		end
		if p7.universeUserFavorite then
			updateFavoritesStore(p7.universeUserFavorite)
		end
		if p7.universeUserVote then
			updateUserVoteStore(p7.universeUserVote)
		end
		if p7.userProfile then
			DataHydrationModule.UserProfile.updateFromHydration(p7.userProfile)
		end
		if FFlagEnableGroupSidebarSdui and p7.community then
			updateGroupInfoStore(p7.community)
		end
		if p7.gamePass then
			updateGamePassStore(p7.gamePass)
		end
		if FFlagSduiToggleGamePassVote and p7.gamePassVote then
			updateGamePassVoteStore(p7.gamePassVote)
		end
		if p7.event then
			updateExperienceEventInfoStore(p7.event)
		end
		if FFlagSduiMarketplaceCatalogCategorySupport and p7.marketplaceCatalogCategory then
			updateMarketplaceCatalogCategoryStore(p7.marketplaceCatalogCategory)
		end
		if FFlagSduiMarketplaceCatalogSortSupport and p7.catalogSort then
			updateMarketplaceCatalogSortStore(p7.catalogSort)
		end
		if p7.song then
			DataHydrationModule.Song.getSongInfoStore(false).updateSongs(p7.song)
		end
		if FFlagSduiAddMarketplaceEntityDataHydration then
			if p7.marketplaceAsset then
				updateMarketplaceAssetInfoStore(p7.marketplaceAsset)
			end
			if p7.marketplaceBundle then
				updateMarketplaceBundleInfoStore(p7.marketplaceBundle)
			end
			if p7.marketplaceLook then
				updateMarketplaceLookInfoStore(p7.marketplaceLook)
			end
		end
		if FFlagSduiAddMarketplaceItemFavoriteHydrationModule then
			if p7.marketplaceAssetUserFavorite then
				updateMarketplaceAssetFavoriteStore(p7.marketplaceAssetUserFavorite)
			end
			if p7.marketplaceBundleUserFavorite then
				updateMarketplaceBundleFavoriteStore(p7.marketplaceBundleUserFavorite)
			end
		end
		if FFlagSduiAddCollectibleItemDataHydration and p7.collectibleItem then
			updateCollectibleItemInfoStore(p7.collectibleItem)
		end
		if FFlagSduiLeaderboardComponent and p7.leaderboardStats then
			updateLeaderboardStatsStore(p7.leaderboardStats)
		end
		if p7.gameDeveloperProduct then
			updateGameDeveloperProductStore(p7.gameDeveloperProduct)
		end
		if p7.gameSubscription then
			updateGameSubscriptionStore(p7.gameSubscription)
		end
		if p7.notificationBadge then
			updateNotificationBadgeStore(p7.notificationBadge)
		end
		if FFlagSduiBuyRobuxHydration then
			updateBuyRobuxStores(p7)
		end
	end,
	getDataObjectSignal = getDataObjectSignal,
	getFieldValue = function(p7, p8, p9, p10, p11)
		-- upvalues: Data1 (copy)
		if #p8 < 2 then
			return nil, nil
		end
		local Entry = Data1[p7]
		
		if Entry == nil then
			return nil, nil
		else
			return Entry(p7, p8, p9, p10, p11)
		end
	end,
	calculateBadgeDerivedField = calculateBadgeDerivedField,
	calculateUniverseDerivedField = calculateUniverseDerivedField,
	isClientContentType = function(p7)
		-- upvalues: Data (copy)
		return Data[p7] or false
	end,
	getFieldValueForClientContentType = function(Capability, Entry, p7, p8)
		-- upvalues: SduiDataBindingContentTypeModule (copy), GetSduiClientPageScopeModule (copy), SduiDataBindingResponsiveFieldName (copy), DisplayModule (copy), ResponsiveModule (copy), FFlagLuaAppEdpKeepFullPageOnPortraitRotation (copy), FFlagLuaAppMediaGalleryGamepadSupport (copy), FFlagSduiCapabilityBindings (copy), SduiCapabilitiesModule (copy), GetSduiPolicyStoreModule (copy), ResolveSduiPolicyFieldModule (copy), TryGetPathFromDataModule (copy)
		if Capability == SduiDataBindingContentTypeModule.clientPageScope then
			local ConfigKey = if p8 then p8.configKey else nil
			
			if ConfigKey and #Entry >= 2 then
				return GetSduiClientPageScopeModule(ConfigKey).getSignal(Entry[2])(p7), nil
			else
				return nil
			end
		else
			if Capability == SduiDataBindingContentTypeModule.responsive then
				if #Entry ~= 2 then
					return nil
				end
				local Entry1 = Entry[2]
				
				if Entry1 == SduiDataBindingResponsiveFieldName.screenWidth then
					return DisplayModule.GetDisplayStore(p7).getViewportSize(p7).X
				end
				if Entry1 == SduiDataBindingResponsiveFieldName.screenHeight then
					return DisplayModule.GetDisplayStore(p7).getViewportSize(p7).Y
				end
				if Entry1 == SduiDataBindingResponsiveFieldName.isPortrait then
					local ViewportSize = DisplayModule.GetDisplayStore(p7).getViewportSize(p7)
					
					return ViewportSize.X < ViewportSize.Y
				end
				if Entry1 == SduiDataBindingResponsiveFieldName.isSpatial then
					return DisplayModule.GetDisplayStore(p7).getIsSpatial(p7)
				end
				if Entry1 == SduiDataBindingResponsiveFieldName.lastInput then
					return ResponsiveModule.GetInputModeStore(p7).getLastInputType(p7)
				end
				if Entry1 == SduiDataBindingResponsiveFieldName.preferredInput then
					return ResponsiveModule.GetInputModeStore(p7).getPreferredInputType(p7)
				end
				if Entry1 ~= SduiDataBindingResponsiveFieldName.isCompactTouch then
					if FFlagLuaAppMediaGalleryGamepadSupport and Entry1 == SduiDataBindingResponsiveFieldName.isDirectional then
						return ResponsiveModule.GetInputModeStore(p7).getLastInputType(p7) == ResponsiveModule.Input.Directional
					end
				elseif FFlagLuaAppEdpKeepFullPageOnPortraitRotation then
					local ViewportSize = DisplayModule.GetDisplayStore(p7).getViewportSize(p7)
					
					return ResponsiveModule.getIsCompactTouch(ViewportSize, (ResponsiveModule.GetInputModeStore(p7).getPreferredInputType(p7)))
				else
					local ViewportSize = DisplayModule.GetDisplayStore(p7).getViewportSize(p7)
					local PreferredInputType = ResponsiveModule.GetInputModeStore(p7).getPreferredInputType(p7)
					local IsXBelow = ViewportSize.X < ViewportSize.Y
					
					return ViewportSize.X <= ResponsiveModule.BreakpointConfig.sizes[ResponsiveModule.Keys.Small].maxWidth and (IsXBelow and PreferredInputType == ResponsiveModule.Input.Touch)
				end
			end
			if not FFlagSduiCapabilityBindings or Capability ~= SduiDataBindingContentTypeModule.capability then
				if Capability == SduiDataBindingContentTypeModule.policy then
					if #Entry < 2 then
						return nil
					end
					local AppPolicy = GetSduiPolicyStoreModule().getAppPolicy(p7)
					
					if AppPolicy == nil then
						error(`Failed to find policy table when binding value {table.concat(Entry, ".")}`)
					end
					local ResolveSduiPolicyFieldModuleResult, ResolveSduiPolicyFieldModuleResult2 = ResolveSduiPolicyFieldModule(AppPolicy, Entry[2])
					
					if ResolveSduiPolicyFieldModuleResult then
						return ResolveSduiPolicyFieldModuleResult2
					end
					local RawPolicy = AppPolicy.getRawPolicy()
					
					if RawPolicy then
						local TryGetPathFromDataModuleResult, TryGetPathFromDataModuleResult2 = TryGetPathFromDataModule(RawPolicy, Entry, 2)
						
						if TryGetPathFromDataModuleResult then
							return TryGetPathFromDataModuleResult2
						end
						error(`Failed to find policy value for '{table.concat(Entry, ".")}'`)
					else
						error(`Failed to find rawPolicy table when binding value {table.concat(Entry, ".")}`)
					end
				end
				return nil
			elseif #Entry < 2 then
				return nil
			else
				return SduiCapabilitiesModule.isEnabled(Entry[2])
			end
		end
	end,
	calculateAgeRecommendationDerivedField = calculateAgeRecommendationDerivedField
}