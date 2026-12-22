local Parent = script:FindFirstAncestor("SduiBuilder").Parent
local PlatformFlagsModule = require(Parent.PlatformFlags.PlatformFlags)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local HostScopedModule = require(Parent.Host.hostScoped)

local function _()
	return game:GetEngineFeature("PinShortcutServiceEnabled")
end

local function isPinShortcutServiceUsable(): boolean
	if not game:GetEngineFeature("PinShortcutServiceEnabled") then
		return false
	end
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

local _ = function()
	-- upvalues: HostFlagsModule (copy), isPinShortcutServiceUsable (copy)
	return if HostFlagsModule().FFlagSduiPinShortcutAction then isPinShortcutServiceUsable() else false
end

local function buildFlags()
	-- upvalues: HostFlagsModule (copy), isPinShortcutServiceUsable (copy), PlatformFlagsModule (copy)
	local HostFlagsModuleResult = HostFlagsModule()
	
	return {
		CAPABILITY_SUPPORTS_HYDRATION_CLIENT_HINTS = true,
		CAPABILITY_SUPPORTS_MULTI_SIZE_POOL = true,
		CAPABILITY_SUPPORTS_EDP_PERSISTENT_ACTION_BAR_PLAY_BUTTON = true,
		CAPABILITY_SUPPORTS_OPEN_EXPERIENCE_STORE_SEE_ALL_WITH_WEBVIEW_FALLBACK_ACTION = true,
		CAPABILITY_SUPPORTS_PIN_SHORTCUT_ACTION = if HostFlagsModule().FFlagSduiPinShortcutAction then isPinShortcutServiceUsable() else false,
		CAPABILITY_SUPPORTS_EVENT_RSVP_FACE_PILE = true,
		CAPABILITY_SUPPORTS_SCALED_PLAY_BUTTON_AND_IMAGE_SIZES = true,
		CAPABILITY_SUPPORTS_EXTENDED_CLIENT_CAPABILITIES = true,
		CAPABILITY_SUPPORTS_PREFERRED_TEXT_SIZE_LINE_BUDGETS = true,
		CAPABILITY_SUPPORTS_CONTAINER_QUERIES = HostFlagsModuleResult.FFlagSduiContainerQueries2,
		CAPABILITY_SUPPORTS_EDP_EARLY_ACCESS_UPSELL = HostFlagsModuleResult.FFlagEnableGameJoinEarlyAccess,
		CAPABILITY_SUPPORTS_LEADERBOARD = HostFlagsModuleResult.FFlagSduiLeaderboardCapability,
		CAPABILITY_SUPPORTS_EDP_INFO_TABLE_STABLE_ITEM_KEYS = true,
		CAPABILITY_SUPPORTS_VIDEO_PLAYER_ACCESS_CONTEXT = true,
		CAPABILITY_SUPPORTS_GROUP_ANNOUNCEMENTS = true,
		CAPABILITY_SUPPORTS_GROUP_CONTENT_REACTIONS = HostFlagsModuleResult.FFlagSduiReactionsComponent,
		CAPABILITY_SUPPORTS_FOUNDATION_BADGE_OVERMEDIA_LIGHT = if PlatformFlagsModule.FFlagFoundationBadgeOverMediaAdaptive then true else false,
		CAPABILITY_SUPPORTS_EDP_MEDIA_GALLERY_MOMENT_VIDEO = true,
		CAPABILITY_SUPPORTS_SAFETY_RESOURCE_BANNER = true,
		CAPABILITY_SUPPORTS_LAUNCH_EXPERIENCE_PLAYABILITY_CHECK = if HostFlagsModuleResult.FFlagSduiLaunchExperienceCheckPlayabilityBeforeLaunch then true else false,
		CAPABILITY_SUPPORTS_GAME_TILE_FOOTER_TRAILING_COMPONENT = true,
		CAPABILITY_SUPPORTS_PERSONALIZED_RECOMMENDATIONS_ENTRY_POINT = true,
		CAPABILITY_SUPPORTS_GAME_TILE_ACTIVE_FRIENDS_TREATMENT = if HostFlagsModuleResult.FFlagSduiActiveFriendsFooterTreatment then true else false
	}
end

local SduiBuilderCapabilityFlags = HostScopedModule("SduiBuilder.capabilityFlags", function(_)
	-- upvalues: buildFlags (copy)
	return {
		flags = table.freeze((buildFlags())),
		dispose = function() end
	}
end)

return function()
	-- upvalues: SduiBuilderCapabilityFlags (copy)
	return SduiBuilderCapabilityFlags.get().flags
end