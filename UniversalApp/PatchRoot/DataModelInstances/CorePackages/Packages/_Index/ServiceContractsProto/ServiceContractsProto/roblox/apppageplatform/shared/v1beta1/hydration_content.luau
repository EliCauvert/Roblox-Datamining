local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local HydrationContent = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.hydration_content

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {
	badge_data = require(script.Parent.badge_data),
	buy_robux_bonus_item_data = require(script.Parent.buy_robux_bonus_item_data),
	buy_robux_pending_transfer_data = require(script.Parent.buy_robux_pending_transfer_data),
	buy_robux_product_data = require(script.Parent.buy_robux_product_data),
	universe_data = require(script.Parent.universe_data),
	universe_user_favorite_data = require(script.Parent.universe_user_favorite_data),
	universe_user_follow_data = require(script.Parent.universe_user_follow_data),
	universe_user_follow_limit_data = require(script.Parent.universe_user_follow_limit_data),
	universe_user_vote_data = require(script.Parent.universe_user_vote_data),
	universe_user_vote_feedback_metadata_data = require(script.Parent.universe_user_vote_feedback_metadata_data),
	creator_data = require(script.Parent.creator_data),
	event_data = require(script.Parent.event_data),
	song_data = require(script.Parent.song_data),
	game_pass_data = require(script.Parent.game_pass_data),
	playability_data = require(script.Parent.playability_data),
	media_asset_data = require(script.Parent.media_asset_data),
	social_link_data = require(script.Parent.social_link_data),
	marketplace_catalog_category_data = require(script.Parent.marketplace_catalog_category_data),
	marketplace_asset_data = require(script.Parent.marketplace_asset_data),
	marketplace_bundle_data = require(script.Parent.marketplace_bundle_data),
	marketplace_look_data = require(script.Parent.marketplace_look_data),
	marketplace_item_user_favorite_data = require(script.Parent.marketplace_item_user_favorite_data),
	catalog_sort_data = require(script.Parent.catalog_sort_data),
	game_developer_product_data = require(script.Parent.game_developer_product_data),
	game_subscription_data = require(script.Parent.game_subscription_data),
	age_recommendation_data = require(script.Parent.age_recommendation_data),
	user_profile_data = require(script.Parent.user_profile_data),
	moment_data = require(script.Parent.moment_data),
	community_data = require(script.Parent.community_data),
	community_user_membership_data = require(script.Parent.community_user_membership_data),
	friend_recommendation_data = require(script.Parent.friend_recommendation_data),
	notification_badge_data = require(script.Parent.notification_badge_data),
	universe_private_server_data = require(script.Parent.universe_private_server_data),
	collectible_item_data = require(script.Parent.collectible_item_data),
	leaderboard_stats_data = require(script.Parent.leaderboard_stats_data),
	user_library_saved_state_data = require(script.Parent.user_library_saved_state_data),
	vote_data = require(script.Parent.vote_data)
}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: HydrationContent (copy)
	return require(HydrationContent)
end))