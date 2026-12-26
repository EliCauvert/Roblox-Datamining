-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local Parent = script:FindFirstAncestor("SduiCoreSystem").Parent
local FoundationModule = require(Parent.Foundation)
local SharedFlagsModule = require(Parent.SharedFlags)

local function isPinShortcutServiceEnabled()
	return game:GetEngineFeature("PinShortcutServiceEnabled")
end

local function isPinShortcutAvailable(): boolean
	-- upvalues: SharedFlagsModule (copy)
	if not SharedFlagsModule.FFlagSduiPinShortcutAction then
		return false
	elseif not game:GetEngineFeature("PinShortcutServiceEnabled") then
		return false
	else
		local PinShortcutService = nil
		pcall(function()
			-- upvalues: PinShortcutService (ref)
			PinShortcutService = game:GetService("PinShortcutService")
		end)
		
		if PinShortcutService == nil then
			return false
		else
			local Success, Result = pcall(function()
				-- upvalues: PinShortcutService (ref)
				return PinShortcutService:IsAvailable()
			end)
			
			return if Success then Result == true else false
		end
	end
end

return {
	CAPABILITY_SUPPORTS_HYDRATION_CLIENT_HINTS = true,
	CAPABILITY_SUPPORTS_GAME_TILE_ACTIVE_FRIENDS_TREATMENT = SharedFlagsModule.FFlagSduiActiveFriendsFooterTreatment,
	CAPABILITY_SUPPORTS_MULTI_SIZE_POOL = SharedFlagsModule.FFlagSduiPerSectionPoolSizing,
	CAPABILITY_SUPPORTS_EDP_PERSISTENT_ACTION_BAR_PLAY_BUTTON = SharedFlagsModule.FFlagSduiEdpPersistentActionBarPlayButton,
	CAPABILITY_SUPPORTS_EDP_BUILD_TAG = SharedFlagsModule.FFlagLuaAppEdpShowBuildTag,
	CAPABILITY_SUPPORTS_OPEN_EXPERIENCE_STORE_SEE_ALL_WITH_WEBVIEW_FALLBACK_ACTION = true,
	CAPABILITY_SUPPORTS_PIN_SHORTCUT_ACTION = isPinShortcutAvailable(),
	CAPABILITY_SUPPORTS_EVENT_RSVP_FACE_PILE = SharedFlagsModule.FFlagSduiEventRsvpFacePile,
	CAPABILITY_SUPPORTS_SCALED_PLAY_BUTTON_AND_IMAGE_SIZES = SharedFlagsModule.FFlagSduiScalePlayButtonAndImageSizes,
	CAPABILITY_SUPPORTS_EXTENDED_CLIENT_CAPABILITIES = true,
	CAPABILITY_SUPPORTS_PREFERRED_TEXT_SIZE_LINE_BUDGETS = SharedFlagsModule.FFlagSduiPreferredTextSizeLineBudgets,
	CAPABILITY_SUPPORTS_CONTAINER_QUERIES = SharedFlagsModule.FFlagSduiContainerQueries,
	CAPABILITY_SUPPORTS_EDP_EARLY_ACCESS_UPSELL = SharedFlagsModule.FFlagEnableGameJoinEarlyAccess,
	CAPABILITY_SUPPORTS_LEADERBOARD = SharedFlagsModule.FFlagSduiLeaderboardCapability,
	CAPABILITY_SUPPORTS_CONTENT_RATING_LABEL_IARC = SharedFlagsModule.FFlagSduiContentRatingLabelIarcSupport,
	CAPABILITY_SUPPORTS_EDP_INFO_TABLE_STABLE_ITEM_KEYS = SharedFlagsModule.FFlagInfoTableStableItemKeys,
	CAPABILITY_SUPPORTS_VIDEO_PLAYER_ACCESS_CONTEXT = SharedFlagsModule.FFlagLuaAppHomeMomentVideoFallback and SharedFlagsModule.FFlagLuaAppVideoPlayerTrimAndMusic,
	CAPABILITY_SUPPORTS_GROUP_ANNOUNCEMENTS = SharedFlagsModule.FFlagGroupAnnouncementsSdui,
	CAPABILITY_SUPPORTS_GROUP_CONTENT_REACTIONS = SharedFlagsModule.FFlagSduiReactionsComponent,
	CAPABILITY_SUPPORTS_GROUP_FORUM_POST_TEMPLATE = SharedFlagsModule.FFlagGroupForumPostTemplate and SharedFlagsModule.FFlagSduiMarkdownTextComponentEnabled,
	CAPABILITY_SUPPORTS_GROUP_MEMBERS_PAGE = SharedFlagsModule.FFlagEnableGroupMembersSduiPage,
	CAPABILITY_SUPPORTS_GROUP_TELEMETRY_HANDLERS = SharedFlagsModule.FFlagSduiGroupTelemetryHandlers,
	CAPABILITY_SUPPORTS_FOUNDATION_BADGE_OVERMEDIA_LIGHT = FoundationModule.Utility.Flags.FoundationBadgeOverMediaAdaptive,
	CAPABILITY_SUPPORTS_FOUNDATION_BADGE_SHAPE = SharedFlagsModule.FFlagSduiBadgeShape,
	CAPABILITY_SUPPORTS_EDP_MEDIA_GALLERY_MOMENT_VIDEO = SharedFlagsModule.FFlagLuaAppEdpMomentVideo and SharedFlagsModule.FFlagLuaAppVideoPlayerTrimAndMusic,
	CAPABILITY_SUPPORTS_SAFETY_RESOURCE_BANNER = SharedFlagsModule.FFlagSafetyResourceBannerTelemetry and SharedFlagsModule.FFlagLuaAppSduiOpenExternalLinkAction,
	CAPABILITY_SUPPORTS_LAUNCH_EXPERIENCE_PLAYABILITY_CHECK = SharedFlagsModule.FFlagSduiLaunchExperienceCheckPlayabilityBeforeLaunch,
	CAPABILITY_SUPPORTS_SEARCH_VIDEO_PREVIEW = SharedFlagsModule.FFlagLuaAppSduiSearchResultsVideoPreview,
	CAPABILITY_SUPPORTS_UNIVERSE_ITEM_CONNECTIONS_PLAYED = SharedFlagsModule.FFlagSduiUniverseItemConnectionsPlayed,
	CAPABILITY_SUPPORTS_GAME_TILE_FOOTER_TRAILING_COMPONENT = SharedFlagsModule.FFlagLuaAppSduiGameTileFooterTrailingComponent,
	CAPABILITY_SUPPORTS_GAME_TILE_LAUNCH_DATA = SharedFlagsModule.FFlagLuaAppSduiGameTileLaunchData,
	CAPABILITY_SUPPORTS_PERSONALIZED_RECOMMENDATIONS_ENTRY_POINT = SharedFlagsModule.FFlagLuaAppSduiPersonalizedRecommendationsEntryPoint,
	CAPABILITY_SUPPORTS_FULL_BLEED_HERO = SharedFlagsModule.FFlagLuaAppSduiFullBleedHero,
	CAPABILITY_SUPPORTS_PROMPT_VIDEO_SHEET = SharedFlagsModule.FFlagPromptsVideoSheetSupport and (SharedFlagsModule.FFlagLuaAppEnableSduiHomePage and (SharedFlagsModule.FFlagSduiSheetComponent and SharedFlagsModule.FFlagSduiDismissPromptAction)),
	CAPABILITY_SUPPORTS_SDUI_IMAGE_SHARE = SharedFlagsModule.FFlagSduiImageShare,
	CAPABILITY_SUPPORTS_OPEN_GAME_ITEM_DETAILS_ACTION = SharedFlagsModule.FFlagEnableOpenGameItemDetailsAction and (SharedFlagsModule.FFlagSduiToggleGamePassVote and SharedFlagsModule.FFlagSduiRemoveGamePassFromInventory),
	CAPABILITY_SUPPORTS_EXPERIENCE_STORE_PURCHASE_SURFACE = SharedFlagsModule.FFlagLuaAppAdvertiseExperienceStorePurchaseSurface,
	CAPABILITY_SUPPORTS_APP_THEME_CHRISTMAS_2026 = SharedFlagsModule.FFlagAppThemeChristmas2026,
	CAPABILITY_SUPPORTS_APP_THEME_CHRISTMAS_2026_FOR_ALL = SharedFlagsModule.FFlagAppThemeChristmas2026 and SharedFlagsModule.FFlagAppThemeChristmas2026ForAll,
	CAPABILITY_SUPPORTS_TILE_HOVER_AND_FOCUS_THUMBNAIL_OVERLAY = SharedFlagsModule.FFlagLuaAppSduiTileHoverAndFocusThumbnailOverlay,
	CAPABILITY_SUPPORTS_UNIVERSE_FETCHABLE_FIELDS_ONLY = SharedFlagsModule.FFlagSduiUniverseOnlyFetchFetchableFields
}