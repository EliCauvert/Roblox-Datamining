local _ = script:FindFirstAncestor("AppSdui").Parent

local function _(p1, p2)
	return function(p3, p4)
		-- upvalues: p1 (copy), p2 (copy)
		local PolicyResult = p3.experiments.policy(p1, p4)
		
		return if PolicyResult == nil then p2 else PolicyResult
	end
end

local FreezeFunction = table.freeze
local v1 = "CatalogPremiumCategory"
local v2 = false

local function CatalogPremiumCategory(p1, p2)
	-- upvalues: v1 (copy), v2 (copy)
	local PolicyResult = p1.experiments.policy(v1, p2)
	
	return if PolicyResult == nil then v2 else PolicyResult
end

local v3 = "CatalogPremiumContent"
local v4 = false

local function CatalogPremiumContent(p1, p2)
	-- upvalues: v3 (copy), v4 (copy)
	local PolicyResult = p1.experiments.policy(v3, p2)
	
	return if PolicyResult == nil then v4 else PolicyResult
end

local v5 = "CommunityLinksEnabled"
local v6 = false

local function CommunityLinksEnabled(p1, p2)
	-- upvalues: v5 (copy), v6 (copy)
	local PolicyResult = p1.experiments.policy(v5, p2)
	
	return if PolicyResult == nil then v6 else PolicyResult
end

local v7 = "DisableIAPEntryPoint"
local v8 = false

local function DisableIAPEntryPoint(p1, p2)
	-- upvalues: v7 (copy), v8 (copy)
	local PolicyResult = p1.experiments.policy(v7, p2)
	
	return if PolicyResult == nil then v8 else PolicyResult
end

local DisablePremiumEntrypointModule = require(script.Parent.Parent.PolicyGetters.DisablePremiumEntrypoint)
local v9 = "DisableResellingCollectiblesForCompliance"
local v10 = false

local function DisableResellingCollectiblesForCompliance(p1, p2)
	-- upvalues: v9 (copy), v10 (copy)
	local PolicyResult = p1.experiments.policy(v9, p2)
	
	return if PolicyResult == nil then v10 else PolicyResult
end

local v11 = "EnableAggregateLikesFavoritesCount"
local v12 = false

local function EnableAggregateLikesFavoritesCount(p1, p2)
	-- upvalues: v11 (copy), v12 (copy)
	local PolicyResult = p1.experiments.policy(v11, p2)
	
	return if PolicyResult == nil then v12 else PolicyResult
end

local v13 = "EnablePremiumUserFeatures"
local v14 = false

local function EnablePremiumUserFeatures(p1, p2)
	-- upvalues: v13 (copy), v14 (copy)
	local PolicyResult = p1.experiments.policy(v13, p2)
	
	return if PolicyResult == nil then v14 else PolicyResult
end

local v15 = "ExperienceChatAvailability"
local v16 = "unknown"

local function ExperienceChatAvailability(p1, p2)
	-- upvalues: v15 (copy), v16 (copy)
	local PolicyResult = p1.experiments.policy(v15, p2)
	
	return if PolicyResult == nil then v16 else PolicyResult
end

local v17 = "experienceDetailsNoticeType"
local v18 = nil

local function ExperienceDetailsNoticeType(p1, p2)
	-- upvalues: v17 (copy), v18 (copy)
	local PolicyResult = p1.experiments.policy(v17, p2)
	
	return if PolicyResult == nil then v18 else PolicyResult
end

local v19 = "ExperienceInviteShareLinkEnabled"
local v20 = false

local function ExperienceInviteShareLinkEnabled(p1, p2)
	-- upvalues: v19 (copy), v20 (copy)
	local PolicyResult = p1.experiments.policy(v19, p2)
	
	return if PolicyResult == nil then v20 else PolicyResult
end

local v21 = "GameDetailsMorePage"
local v22 = false

