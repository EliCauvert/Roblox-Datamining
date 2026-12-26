-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Moments = script:FindFirstAncestor("Moments")
local MomentsTypesModule = require(Moments.Parent.MomentsTypes)
local RecommendationConfigTypeModule = require(Moments.Enums.RecommendationConfigType)

return {
	PointerPanVerticalDominatesRatio = 1.25,
	TrackpadHorizontalTabNavigationAccumThreshold = 0.38,
	ShareLinkExpirationTime = 2419200,
	MOMENTS_UNIVERSE_ID = "8357232245",
	MOMENTS_PLACE_ID = "119524072047648",
	SOURCE_SURFACE = "moments_tab",
	NonRootPlaceErrorMessages = "The Source Place and the Destination Place are not in the same Universe.",
	UserCannotJoin = "A specified Member cannot join the Destination Place",
	PostStatusToastNotificationType = "MomentPostStatus",
	PostOutcomeToastNotificationType = "MomentPostOutcome",
	DisplayOrder = { Feed = 100, FeedTopBar = 101, Modals = 400 },
	ZIndex = { PostStatusCard = 9, Toasts = 10, Dialog = 20 },
	MaxSize = { BottomUI = Vector2.new(600, math.huge) },
	RecommendationConfig = {
		[RecommendationConfigTypeModule.Default] = { ConfigName = "RecentlyAdded", LocationId = "Trending" },
		[RecommendationConfigTypeModule.Trending] = { ConfigName = "MaximizeJoins", LocationId = "Trending" },
		[RecommendationConfigTypeModule.PlayerOwnedItems] = {
			ConfigName = "PlayerOwnedItems",
			LocationId = "My Moments"
		},
		[RecommendationConfigTypeModule.PlayerSpecific] = {
			ConfigName = "PlayerSpecific",
			LocationId = "User Profile"
		}
	},
	ImmersiveFeedKind = { Trending = "trending", User = "user" },
	DefaultReaction = MomentsTypesModule.Enums.ReactionType.ThumbsUp,
	PlaceholderTracingId = {
		DeepLinked = "deep-linked-placeholder",
		RecentlyUploaded = "recently-uploaded-placeholder"
	},
	ToastVariant = { PostSuccessShare = "postSuccessShare" },
	LaunchToastPriority = { PostSuccessShare = 1, Engagement = 2 },
	ConfigKeys = {
		PostSuccessShareToastEnabled = "post_success_share_toast_enabled",
		PostSuccessShareToastImpressionEnabled = "post_success_share_toast_impression_enabled"
	},
	EaseInOut = { 0.19, 1, 0.22, 1 },
	EaseInCubic = { 0.3, 0, 0.7, 0 },
	RecommendationActionType = {
		AddReaction = 1,
		RemoveReaction = 2,
		Share = 3,
		Report = 4,
		Comment = 5,
		Play = 6,
		Purchase = 7,
		CommentDelete = 8,
		CommentSectionOpen = 9,
		AvatarOutfitTryOn = 10,
		AvatarOutfitBuyScreenOpen = 11,
		NotInterested = 12
	},
	RecommendationPreferenceTargetType = { User = 1, Universe = 2, CustomTag = 3 },
	RecommendationPreferenceType = {
		AddFollow = 1,
		RemoveFollow = 2,
		AddMute = 3,
		RemoveMute = 4
	},
	HowToCaptureModalSteps = {
		image1 = "rbxassetid://91055014485206",
		image2 = "rbxassetid://107813398556114",
		image3 = "rbxassetid://75489087089000"
	}
}