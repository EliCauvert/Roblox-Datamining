local Parent = script:FindFirstAncestor("AppSdui").Parent
local SplitStoreFunction = require(Parent.SduiBuilder.splitHydrationRecords).splitStore
local Tbl = {
	SplitStoreFunction(function()
		-- upvalues: Parent (copy)
		return require(Parent.Games.Generated.DataStores.AgeRecommendationDataStore).get()
	end, true),
	SplitStoreFunction(function()
		-- upvalues: Parent (copy)
		return require(Parent.Games.Generated.DataStores.GameInfoDataStore).get()
	end, true),
	SplitStoreFunction(function()
		-- upvalues: Parent (copy)
		return require(Parent.Games.Generated.DataStores.VotesDataStore).get()
	end, true, { "upVotes", "downVotes" })
}
local Frozen = table.freeze({})
local RootPlaceId = {
	store = 2,
	field = "rootPlaceId",
	needs = table.freeze({ "rootPlaceId" })
}
local CreatorType = {
	store = 2,
	field = "creatorType",
	needs = table.freeze({ "creatorType" })
}
local CreatorId = {
	store = 2,
	field = "creatorId",
	needs = table.freeze({ "creatorId" })
}
local PlayerCount = {
	store = 2,
	field = "playerCount",
	needs = table.freeze({ "playerCount" })
}
local TotalUpVotes = {
	store = 3,
	field = "upVotes",
	isNumber = true,
	needs = table.freeze({ "upVotes" })
}
local TotalDownVotes = {
	store = 3,
	field = "downVotes",
	isNumber = true,
	needs = table.freeze({ "downVotes" })
}
local IsVoiceSupported = { store = 2, field = "isVoiceSupported", needs = Frozen }
local IsCameraSupported = { store = 2, field = "isCameraSupported", needs = Frozen }
local LocalizedFiatPrice = { store = 2, field = "localizedFiatPrice", needs = Frozen }
local GenreL1 = {
	store = 2,
	field = "genreL1",
	needs = table.freeze({ "genreL1" })
}
local GenreL2 = {
	store = 2,
	field = "genreL2",
	needs = table.freeze({ "genreL2" })
}
local MaximumServerSize = { store = 2, field = "maximumServerSize", needs = Frozen }
local CreatedDate = {
	store = 2,
	field = "createdDate",
	needs = table.freeze({ "createdDate" })
}
local UpdatedDate = {
	store = 2,
	field = "updatedDate",
	needs = table.freeze({ "updatedDate" })
}
local FavoriteCount = {
	store = 2,
	field = "favoriteCount",
	needs = table.freeze({ "favoriteCount" })
}
local TotalVisits = {
	store = 2,
	field = "totalVisits",
	needs = table.freeze({ "totalVisits" })
}
local CanonicalUrlPath = {
	store = 2,
	field = "canonicalUrlPath",
	needs = table.freeze({ "canonicalUrlPath" })
}
local GameMinimumAge = {
	store = 1,
	field = "minimumAge",
	isNumber = true,
	needs = table.freeze({ "minimumAge" })
}
local GameAgeDisplayName = {
	store = 1,
	field = "displayName",
	needs = table.freeze({ "displayName" })
}
local ContentMaturity = {
	store = 1,
	field = "contentMaturity",
	needs = table.freeze({ "contentMaturity" })
}
local IsOfficiallyLicensed = {
	store = 2,
	field = "isOfficiallyLicensed",
	needs = table.freeze({ "isOfficiallyLicensed" })
}
local RefundPolicyText = { store = 2, field = "refundPolicyText", needs = Frozen }
local RefundArticleId = { store = 2, field = "refundArticleId", needs = Frozen }
local PreviewVideoId = { store = 2, field = "previewVideoId", needs = Frozen }
local CreationSource = { store = 2, field = "creationSource", needs = Frozen }
local PromotionalText = { store = 2, field = "promotionalText", needs = Frozen }
local MomentVideoAssetId = { store = 2, field = "momentVideoAssetId", needs = Frozen }
local IsCommunityLicensed = {
	store = 2,
	field = "isCommunityLicensed",
	needs = table.freeze({ "isCommunityLicensed" })
}
local RatingAuthority = { store = 2, field = "ratingAuthority", needs = Frozen }
local AgeRatingDisplayText = {
	store = 2,
	field = "ageRatingDisplayText",
	needs = Frozen
}
local RatingMinimizedIconContentId = {
	store = 2,
	field = "ratingMinimizedIconContentId",
	needs = Frozen
}
local RatingDescriptors = { store = 2, field = "ratingDescriptors", needs = Frozen }
local InteractiveElements = { store = 2, field = "interactiveElements", needs = Frozen }
local RatingFullIconContentId = {
	store = 2,
	field = "ratingFullIconContentId",
	needs = Frozen
}
local RatingMinimizedIconAspectRatio = {
	store = 2,
	field = "ratingMinimizedIconAspectRatio",
	needs = Frozen
}
local RatingFullIconAspectRatio = {
	store = 2,
	field = "ratingFullIconAspectRatio",
	needs = Frozen
}