local function GameDetailsMorePage(p1, p2)
	-- upvalues: v21 (copy), v22 (copy)
	local PolicyResult = p1.experiments.policy(v21, p2)
	
	return if PolicyResult == nil then v22 else PolicyResult
end

local v23 = "GameDetailsPlayWithFriends"
local v24 = false

local function GameDetailsPlayWithFriends(p1, p2)
	-- upvalues: v23 (copy), v24 (copy)
	local PolicyResult = p1.experiments.policy(v23, p2)
	
	return if PolicyResult == nil then v24 else PolicyResult
end

local v25 = "GameDetailsSubtitle"
local v26 = false

local function GameDetailsSubtitle(p1, p2)
	-- upvalues: v25 (copy), v26 (copy)
	local PolicyResult = p1.experiments.policy(v25, p2)
	
	return if PolicyResult == nil then v26 else PolicyResult
end

local v27 = "GameInfoList"
local v28 = false

local function GameInfoList(p1, p2)
	-- upvalues: v27 (copy), v28 (copy)
	local PolicyResult = p1.experiments.policy(v27, p2)
	
	return if PolicyResult == nil then v28 else PolicyResult
end

local v29 = "GameInfoListDeveloper"
local v30 = false

local function GameInfoListDeveloper(p1, p2)
	-- upvalues: v29 (copy), v30 (copy)
	local PolicyResult = p1.experiments.policy(v29, p2)
	
	return if PolicyResult == nil then v30 else PolicyResult
end

local v31 = "GameInfoListShowRNVDeveloper"
local v32 = false

local function GameInfoListShowRNVDeveloper(p1, p2)
	-- upvalues: v31 (copy), v32 (copy)
	local PolicyResult = p1.experiments.policy(v31, p2)
	
	return if PolicyResult == nil then v32 else PolicyResult
end

local v33 = "GameInfoShowAgeRecommendation"
local v34 = true

local function GameInfoShowAgeRecommendation(p1, p2)
	-- upvalues: v33 (copy), v34 (copy)
	local PolicyResult = p1.experiments.policy(v33, p2)
	
	return if PolicyResult == nil then v34 else PolicyResult
end

local v35 = "GameInfoShowBadges"
local v36 = false

local function GameInfoShowBadges(p1, p2)
	-- upvalues: v35 (copy), v36 (copy)
	local PolicyResult = p1.experiments.policy(v35, p2)
	
	return if PolicyResult == nil then v36 else PolicyResult
end

local GameInfoShowChatFeaturesModule = require(script.Parent.Parent.PolicyGetters.GameInfoShowChatFeatures)
local v37 = "GameInfoShowCreated"
local v38 = false

local function GameInfoShowCreated(p1, p2)
	-- upvalues: v37 (copy), v38 (copy)
	local PolicyResult = p1.experiments.policy(v37, p2)
	
	return if PolicyResult == nil then v38 else PolicyResult
end

local v39 = "GameInfoShowGamepasses"
local v40 = false

local function GameInfoShowGamepasses(p1, p2)
	-- upvalues: v39 (copy), v40 (copy)
	local PolicyResult = p1.experiments.policy(v39, p2)
	
	return if PolicyResult == nil then v40 else PolicyResult
end

local v41 = "GameInfoShowGenre"
local v42 = false

local function GameInfoShowGenre(p1, p2)
	-- upvalues: v41 (copy), v42 (copy)
	local PolicyResult = p1.experiments.policy(v41, p2)
	
	return if PolicyResult == nil then v42 else PolicyResult
end

local v43 = "GameInfoShowMaxPlayers"
local v44 = false

local function GameInfoShowMaxPlayers(p1, p2)
	-- upvalues: v43 (copy), v44 (copy)
	local PolicyResult = p1.experiments.policy(v43, p2)
	
	return if PolicyResult == nil then v44 else PolicyResult
end

local v45 = "GameInfoShowServers"
local v46 = false

