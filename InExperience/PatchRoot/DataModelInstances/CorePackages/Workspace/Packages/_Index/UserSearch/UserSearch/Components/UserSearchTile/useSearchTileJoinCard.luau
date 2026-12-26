-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local UserSearch = script:FindFirstAncestor("UserSearch")
local Parent = UserSearch.Parent
local ReactModule = require(Parent.React)
local GameJoinCardModule = require(Parent.GameJoinCard)
local NavigationModule = require(Parent.Navigation)
local Enums = require(Parent.FriendsNetworking).Enums
local PlayerContextualMenuModule = require(Parent.PlayerContextualMenu)
local RobloxAppEnumsModule = require(Parent.RobloxAppEnums)
local RoactUtilsModule = require(Parent.RoactUtils)
local SharedFlagsModule = require(Parent.SharedFlags)
local SocialCommonModule = require(Parent.SocialCommon)
local SocialLuaAnalyticsModule = require(Parent.SocialLuaAnalytics)
local FFlagSocialPlayIarcRatingLogo = SharedFlagsModule.FFlagSocialPlayIarcRatingLogo
local _ = require(UserSearch.Common.LocalTypes)
local PresenceHelpersModule = require(UserSearch.Utils.PresenceHelpers)
local ToJoinCardPresenceModule = require(UserSearch.Utils.toJoinCardPresence)
local AppPage = RobloxAppEnumsModule.AppPage
local Contexts = SocialLuaAnalyticsModule.Analytics.Enums.Contexts
local DesktopGameJoinCardContainer = GameJoinCardModule.DesktopGameJoinCardContainer
local GameJoinCardTTI = GameJoinCardModule.Telemetry.GameJoinCardTTI
local JoinCardSurface = GameJoinCardModule.JoinCardSurface
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local UseJoinCardSurfaceFunction = GameJoinCardModule.useJoinCardSurface
local UseNavigationFunction = NavigationModule.useNavigation
local UsePlayerNameWithPlatformFunction = GameJoinCardModule.usePlayerNameWithPlatform

local function SearchTileDesktopJoinCardPopover(p1)
	-- upvalues: FFlagSocialPlayIarcRatingLogo (copy), UsePlayerNameWithPlatformFunction (copy), ReactModule (copy), DesktopGameJoinCardContainer (copy)
	local CombinedName = ""
	local PlatformName = ""
	local PlatformProfileId = nil
	
	if FFlagSocialPlayIarcRatingLogo then
		local UsePlayerNameWithPlatformResult = UsePlayerNameWithPlatformFunction(p1.userId)
		CombinedName = UsePlayerNameWithPlatformResult.combinedName or ""
		PlatformName = UsePlayerNameWithPlatformResult.platformName or ""
		PlatformProfileId = UsePlayerNameWithPlatformResult.platformProfileId
	end
	return ReactModule.createElement(DesktopGameJoinCardContainer, {
		layoutOrder = 1,
		isOpen = true,
		playerName = CombinedName,
		platformName = PlatformName,
		platformProfileId = PlatformProfileId,
		universeId = p1.presence.universeId,
		experienceName = p1.presence.lastLocation,
		userId = p1.userId,
		presence = p1.presence,
		anchorRef = p1.anchorRef,
		onClose = p1.onClose,
		showGamepadJoinFocus = p1.isConsole,
		isConsole = p1.isConsole,
		joinSource = p1.joinSource
	})
end

return function(p1)
	-- upvalues: UseNavigationFunction (copy), UseDispatchFunction (copy), UseJoinCardSurfaceFunction (copy), ReactModule (copy), PresenceHelpersModule (copy), ToJoinCardPresenceModule (copy), Contexts (copy), JoinCardSurface (copy), GameJoinCardTTI (copy), AppPage (copy), PlayerContextualMenuModule (copy), SocialCommonModule (copy), Enums (copy), SearchTileDesktopJoinCardPopover (copy)
	local UserId = p1.userId
	local Subpage = p1.subpage
	local UseNavigationResult = UseNavigationFunction()
	local UseDispatchResult = UseDispatchFunction()
	local UseJoinCardSurfaceResult = UseJoinCardSurfaceFunction()
	local UseRefResult = ReactModule.useRef(nil)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local IsUserInGame = PresenceHelpersModule.isUserInGame(p1.userPresence)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), IsUserInGame (copy), ToJoinCardPresenceModule (upval), UserId (copy)
		return if p1.userPresence == nil or not IsUserInGame then nil else ToJoinCardPresenceModule(p1.userPresence, UserId)
	end, { p1.userPresence, IsUserInGame, UserId })
	ReactModule.useEffect(function()
		-- upvalues: IsUserInGame (copy), UseStateResult2 (copy)
		if not IsUserInGame then
			UseStateResult2(false)
		end
	end, { IsUserInGame })
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(false)
	end, { UserId })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: Contexts (upval), Subpage (copy)
		return { surface = Contexts.PlayerSearch, subpage = Subpage }
	end, { Subpage })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(false)
	end, {})
	
	return {
		onPlayActivated = ReactModule.useCallback(function()
			-- upvalues: UseMemoResult (copy), UseJoinCardSurfaceResult (copy), JoinCardSurface (upval), GameJoinCardTTI (upval), UseNavigationResult (copy), AppPage (upval), UserId (copy), UseMemoResult1 (copy), UseDispatchResult (copy), PlayerContextualMenuModule (upval), SocialCommonModule (upval), Enums (upval), UseStateResult2 (copy)
			if UseMemoResult == nil then return end
			local Surface = UseJoinCardSurfaceResult.surface
			
			if Surface == JoinCardSurface.MobileSheet then
				GameJoinCardTTI.trackMobileCardClickStart()
				UseNavigationResult.navigate(AppPage.GameJoinCard, {
					userId = UserId,
					presence = UseMemoResult,
					joinSource = UseMemoResult1
				})
				
				return
			end
			if Surface == JoinCardSurface.ConsoleMenu then
				UseDispatchResult(PlayerContextualMenuModule.openPlayerContextualMenu({
					subjectUserId = UserId,
					subjectPresence = SocialCommonModule.Utils.toSubjectPresence(UseMemoResult),
					robloxFriendshipStatus = Enum.FriendStatus.Friend,
					friendshipOriginSourceType = Enums.FriendshipOriginSourceType.PlayerSearch.rawValue()
				}))
			else
				UseStateResult2(function(p2): boolean
					return not p2
				end)
			end
		end, {
			UseJoinCardSurfaceResult.surface, UseNavigationResult, UseDispatchResult,
			UserId, UseMemoResult1, UseMemoResult
		}),
		anchorRef = UseRefResult,
		popover = if UseStateResult and UseMemoResult ~= nil and UseJoinCardSurfaceResult.surface == JoinCardSurface.DesktopPopover then ReactModule.createElement(SearchTileDesktopJoinCardPopover, {
			userId = UserId,
			presence = UseMemoResult,
			anchorRef = UseRefResult,
			onClose = UseResult,
			isConsole = UseJoinCardSurfaceResult.isConsoleCard,
			joinSource = UseMemoResult1
		}) else nil
	}
end