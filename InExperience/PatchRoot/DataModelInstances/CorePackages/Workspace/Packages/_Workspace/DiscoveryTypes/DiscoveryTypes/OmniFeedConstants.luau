-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script:FindFirstAncestor("DiscoveryTypes").Parent
local FFlagLuaAppHeaderButtonText = require(Parent.SharedFlags).FFlagLuaAppHeaderButtonText
local FFlagLuaAppRfySignalApportioningIxp = require(Parent.SharedFlags).FFlagLuaAppRfySignalApportioningIxp
local FFlagLuaAppEnableReportExperience = require(Parent.SharedFlags).FFlagLuaAppEnableReportExperience
local FFlagLuaAppUsePrevalidatedVideoGamePlayability = require(Parent.SharedFlags).FFlagLuaAppUsePrevalidatedVideoGamePlayability
local FFlagLuaAppRfyRevealRows = require(Parent.SharedFlags).FFlagLuaAppRfyRevealRows
local FFlagLuaAppSortHeaderAnchorTag = require(Parent.SharedFlags).FFlagLuaAppSortHeaderAnchorTag
local FFlagLuaAppContinueSortInstantPlay = require(Parent.SharedFlags).FFlagLuaAppContinueSortInstantPlay
local FFlagLuaAppSupportHomeBackToTop = require(Parent.SharedFlags).FFlagLuaAppSupportHomeBackToTop
local FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint = require(Parent.SharedFlags).FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint
local _ = require(script.Parent.RoduxTypes)

return {
	EventContext = "HomeOmniFeed",
	OmniSortRetrievalStatus = { Exception = "Exception", Success = "Success" },
	GlobalLayoutDataKeys = {
		JYFRefresh = "JYFRefresh",
		ShowBackToTop = if FFlagLuaAppSupportHomeBackToTop then "showBackToTop" else nil
	},
	TopicLayoutDataKeys = {
		PersonalizedRecommendationsSurfaceKey = if FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint then "personalizedRecommendationsSurfaceKey" else nil,
		PYMKFindFriendsEnabled = "PYMKFindFriendsEnabled",
		PYMKSeeAllEnabled = "PYMKSeeAllEnabled",
		JYFFindFriendsEnabled = "JYFFindFriendsEnabled",
		ComponentType = "componentType",
		PlayerCountStyle = "playerCountStyle",
		IsSponsoredFooterAllowed = "isSponsoredFooterAllowed",
		LinkPath = "linkPath",
		SubtitleLinkPath = "subtitleLinkPath",
		HideSeeAll = "hideSeeAll",
		InfoText = "infoText",
		EndTimestamp = "endTimestamp",
		CountdownString = "countdownString",
		PlayButtonStyle = "playButtonStyle",
		BackgroundImageAssetId = "backgroundImageAssetId",
		HeaderButtonText = if FFlagLuaAppHeaderButtonText then "headerButtonText" else nil,
		HideTileMetadata = "hideTileMetadata",
		HideTileTitle = "hideTileTitle",
		ContainedTile = "containedTile",
		HasPrevalidatedVideoGamePlayability = if FFlagLuaAppUsePrevalidatedVideoGamePlayability then "hasPrevalidatedVideoGamePlayability" else nil,
		EnableExplicitFeedback = "enableExplicitFeedback",
		EnableSignalApportioning = if FFlagLuaAppRfySignalApportioningIxp then "enableSignalApportioning" else nil,
		SponsoredUserCohort = "sponsoredUserCohort",
		EnableSponsoredFeedback = "enableSponsoredFeedback",
		EnableCollectionGrid = "enableCollectionGrid",
		SortHeaderAnchorTag = if FFlagLuaAppSortHeaderAnchorTag then "sortHeaderAnchorTag" else nil,
		InitialFeedVisibleRows = if FFlagLuaAppRfyRevealRows then "initialFeedVisibleRows" else nil,
		VisibleRowsPerReveal = if FFlagLuaAppRfyRevealRows then "visibleRowsPerReveal" else nil,
		EnableReportAd = "enableReportAd",
		EnableReportExperience = if FFlagLuaAppEnableReportExperience then "enableReportExperience" else nil,
		IsSponsoredRatingFooterAllowed = "isSponsoredRatingFooterAllowed",
		AmpUpsellFeatureName = "ampUpsellFeatureName",
		AmpUpsellNamespace = "ampUpsellNamespace",
		EnableInstantPlay = if FFlagLuaAppContinueSortInstantPlay then "enableInstantPlay" else nil,
		InstantPlayTreatment = if FFlagLuaAppContinueSortInstantPlay then "instantPlayTreatment" else nil
	},
	ComponentTypeDataKeys = {
		EventTile = "EventTile",
		GridTile = "GridTile",
		AppGameTileNoMetadata = "AppGameTileNoMetadata"
	},
	ItemLayoutDataKeys = { Footer = "Footer" },
	OmniRecommendationsRequestIntent = {
		ManualRefresh = "manualRefresh",
		AutoRefresh = "autoRefresh",
		FriendPresenceChange = "friendPresenceChange",
		LogIn = "logIn",
		LoadMore = "loadMore",
		GameExit = "gameExit",
		AmpUpsellFeatureGranted = "ampUpsellFeatureGranted",
		OptionSelector = "optionSelector"
	},
	ContentGroupType = { Game = "Game", Text = "Text", User = "User" },
	OmniFeedPageSection = { Header = "Header" }
}