local function GameInfoShowServers(p1, p2)
	-- upvalues: v45 (copy), v46 (copy)
	local PolicyResult = p1.experiments.policy(v45, p2)
	
	return if PolicyResult == nil then v46 else PolicyResult
end

local v47 = "GameInfoShowSubgenre"
local v48 = false

local function GameInfoShowSubgenre(p1, p2)
	-- upvalues: v47 (copy), v48 (copy)
	local PolicyResult = p1.experiments.policy(v47, p2)
	
	return if PolicyResult == nil then v48 else PolicyResult
end

local v49 = "GameInfoShowUpdated"
local v50 = false

local function GameInfoShowUpdated(p1, p2)
	-- upvalues: v49 (copy), v50 (copy)
	local PolicyResult = p1.experiments.policy(v49, p2)
	
	return if PolicyResult == nil then v50 else PolicyResult
end

local v51 = "GameInfoShowVoiceAndChatFeatures"
local v52 = true

local function GameInfoShowVoiceAndChatFeatures(p1, p2)
	-- upvalues: v51 (copy), v52 (copy)
	local PolicyResult = p1.experiments.policy(v51, p2)
	
	return if PolicyResult == nil then v52 else PolicyResult
end

local v53 = "GamePlaysAndRatings"
local v54 = false

local function GamePlaysAndRatings(p1, p2)
	-- upvalues: v53 (copy), v54 (copy)
	local PolicyResult = p1.experiments.policy(v53, p2)
	
	return if PolicyResult == nil then v54 else PolicyResult
end

local v55 = "GameReportingDisabled"
local v56 = false

local function GameReportingDisabled(p1, p2)
	-- upvalues: v55 (copy), v56 (copy)
	local PolicyResult = p1.experiments.policy(v55, p2)
	
	return if PolicyResult == nil then v56 else PolicyResult
end

local v57 = "InviteFriendsDisabled"
local v58 = false

local function InviteFriendsDisabled(p1, p2)
	-- upvalues: v57 (copy), v58 (copy)
	local PolicyResult = p1.experiments.policy(v57, p2)
	
	return if PolicyResult == nil then v58 else PolicyResult
end

local v59 = "notificationsCanAccessExperience"
local v60 = true

local function NotificationsCanReceiveExperience(p1, p2)
	-- upvalues: v59 (copy), v60 (copy)
	local PolicyResult = p1.experiments.policy(v59, p2)
	
	return if PolicyResult == nil then v60 else PolicyResult
end

local v61 = "PurchasePromptIncludingWarning"
local v62 = true

local function PurchasePromptIncludingWarning(p1, p2)
	-- upvalues: v61 (copy), v62 (copy)
	local PolicyResult = p1.experiments.policy(v61, p2)
	
	return if PolicyResult == nil then v62 else PolicyResult
end

local v63 = "RedirectBuyRobuxToVNG"
local v64 = false

local function RedirectBuyRobuxToVNG(p1, p2)
	-- upvalues: v63 (copy), v64 (copy)
	local PolicyResult = p1.experiments.policy(v63, p2)
	
	return if PolicyResult == nil then v64 else PolicyResult
end

local v65 = "useMobileRobuxUpsellFlow"
local v66 = false

local function RobuxUpsellFlowMobile(p1, p2)
	-- upvalues: v65 (copy), v66 (copy)
	local PolicyResult = p1.experiments.policy(v65, p2)
	
	return if PolicyResult == nil then v66 else PolicyResult
end

local v67 = "SearchBar"
local v68 = false

local function SearchBar(p1, p2)
	-- upvalues: v67 (copy), v68 (copy)
	local PolicyResult = p1.experiments.policy(v67, p2)
	
	return if PolicyResult == nil then v68 else PolicyResult
end

local v69 = "ShouldUseDMCCALegalDisclosureInApp"
local v70 = false

local function ShouldUseDMCCALegalDisclosureInApp(p1, p2)
	-- upvalues: v69 (copy), v70 (copy)
	local PolicyResult = p1.experiments.policy(v69, p2)
	
	return if PolicyResult == nil then v70 else PolicyResult