return {
	homes = table.freeze({
		unassigned = 2,
		stores = table.freeze(Tbl),
		byField = table.freeze({
			id = { store = 2, field = "id", needs = table.freeze({ "id" }) },
			name = {
				store = 2,
				field = "name",
				needs = table.freeze({ "name" })
			},
			description = {
				store = 2,
				field = "description",
				needs = table.freeze({ "description" })
			},
			rootPlaceId = RootPlaceId,
			root_place_id = RootPlaceId,
			creatorType = CreatorType,
			creator_type = CreatorType,
			creatorId = CreatorId,
			creator_id = CreatorId,
			playerCount = PlayerCount,
			player_count = PlayerCount,
			totalUpVotes = TotalUpVotes,
			total_up_votes = TotalUpVotes,
			totalDownVotes = TotalDownVotes,
			total_down_votes = TotalDownVotes,
			isVoiceSupported = IsVoiceSupported,
			is_voice_supported = IsVoiceSupported,
			isCameraSupported = IsCameraSupported,
			is_camera_supported = IsCameraSupported,
			localizedFiatPrice = LocalizedFiatPrice,
			localized_fiat_price = LocalizedFiatPrice,
			genreL1 = GenreL1,
			genre_l1 = GenreL1,
			genreL2 = GenreL2,
			genre_l2 = GenreL2,
			maximumServerSize = MaximumServerSize,
			maximum_server_size = MaximumServerSize,
			createdDate = CreatedDate,
			created_date = CreatedDate,
			updatedDate = UpdatedDate,
			updated_date = UpdatedDate,
			favoriteCount = FavoriteCount,
			favorite_count = FavoriteCount,
			totalVisits = TotalVisits,
			total_visits = TotalVisits,
			canonicalUrlPath = CanonicalUrlPath,
			canonical_url_path = CanonicalUrlPath,
			gameMinimumAge = GameMinimumAge,
			game_minimum_age = GameMinimumAge,
			gameAgeDisplayName = GameAgeDisplayName,
			game_age_display_name = GameAgeDisplayName,
			contentMaturity = ContentMaturity,
			content_maturity = ContentMaturity,
			isOfficiallyLicensed = IsOfficiallyLicensed,
			is_officially_licensed = IsOfficiallyLicensed,
			refundPolicyText = RefundPolicyText,
			refund_policy_text = RefundPolicyText,
			refundArticleId = RefundArticleId,
			refund_article_id = RefundArticleId,
			previewVideoId = PreviewVideoId,
			preview_video_id = PreviewVideoId,
			creationSource = CreationSource,
			creation_source = CreationSource,
			promotionalText = PromotionalText,
			promotional_text = PromotionalText,
			momentVideoAssetId = MomentVideoAssetId,
			moment_video_asset_id = MomentVideoAssetId,
			isCommunityLicensed = IsCommunityLicensed,
			is_community_licensed = IsCommunityLicensed,
			summary = { store = 2, field = "summary", needs = Frozen },
			tags = { store = 2, field = "tags", needs = Frozen },
			ratingAuthority = RatingAuthority,
			rating_authority = RatingAuthority,
			ageRatingDisplayText = AgeRatingDisplayText,
			age_rating_display_text = AgeRatingDisplayText,
			ratingMinimizedIconContentId = RatingMinimizedIconContentId,
			rating_minimized_icon_content_id = RatingMinimizedIconContentId,
			ratingDescriptors = RatingDescriptors,
			rating_descriptors = RatingDescriptors,
			interactiveElements = InteractiveElements,
			interactive_elements = InteractiveElements,
			ratingFullIconContentId = RatingFullIconContentId,
			rating_full_icon_content_id = RatingFullIconContentId,
			ratingMinimizedIconAspectRatio = RatingMinimizedIconAspectRatio,
			rating_minimized_icon_aspect_ratio = RatingMinimizedIconAspectRatio,
			ratingFullIconAspectRatio = RatingFullIconAspectRatio,
			rating_full_icon_aspect_ratio = RatingFullIconAspectRatio
		})
	})
}