end

local v71 = "GameDetailsShowGlobalCounters"
local v72 = false

local function ShowGlobalCounters(p1, p2)
	-- upvalues: v71 (copy), v72 (copy)
	local PolicyResult = p1.experiments.policy(v71, p2)
	
	return if PolicyResult == nil then v72 else PolicyResult
end

local v73 = "ShowPassesOnExperienceDetails"
local v74 = false

local function ShowPassesOnExperienceDetails(p1, p2)
	-- upvalues: v73 (copy), v74 (copy)
	local PolicyResult = p1.experiments.policy(v73, p2)
	
	return if PolicyResult == nil then v74 else PolicyResult
end

local v75 = "ShowVNGTosForRobuxUpsell"
local v76 = false

local function ShowVNGTosForRobuxUpsell(p1, p2)
	-- upvalues: v75 (copy), v76 (copy)
	local PolicyResult = p1.experiments.policy(v75, p2)
	
	return if PolicyResult == nil then v76 else PolicyResult
end

local v77 = "SocialGroupLinks"
local v78 = false

local function SocialGroupLinks(p1, p2)
	-- upvalues: v77 (copy), v78 (copy)
	local PolicyResult = p1.experiments.policy(v77, p2)
	
	return if PolicyResult == nil then v78 else PolicyResult
end

local v79 = "SocialLinks"
local v80 = false

local function SocialLinks(p1, p2)
	-- upvalues: v79 (copy), v80 (copy)
	local PolicyResult = p1.experiments.policy(v79, p2)
	
	return if PolicyResult == nil then v80 else PolicyResult
end

local v81 = "showInContextPersonalizedRecommendationsSearchMarketplace"
local v82 = false

local function ShowInContextPersonalizedRecommendationsSearchMarketplace(p1, p2)
	-- upvalues: v81 (copy), v82 (copy)
	local PolicyResult = p1.experiments.policy(v81, p2)
	
	return if PolicyResult == nil then v82 else PolicyResult
end

local v83 = "showInContextPersonalizedRecommendationsSearchOmnisearchExperiences"
local v84 = false

local function ShowInContextPersonalizedRecommendationsSearchOmnisearchExperiences(p1, p2)
	-- upvalues: v83 (copy), v84 (copy)
	local PolicyResult = p1.experiments.policy(v83, p2)
	
	return if PolicyResult == nil then v84 else PolicyResult
end

local v85 = "showInContextPersonalizedRecommendationsSearchOmnisearchGameItems"
local v86 = false

local function ShowInContextPersonalizedRecommendationsSearchOmnisearchGameItems(p1, p2)
	-- upvalues: v85 (copy), v86 (copy)
	local PolicyResult = p1.experiments.policy(v85, p2)
	
	return if PolicyResult == nil then v86 else PolicyResult
end

local v87 = "showInContextPersonalizedRecommendationsSearchPowerSearch"
local v88 = false

local function ShowInContextPersonalizedRecommendationsSearchPowerSearch(p1, p2)
	-- upvalues: v87 (copy), v88 (copy)
	local PolicyResult = p1.experiments.policy(v87, p2)
	
	return if PolicyResult == nil then v88 else PolicyResult
end

local v89 = "showInContextPersonalizedRecommendationsSettings"
local v90 = false

return (FreezeFunction({
	CatalogPremiumCategory = CatalogPremiumCategory,
	CatalogPremiumContent = CatalogPremiumContent,
	CommunityLinksEnabled = CommunityLinksEnabled,
	DisableIAPEntryPoint = DisableIAPEntryPoint,
	DisablePremiumEntrypoint = DisablePremiumEntrypointModule,
	DisableResellingCollectiblesForCompliance = DisableResellingCollectiblesForCompliance,
	EnableAggregateLikesFavoritesCount = EnableAggregateLikesFavoritesCount,
	EnablePremiumUserFeatures = EnablePremiumUserFeatures,
	ExperienceChatAvailability = ExperienceChatAvailability,
	ExperienceDetailsNoticeType = ExperienceDetailsNoticeType,
	ExperienceInviteShareLinkEnabled = ExperienceInviteShareLinkEnabled,
	GameDetailsMorePage = GameDetailsMorePage,
	GameDetailsPlayWithFriends = GameDetailsPlayWithFriends,
	GameDetailsSubtitle = GameDetailsSubtitle,
	GameInfoList = GameInfoList,
	GameInfoListDeveloper = GameInfoListDeveloper,
	GameInfoListShowRNVDeveloper = GameInfoListShowRNVDeveloper,
	GameInfoShowAgeRecommendation = GameInfoShowAgeRecommendation,
	GameInfoShowBadges = GameInfoShowBadges,
	GameInfoShowChatFeatures = GameInfoShowChatFeaturesModule,
	GameInfoShowCreated = GameInfoShowCreated,
	GameInfoShowGamepasses = GameInfoShowGamepasses,
	GameInfoShowGenre = GameInfoShowGenre,
	GameInfoShowMaxPlayers = GameInfoShowMaxPlayers,
	GameInfoShowServers = GameInfoShowServers,
	GameInfoShowSubgenre = GameInfoShowSubgenre,
	GameInfoShowUpdated = GameInfoShowUpdated,
	GameInfoShowVoiceAndChatFeatures = GameInfoShowVoiceAndChatFeatures,
	GamePlaysAndRatings = GamePlaysAndRatings,
	GameReportingDisabled = GameReportingDisabled,
	InviteFriendsDisabled = InviteFriendsDisabled,
	NotificationsCanReceiveExperience = NotificationsCanReceiveExperience,
	PurchasePromptIncludingWarning = PurchasePromptIncludingWarning,
	RecommendedGames = require(script.Parent.Parent.PolicyGetters.RecommendedGames),
	RedirectBuyRobuxToVNG = RedirectBuyRobuxToVNG,
	RenameFriendsToConnections = require(script.Parent.Parent.PolicyGetters.RenameFriendsToConnections),
	RobuxUpsellFlowMobile = RobuxUpsellFlowMobile,
	SearchBar = SearchBar,
	ShouldUseDMCCALegalDisclosureInApp = ShouldUseDMCCALegalDisclosureInApp,
	ShowGlobalCounters = ShowGlobalCounters,
	ShowPassesOnExperienceDetails = ShowPassesOnExperienceDetails,
	ShowVNGTosForRobuxUpsell = ShowVNGTosForRobuxUpsell,
	SocialGroupLinks = SocialGroupLinks,
	SocialLinks = SocialLinks,
	UseLuafiedReportFlow = require(script.Parent.Parent.PolicyGetters.UseLuafiedReportFlow),
	UseRoundedCorners = require(script.Parent.Parent.PolicyGetters.UseRoundedCorners),
	WebViewSupport = require(script.Parent.Parent.PolicyGetters.WebViewSupport),
	showInContextPersonalizedRecommendationsSearchMarketplace = ShowInContextPersonalizedRecommendationsSearchMarketplace,
	showInContextPersonalizedRecommendationsSearchOmnisearchExperiences = ShowInContextPersonalizedRecommendationsSearchOmnisearchExperiences,
	showInContextPersonalizedRecommendationsSearchOmnisearchGameItems = ShowInContextPersonalizedRecommendationsSearchOmnisearchGameItems,
	showInContextPersonalizedRecommendationsSearchPowerSearch = ShowInContextPersonalizedRecommendationsSearchPowerSearch,
	showInContextPersonalizedRecommendationsSettings = function(p1, p2)
		-- upvalues: v89 (copy), v90 (copy)
		local PolicyResult = p1.experiments.policy(v89, p2)
		
		return if PolicyResult == nil then v90 else PolicyResult
	end
}))