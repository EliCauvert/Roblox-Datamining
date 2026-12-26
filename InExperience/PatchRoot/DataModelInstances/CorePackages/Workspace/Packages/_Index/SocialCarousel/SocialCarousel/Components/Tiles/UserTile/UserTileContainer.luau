-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 40.6ms ]]

local IXPService = game:GetService("IXPService")
local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local CryoModule = require(Parent.Cryo)
local FoundationModule = require(Parent.Foundation)
local GameJoinCardModule = require(Parent.GameJoinCard)
local PlayerContextualMenuModule = require(Parent.PlayerContextualMenu)
local ReactModule = require(Parent.React)
local ResponsiveModule = require(Parent.Responsive)
local RobloxAppEnumsModule = require(Parent.RobloxAppEnums)
local DataStatus = require(Parent.DataHydration).DataStatus
local UserProfilesModule = require(Parent.UserProfiles)
local SocialCommonModule = require(Parent.SocialCommon)
local UseJoinUserInExperienceFunction = require(Parent.SocialExperienceJoin).useJoinUserInExperience
local Enums = require(Parent.FriendsNetworking).Enums
local UseGetPresenceByUserIdFunction = require(Parent.FriendsCommon).Hooks.useGetPresenceByUserId
local FFlagSocialCarouselUseProfileStore = require(Parent.SharedFlags).FFlagSocialCarouselUseProfileStore
local FFlagSocialCarouselInGameTitleMarquee = require(Parent.SharedFlags).FFlagSocialCarouselInGameTitleMarquee
local FFlagUserProfilePlatformProfile = require(Parent.SharedFlags).FFlagUserProfilePlatformProfile
local FFlagMobileGameJoinCardVideo = require(Parent.SharedFlags).FFlagMobileGameJoinCardVideo
local FFlagSocialCarouselBuildPresence = require(Parent.SharedFlags).FFlagSocialCarouselBuildPresence
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local GetResult = UserProfilesModule.Stores.UserProfileStore.get()
local PresenceTypes = SocialCommonModule.Enums.PresenceTypes
local Enums1 = require(Parent.SocialLuaAnalytics).Analytics.Enums
local EnumsModule = require(SocialCarousel.Common.Enums)
local LocalizationModule = require(Parent.Localization)
local UseSocialCarouselAnalyticsModule = require(SocialCarousel.Analytics.useSocialCarouselAnalytics)
local UsePreferredInputFunction = ResponsiveModule.usePreferredInput
local UseAppPolicyFunction = require(Parent.UniversalAppPolicy).useAppPolicy
local UseDeviceTypeFunction = require(Parent.RobloxAppHooks).useDeviceType
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local View = FoundationModule.View
local AppPage = RobloxAppEnumsModule.AppPage
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local Tile = EnumsModule.Tile
local UserTileModule = require(script.Parent.UserTile)
local UserTileEventHandlers = require(Parent.UserTile).UserTileEventHandlers
local FocusNavigationEventNameEnum = require(Parent.FocusNavigationUtils).FocusNavigationEventNameEnum
local ConstantsModule = require(SocialCarousel.Common.Constants)
local TileClickTargets = ConstantsModule.ANALYTICS.TILE_CLICK_TARGETS
local UseSocialCarouselContextModule = require(SocialCarousel.Contexts.useSocialCarouselContext)
local UseBuildCardModule = require(script.Parent.useBuildCard)
local UseJoinCardSurfaceFunction = GameJoinCardModule.useJoinCardSurface
local UsePlayerNameWithPlatformFunction = GameJoinCardModule.usePlayerNameWithPlatform
local JoinCardSurface = GameJoinCardModule.JoinCardSurface
local DesktopGameJoinCardContainer = GameJoinCardModule.DesktopGameJoinCardContainer
local UseAgeCheckCompletionLoggerFunction = GameJoinCardModule.Analytics.useAgeCheckUpsellAnalytics.useAgeCheckCompletionLogger
local UseGameJoinCardNavigationFunction = GameJoinCardModule.useGameJoinCardNavigation
local GameJoinCardTTI = GameJoinCardModule.Telemetry.GameJoinCardTTI
local SocialCarouselVendorImagePath = game:DefineFastString("SocialCarouselVendorImagePath", "rbxasset://textures/ui/Shell/Icons/PlatformLogo.png")
local FFlagEnableSplitPane = require(Parent.SharedFlags).FFlagEnableSplitPane
local FFlagSocialCarouselEnableUserSeenEventsModule = require(SocialCarousel.Flags.FFlagSocialCarouselEnableUserSeenEvents)
local FFlagSocialCarouselUseConsolePolicyForCta = require(Parent.SharedFlags).FFlagSocialCarouselUseConsolePolicyForCta
local FFlagSocialPlayIarcRatingLogo = require(Parent.SharedFlags).FFlagSocialPlayIarcRatingLogo
local FFlagSocialCarouselShowPlusBadgeModule = require(SocialCarousel.Flags.FFlagSocialCarouselShowPlusBadge)
local FFlagSocialCarouselInGamePlayIcon = require(Parent.SharedFlags).FFlagSocialCarouselInGamePlayIcon
local DiscoveryAnalyticsModule = if FFlagSocialCarouselInGamePlayIcon then require(Parent.DiscoveryAnalytics) else nil
local HttpService = if FFlagSocialCarouselInGamePlayIcon then game:GetService("HttpService") else nil
local FFlagConsoleOpenMobileGameJoinCard = require(Parent.SharedFlags).FFlagConsoleOpenMobileGameJoinCard
local FFlagConsoleOpenGameJoinCard = require(Parent.SharedFlags).FFlagConsoleOpenGameJoinCard
local FFlagShowRequestsInCarouselForAllUsers = require(Parent.SharedFlags).FFlagShowRequestsInCarouselForAllUsers
local FFlagMobileGameJoinCardGamepadSupport = require(Parent.SharedFlags).FFlagMobileGameJoinCardGamepadSupport
local FFlagDesktopGameJoinCardGamepadSupport = require(Parent.SharedFlags).FFlagDesktopGameJoinCardGamepadSupport
local FFlagCoplayHistoryGameJoinCard = require(Parent.SharedFlags).FFlagCoplayHistoryGameJoinCard
local UseFriendCoplayHistoryModule = if FFlagCoplayHistoryGameJoinCard then require(SocialCarousel.Hooks.useFriendCoplayHistory) else nil
local SocialViewFriendSortInGameFriendsLayer = game:DefineFastString("SocialViewFriendSortInGameFriendsLayer", "Social.ViewFriendSortInGameFriends")

local function v57(Item)
	-- upvalues: FFlagShowRequestsInCarouselForAllUsers (copy), Tile (copy)
	return if FFlagShowRequestsInCarouselForAllUsers and Item.tileType == Tile.FriendRequest then Enum.FriendStatus.FriendRequestReceived elseif Item.tileType == Tile.Recommendation then if Item.isFriendWithUser then Enum.FriendStatus.Friend elseif Item.hasIncomingFriendRequest then Enum.FriendStatus.FriendRequestReceived elseif Item.hasPendingFriendRequest then Enum.FriendStatus.FriendRequestSent else Enum.FriendStatus.NotFriend else Enum.FriendStatus.Friend
end

local function v58(p1, Failed): boolean --[[ Line: 140 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: DataStatus (copy)
	return p1 ~= nil or (Failed == DataStatus.Ready or Failed == DataStatus.Failed)
end

local function _(Tbl, p1, Presence)
	if p1 and Presence then
		local Copy = table.clone(Tbl)
		Copy.presence = Presence
		
		return Copy
	else
		return Tbl
	end
end

return function(p1)
	-- upvalues: ReactModule (copy), UseDispatchFunction (copy), UseNavigationFunction (copy), FFlagSocialPlayIarcRatingLogo (copy), UseJoinCardSurfaceFunction (copy), JoinCardSurface (copy), FFlagMobileGameJoinCardGamepadSupport (copy), FFlagDesktopGameJoinCardGamepadSupport (copy), UseDeviceTypeFunction (copy), UsePreferredInputFunction (copy), ResponsiveModule (copy), FFlagSocialCarouselUseConsolePolicyForCta (copy), UseAppPolicyFunction (copy), RobloxAppEnumsModule (copy), FFlagConsoleOpenMobileGameJoinCard (copy), FFlagConsoleOpenGameJoinCard (copy), UseSocialCarouselContextModule (copy), UseSocialCarouselAnalyticsModule (copy), UseLocalizationFunction (copy), FFlagShowRequestsInCarouselForAllUsers (copy), FFlagCoplayHistoryGameJoinCard (copy), Tile (copy), UseGetPresenceByUserIdFunction (copy), DataStatus (copy), PresenceTypes (copy), SocialCommonModule (copy), UsePlayerNameWithPlatformFunction (copy), FFlagSocialCarouselUseProfileStore (copy), GetResult (copy), FFlagUserProfilePlatformProfile (copy), SignalsModule (copy), SignalsReactModule (copy), UserProfilesModule (copy), FFlagSocialCarouselShowPlusBadgeModule (copy), FFlagSocialCarouselBuildPresence (copy), UseBuildCardModule (copy), FFlagSocialCarouselInGameTitleMarquee (copy), FFlagEnableSplitPane (copy), AppPage (copy), Enums1 (copy), FFlagSocialCarouselInGamePlayIcon (copy), UseFriendCoplayHistoryModule (copy), UseJoinUserInExperienceFunction (copy), UseAgeCheckCompletionLoggerFunction (copy), TileClickTargets (copy), DiscoveryAnalyticsModule (copy), HttpService (copy), PlayerContextualMenuModule (copy), v57 (copy), Enums (copy), IXPService (copy), SocialViewFriendSortInGameFriendsLayer (copy), GameJoinCardTTI (copy), FFlagMobileGameJoinCardVideo (copy), FocusNavigationEventNameEnum (copy), ConstantsModule (copy), FFlagSocialCarouselEnableUserSeenEventsModule (copy), UseGameJoinCardNavigationFunction (copy), UserTileModule (copy), CryoModule (copy), FoundationModule (copy), SocialCarouselVendorImagePath (copy), View (copy), DesktopGameJoinCardContainer (copy), UserTileEventHandlers (copy), v58 (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local UseDispatchResult = UseDispatchFunction()
	local UseNavigationResult = UseNavigationFunction()
	local IsSurfaceMatch = nil
	local IsSurfaceMatch1 = nil
	local PreferredInput = nil
	local IsPhoneOrTablet = nil
	local IsDirectionalInput = nil
	local IsConsoleCard = nil
	
	if FFlagSocialPlayIarcRatingLogo then
		local UseJoinCardSurfaceResult = UseJoinCardSurfaceFunction()
		PreferredInput = UseJoinCardSurfaceResult.preferredInput
		IsDirectionalInput = UseJoinCardSurfaceResult.isDirectionalInput
		IsPhoneOrTablet = UseJoinCardSurfaceResult.isPhoneOrTablet
		IsSurfaceMatch = UseJoinCardSurfaceResult.surface == JoinCardSurface.ConsoleMenu
		IsSurfaceMatch1 = UseJoinCardSurfaceResult.surface == JoinCardSurface.MobileSheet
		IsConsoleCard = UseJoinCardSurfaceResult.isConsoleCard
	else
		local UseDeviceTypeResult = if FFlagMobileGameJoinCardGamepadSupport or FFlagDesktopGameJoinCardGamepadSupport then UseDeviceTypeFunction() else nil
		PreferredInput = UsePreferredInputFunction()
		local IsPreferredInputMatch = PreferredInput == ResponsiveModule.Input.Directional
		IsSurfaceMatch = if FFlagSocialCarouselUseConsolePolicyForCta or FFlagMobileGameJoinCardGamepadSupport then UseAppPolicyFunction(function(p2)
			return p2.getUseConsoleGameJoinCard()
		end) else IsPreferredInputMatch
		
		if FFlagDesktopGameJoinCardGamepadSupport and UseDeviceTypeResult == RobloxAppEnumsModule.DeviceType.Desktop then
			IsSurfaceMatch = false
		end
		IsDirectionalInput = PreferredInput == ResponsiveModule.Input.Directional
		IsPhoneOrTablet = UseDeviceTypeResult == RobloxAppEnumsModule.DeviceType.Phone or UseDeviceTypeResult == RobloxAppEnumsModule.DeviceType.Tablet
		IsSurfaceMatch1 = FFlagMobileGameJoinCardGamepadSupport and IsPhoneOrTablet or PreferredInput == ResponsiveModule.Input.Touch or FFlagConsoleOpenMobileGameJoinCard and IsSurfaceMatch
		IsConsoleCard = if FFlagDesktopGameJoinCardGamepadSupport then if FFlagConsoleOpenGameJoinCard then IsSurfaceMatch else IsPreferredInputMatch and UseDeviceTypeResult ~= RobloxAppEnumsModule.DeviceType.Desktop elseif FFlagConsoleOpenGameJoinCard then IsSurfaceMatch else IsPreferredInputMatch
	end
	local UseSocialCarouselContextModuleResult = UseSocialCarouselContextModule()
	local UseSocialCarouselAnalyticsModuleResult = UseSocialCarouselAnalyticsModule()
	local UserPressedFunction = UseSocialCarouselAnalyticsModuleResult.userPressed
	local UserSeenFunction = UseSocialCarouselAnalyticsModuleResult.userSeen
	local UseLocalizationResult = UseLocalizationFunction({
		suggestedLabel = "Feature.Friends.Label.Suggested",
		friendRequestLabel = if FFlagShowRequestsInCarouselForAllUsers then "Feature.Friends.Label.FriendRequest" else nil,
		playedWithLabel = if FFlagCoplayHistoryGameJoinCard then "Feature.GameJoin.Label.PlayedWith" else nil
	})
	local IsTileTypeMatch: boolean? = nil
	local v1 = nil
	local v2 = nil
	
	if FFlagShowRequestsInCarouselForAllUsers then
		IsTileTypeMatch = p1.item.tileType == Tile.FriendRequest
		v1, v80 = UseGetPresenceByUserIdFunction(if IsTileTypeMatch then p1.item.id else nil)
	end
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: FFlagShowRequestsInCarouselForAllUsers (upval), p1 (copy), IsTileTypeMatch (ref), v1 (ref)
		if not FFlagShowRequestsInCarouselForAllUsers then
			return p1.item
		end
		local Item = p1.item
		local Presence = v1
		
		if IsTileTypeMatch and Presence then
			local Copy = table.clone(Item)
			Copy.presence = Presence
			
			return Copy
		else
			return Item
		end
	end, { p1.item, IsTileTypeMatch, v1 })
	local Enabled1: boolean = v58(v1, v2)
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: FFlagShowRequestsInCarouselForAllUsers (upval), IsTileTypeMatch (ref), Enabled1 (copy), p1 (copy), v1 (ref), PresenceTypes (upval)
		if FFlagShowRequestsInCarouselForAllUsers and IsTileTypeMatch and Enabled1 then
			local Copy = table.clone(p1.item)
			Copy.presence = v1 or { userPresenceType = PresenceTypes.Offline }
			
			return Copy
		else
			return p1.item
		end
	end, { p1.item, IsTileTypeMatch, v1, Enabled1 })
	local SubjectPresence = if FFlagShowRequestsInCarouselForAllUsers and IsTileTypeMatch or not p1.item.presence then nil elseif FFlagSocialPlayIarcRatingLogo then SocialCommonModule.Utils.toSubjectPresence(p1.item.presence) else {
		locationString = p1.item.presence.lastLocation,
		locationPlaceId = p1.item.presence.placeId,
		locationRootPlaceId = p1.item.presence.rootPlaceId,
		locationUniverseId = p1.item.presence.universeId,
		status = p1.item.presence.userPresenceType
	}
	local PlatformName = nil
	local CombinedName = nil
	local PlatformProfileId = nil
	
	if FFlagSocialPlayIarcRatingLogo then
		local UsePlayerNameWithPlatformResult = UsePlayerNameWithPlatformFunction(p1.item.id)
		CombinedName = UsePlayerNameWithPlatformResult.combinedName
		PlatformName = UsePlayerNameWithPlatformResult.platformName
		PlatformProfileId = UsePlayerNameWithPlatformResult.platformProfileId
	elseif FFlagSocialCarouselUseProfileStore then
		local UseMemoResult2 = ReactModule.useMemo(function()
			-- upvalues: GetResult (upval), p1 (copy), FFlagUserProfilePlatformProfile (upval)
			return GetResult.fetchNamesByUserIds({ p1.item.id }, nil, FFlagUserProfilePlatformProfile)
		end, { p1.item.id })
		local UseMemoResult21 = ReactModule.useMemo(function()
			-- upvalues: SignalsModule (upval), UseMemoResult2 (copy)
			return SignalsModule.createComputed(function(p2)
				-- upvalues: UseMemoResult2 (upval)
				local UseMemoResultResult = UseMemoResult2(p2)
				local Entry = UseMemoResultResult and (UseMemoResultResult.data and UseMemoResultResult.data[1])
				
				return if Entry and Entry.names then Entry.names.getCombinedName(p2) else nil
			end)
		end, { UseMemoResult2 })
		local UseMemoResult3 = ReactModule.useMemo(function()
			-- upvalues: SignalsModule (upval), UseMemoResult2 (copy)
			return SignalsModule.createComputed(function(p2)
				-- upvalues: UseMemoResult2 (upval)
				local UseMemoResultResult = UseMemoResult2(p2)
				local Entry = UseMemoResultResult and (UseMemoResultResult.data and UseMemoResultResult.data[1])
				
				return if Entry and Entry.names then Entry.names.getPlatformName(p2) else nil
			end)
		end, { UseMemoResult2 })
		CombinedName = SignalsReactModule.useSignalState(UseMemoResult21)
		PlatformName = SignalsReactModule.useSignalState(UseMemoResult3)
		PlatformProfileId = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
			-- upvalues: SignalsModule (upval), UseMemoResult2 (copy)
			return SignalsModule.createComputed(function(p2)
				-- upvalues: UseMemoResult2 (upval)
				local UseMemoResultResult = UseMemoResult2(p2)
				local Entry = UseMemoResultResult and (UseMemoResultResult.data and UseMemoResultResult.data[1])
				
				return if Entry then Entry.getPlatformProfileId(p2) else nil
			end)
		end, { UseMemoResult2 })))
	else
		local UseUserProfilesFetchResult = UserProfilesModule.Hooks.useUserProfilesFetch({
			userIds = { p1.item.id },
			query = UserProfilesModule.Queries.userProfilesDisplayUserPlatformNamesByUserIds
		})
		CombinedName = ReactModule.useMemo(function()
			-- upvalues: UseUserProfilesFetchResult (copy), UserProfilesModule (upval), p1 (copy)
			if UseUserProfilesFetchResult.data then
				return UserProfilesModule.Selectors.getCombinedNameFromId(UseUserProfilesFetchResult.data, p1.item.id)
			else
				return nil
			end
		end, { UseUserProfilesFetchResult.data })
		PlatformName = ReactModule.useMemo(function()
			-- upvalues: UseUserProfilesFetchResult (copy), UserProfilesModule (upval), p1 (copy)
			if UseUserProfilesFetchResult.data then
				return UserProfilesModule.Selectors.getPlatformNameFromId(UseUserProfilesFetchResult.data, p1.item.id)
			else
				return nil
			end
		end, { UseUserProfilesFetchResult.data })
		PlatformProfileId = ReactModule.useMemo(function()
			-- upvalues: UseUserProfilesFetchResult (copy), UserProfilesModule (upval), p1 (copy)
			if UseUserProfilesFetchResult.data then
				return UserProfilesModule.Selectors.getPlatformProfileIdFromId(UseUserProfilesFetchResult.data, p1.item.id)
			else
				return nil
			end
		end, { UseUserProfilesFetchResult.data, p1.item.id })
	end
	local UseIsRobloxSubscriberResult = if FFlagSocialCarouselShowPlusBadgeModule then UserProfilesModule.Hooks.useIsRobloxSubscriber(p1.item.id) else nil
	local UseStateResult = nil
	local UseStateResult2 = nil
	UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local SetOpenGameJoinCardUserIdFunction = UseSocialCarouselContextModuleResult.setOpenGameJoinCardUserId
	
	if SetOpenGameJoinCardUserIdFunction then
		UseStateResult = UseSocialCarouselContextModuleResult.openGameJoinCardUserId == p1.item.id
		
		UseStateResult2 = function(p2)
			-- upvalues: SetOpenGameJoinCardUserIdFunction (copy), p1 (copy)
			if p2 then
				SetOpenGameJoinCardUserIdFunction(p1.item.id)
			else
				SetOpenGameJoinCardUserIdFunction(function(Id)
					-- upvalues: p1 (upval)
					return if Id == p1.item.id then nil else Id
				end)
			end
		end
	end
	local UseBuildCardModuleResult = if FFlagSocialCarouselBuildPresence then UseBuildCardModule({
		userId = p1.item.id,
		playerName = CombinedName or "",
		presence = p1.item.presence,
		preferredInput = PreferredInput,
		isPhoneOrTablet = IsPhoneOrTablet,
		anchorRef = UseRefResult
	}) else nil
	local IsSurfaceMatch2 = if FFlagMobileGameJoinCardGamepadSupport then IsSurfaceMatch1 else nil
	local IsSurfaceMatch3 = if FFlagMobileGameJoinCardGamepadSupport or FFlagDesktopGameJoinCardGamepadSupport then IsSurfaceMatch else nil
	local JoinSheetUserIdRef = if FFlagSocialCarouselInGameTitleMarquee then UseSocialCarouselContextModuleResult.joinSheetUserIdRef else nil
	local UseResult = if FFlagShowRequestsInCarouselForAllUsers then ReactModule.useCallback(function()
		-- upvalues: FFlagEnableSplitPane (upval), UseNavigationResult (copy), AppPage (upval), p1 (copy), Enums1 (upval)
		(if FFlagEnableSplitPane then UseNavigationResult.push else UseNavigationResult.navigate)(AppPage.ProfilePlatform, {
			detail = p1.item.id,
			extraProps = { source = Enums1.Sources.HomePageFriendsCarousel }
		})
	end, { UseNavigationResult, p1.item.id }) else nil
	local IsUserPresenceTypeMatch: boolean = FFlagSocialCarouselInGamePlayIcon and (p1.item.onActivated == nil and p1.item.tileType == Tile.Friend and (p1.item.presence ~= nil and p1.item.presence.userPresenceType == PresenceTypes.InGame))
	local MostFrequentUniverseId = nil
	local Enabled: boolean? = nil
	
	if FFlagCoplayHistoryGameJoinCard then
		local Inverted: boolean = (not IsSurfaceMatch or (FFlagConsoleOpenGameJoinCard or FFlagConsoleOpenMobileGameJoinCard and IsSurfaceMatch1)) and (p1.item.onActivated == nil and p1.item.tileType == Tile.Friend and (p1.item.presence ~= nil and (p1.item.presence.userPresenceType == PresenceTypes.Online and not (FFlagSocialCarouselBuildPresence and UseBuildCardModuleResult.isInBuild))))
		local UseFriendCoplayHistoryModuleResult = UseFriendCoplayHistoryModule(p1.item.id, Inverted)
		MostFrequentUniverseId = if Inverted then UseFriendCoplayHistoryModuleResult.mostFrequentUniverseId else nil
		Enabled = MostFrequentUniverseId ~= nil
	end
	local UseJoinUserInExperienceResult = if FFlagSocialCarouselInGamePlayIcon then UseJoinUserInExperienceFunction(p1.item.id, {
		isHomePageCarousel = true,
		homepageCarouselAbsolutePosition = p1.index,
		presence = p1.item.presence,
		onAgeCheckCompletion = UseAgeCheckCompletionLoggerFunction(if p1.item.presence then tostring(p1.item.presence.universeId) else "")
	}) else nil
	local UseResult1 = ReactModule.useCallback(function(_, TileClickTarget)
		-- upvalues: FFlagSocialCarouselInGamePlayIcon (upval), IsUserPresenceTypeMatch (copy), UseJoinUserInExperienceResult (copy), TileClickTargets (upval), p1 (copy), DiscoveryAnalyticsModule (upval), UseSocialCarouselContextModuleResult (copy), HttpService (upval), UserPressedFunction (copy), UseMemoResult1 (copy), PresenceTypes (upval), IsSurfaceMatch (ref), FFlagShowRequestsInCarouselForAllUsers (upval), IsTileTypeMatch (ref), UseResult (ref), FFlagConsoleOpenMobileGameJoinCard (upval), IsSurfaceMatch1 (ref), FFlagConsoleOpenGameJoinCard (upval), UseDispatchResult (copy), PlayerContextualMenuModule (upval), SubjectPresence (copy), v57 (upval), Enums (upval), IXPService (upval), SocialViewFriendSortInGameFriendsLayer (upval), GameJoinCardTTI (upval), JoinSheetUserIdRef (copy), UseNavigationResult (copy), AppPage (upval), FFlagMobileGameJoinCardVideo (upval), UseStateResult2 (ref), UseStateResult (ref), FFlagSocialCarouselBuildPresence (upval), UseBuildCardModuleResult (copy), FFlagCoplayHistoryGameJoinCard (upval), Enabled (ref), MostFrequentUniverseId (ref), FFlagEnableSplitPane (upval), Enums1 (upval)
		if FFlagSocialCarouselInGamePlayIcon and IsUserPresenceTypeMatch and not UseJoinUserInExperienceResult.isLoading and TileClickTarget == TileClickTargets.PLAY_ICON then
			local Presence = p1.item.presence
			local Text: string = if Presence and Presence.placeId ~= nil then tostring(Presence.placeId) else ""
			local Number = if Presence then tonumber(Presence.rootPlaceId) else nil
			
			if Text ~= "" and Number ~= nil then
				DiscoveryAnalyticsModule.Events.gamePlayIntent(UseSocialCarouselContextModuleResult.eventIngest, DiscoveryAnalyticsModule.Constants.Context.PeopleListInHomePage, {
					placeId = Text,
					rootPlaceId = Number,
					friendId = p1.item.id,
					joinAttemptId = HttpService:GenerateGUID(false)
				})
			end
			UserPressedFunction(UseMemoResult1, {
				absolutePosition = p1.index,
				tileClickTarget = TileClickTarget
			})
			UseJoinUserInExperienceResult.joinExperience()
		else
			if p1.item.onActivated then
				p1.item.onActivated(p1.item)
			else
				local IsUserPresenceTypeMatch1: boolean = p1.item.presence ~= nil and p1.item.presence.userPresenceType == PresenceTypes.InGame
				local IsUserPresenceTypeMatch1_1: boolean = IsSurfaceMatch and IsUserPresenceTypeMatch1
				
				if FFlagShowRequestsInCarouselForAllUsers and IsTileTypeMatch and UseResult then
					UseResult()
				elseif IsUserPresenceTypeMatch1_1 and (not FFlagConsoleOpenMobileGameJoinCard or not IsSurfaceMatch1 or not IsUserPresenceTypeMatch1) and not FFlagConsoleOpenGameJoinCard then
					UseDispatchResult(PlayerContextualMenuModule.openPlayerContextualMenu({
						subjectUserId = p1.item.id,
						subjectPresence = SubjectPresence,
						robloxFriendshipStatus = v57(p1.item),
						friendshipOriginSourceType = Enums.FriendshipOriginSourceType.FriendRecommendations.rawValue()
					}))
				elseif p1.item.presence and p1.item.presence.userPresenceType == PresenceTypes.InGame then
					IXPService:LogFlagLinkedUserLayerExposure(SocialViewFriendSortInGameFriendsLayer)
					
					if IsSurfaceMatch1 then
						GameJoinCardTTI.trackMobileCardClickStart()
						
						if JoinSheetUserIdRef ~= nil then
							JoinSheetUserIdRef.current = p1.item.id
						end
						UseNavigationResult.navigate(AppPage.GameJoinCard, {
							userId = p1.item.id,
							homepageCarouselAbsolutePosition = p1.index,
							isBannerVideoEnabled = if FFlagMobileGameJoinCardVideo then UseSocialCarouselContextModuleResult.isJoinCardVideoEnabled else nil,
							videoPlaybackContext = if FFlagMobileGameJoinCardVideo then UseSocialCarouselContextModuleResult.videoPlaybackContext else nil
						})
					else
						UseStateResult2(not UseStateResult)
					end
				elseif FFlagSocialCarouselBuildPresence and (UseBuildCardModuleResult.isInBuild and UseBuildCardModuleResult.canOpen) then
					UseBuildCardModuleResult.onActivated()
				elseif FFlagCoplayHistoryGameJoinCard and Enabled then
					if IsSurfaceMatch1 then
						GameJoinCardTTI.trackMobileCardClickStart()
						
						if JoinSheetUserIdRef ~= nil then
							JoinSheetUserIdRef.current = p1.item.id
						end
						UseNavigationResult.navigate(AppPage.GameJoinCard, {
							isCoplayInviteCard = true,
							userId = p1.item.id,
							homepageCarouselAbsolutePosition = p1.index,
							universeId = MostFrequentUniverseId,
							isBannerVideoEnabled = if FFlagMobileGameJoinCardVideo then UseSocialCarouselContextModuleResult.isJoinCardVideoEnabled else nil,
							videoPlaybackContext = if FFlagMobileGameJoinCardVideo then UseSocialCarouselContextModuleResult.videoPlaybackContext else nil
						})
					else
						UseStateResult2(not UseStateResult)
					end
				elseif FFlagShowRequestsInCarouselForAllUsers and UseResult then
					UseResult()
				else
					(if FFlagEnableSplitPane then UseNavigationResult.push else UseNavigationResult.navigate)(AppPage.ProfilePlatform, {
						detail = p1.item.id,
						extraProps = { source = Enums1.Sources.HomePageFriendsCarousel }
					})
				end
			end
			UserPressedFunction(UseMemoResult1, {
				absolutePosition = p1.index,
				tileClickTarget = if FFlagSocialCarouselInGamePlayIcon and IsUserPresenceTypeMatch then TileClickTarget else nil
			})
		end
	end, {
		p1.item, UseStateResult,
		if FFlagSocialCarouselInGamePlayIcon then IsUserPresenceTypeMatch else nil,
		if FFlagSocialCarouselInGamePlayIcon then UseJoinUserInExperienceResult.joinExperience else nil,
		if FFlagSocialCarouselInGamePlayIcon then UseJoinUserInExperienceResult.isLoading else nil,
		if FFlagSocialCarouselInGamePlayIcon then UseSocialCarouselContextModuleResult.eventIngest else nil,
		IsSurfaceMatch2, IsSurfaceMatch3,
		if FFlagSocialCarouselInGameTitleMarquee then JoinSheetUserIdRef else nil,
		FFlagSocialCarouselBuildPresence and UseBuildCardModuleResult,
		if FFlagShowRequestsInCarouselForAllUsers then IsTileTypeMatch else nil,
		if FFlagShowRequestsInCarouselForAllUsers then UseResult else nil,
		if FFlagShowRequestsInCarouselForAllUsers then UseNavigationResult else nil,
		UseMemoResult1, UseDispatchResult, UserPressedFunction, IsSurfaceMatch,
		p1.index, IsSurfaceMatch1, SubjectPresence,
		if FFlagMobileGameJoinCardVideo then UseSocialCarouselContextModuleResult.isJoinCardVideoEnabled else nil,
		if FFlagMobileGameJoinCardVideo then UseSocialCarouselContextModuleResult.videoPlaybackContext else nil,
		if FFlagCoplayHistoryGameJoinCard then Enabled else nil,
		if FFlagCoplayHistoryGameJoinCard then MostFrequentUniverseId else nil
	})
	local UseResult2 = if FFlagSocialCarouselInGamePlayIcon then ReactModule.useCallback(function()
		-- upvalues: UseResult1 (copy), TileClickTargets (upval)
		UseResult1(nil, TileClickTargets.AVATAR)
	end, { UseResult1 }) else UseResult1
	local UseResult3 = if FFlagSocialCarouselInGamePlayIcon then ReactModule.useCallback(function()
		-- upvalues: UseResult1 (copy), TileClickTargets (upval)
		UseResult1(nil, TileClickTargets.TILE_TEXT)
	end, { UseResult1 }) else nil
	local UseResult4 = if FFlagSocialCarouselInGamePlayIcon then ReactModule.useCallback(function()
		-- upvalues: UseResult1 (copy), TileClickTargets (upval)
		UseResult1(nil, TileClickTargets.PLAY_ICON)
	end, { UseResult1 }) else nil
	local UseMemoResult4 = ReactModule.useMemo(function()
		-- upvalues: FFlagShowRequestsInCarouselForAllUsers (upval), IsTileTypeMatch (ref), UseLocalizationResult (copy), p1 (copy), Tile (upval), PresenceTypes (upval), FFlagCoplayHistoryGameJoinCard (upval), Enabled (ref)
		return if FFlagShowRequestsInCarouselForAllUsers and IsTileTypeMatch then UseLocalizationResult.friendRequestLabel elseif p1.item.tileType == Tile.Recommendation then UseLocalizationResult.suggestedLabel elseif p1.item.presence and p1.item.presence.userPresenceType == PresenceTypes.InGame then p1.item.presence.lastLocation elseif FFlagCoplayHistoryGameJoinCard and Enabled then UseLocalizationResult.playedWithLabel else nil
	end, {
		p1.item, IsTileTypeMatch, UseLocalizationResult.friendRequestLabel,
		UseLocalizationResult.suggestedLabel,
		if FFlagCoplayHistoryGameJoinCard then Enabled else nil,
		if FFlagCoplayHistoryGameJoinCard then UseLocalizationResult.playedWithLabel else nil
	})
	local ContextualInfo = if FFlagSocialCarouselBuildPresence and UseBuildCardModuleResult.isInBuild then UseBuildCardModuleResult.contextualInfo else nil
	local UseStateResult2_1 = nil
	local UseStateResult1
	UseStateResult1, UseStateResult2_1 = ReactModule.useState(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseResult5 = ReactModule.useCallback(function()
		-- upvalues: FFlagShowRequestsInCarouselForAllUsers (upval), UseResult (ref), FFlagEnableSplitPane (upval), UseNavigationResult (copy), AppPage (upval), p1 (copy), Enums1 (upval), UserPressedFunction (copy), UseMemoResult1 (copy)
		if FFlagShowRequestsInCarouselForAllUsers and UseResult then
			UseResult()
		else
			(if FFlagEnableSplitPane then UseNavigationResult.push else UseNavigationResult.navigate)(AppPage.ProfilePlatform, {
				detail = p1.item.id,
				extraProps = { source = Enums1.Sources.HomePageFriendsCarousel }
			})
		end
		UserPressedFunction(UseMemoResult1, { absolutePosition = p1.index })
	end, {
		p1.item, p1.index,
		if FFlagShowRequestsInCarouselForAllUsers then UseResult else nil,
		if FFlagShowRequestsInCarouselForAllUsers then nil else UseNavigationResult.navigate,
		if FFlagShowRequestsInCarouselForAllUsers then nil else UseNavigationResult.push,
		UserPressedFunction, UseMemoResult1
	})
	local UseMemoResult5 = ReactModule.useMemo(function()
		-- upvalues: UseResult5 (copy), FocusNavigationEventNameEnum (upval)
		return {
			{
				onActivated = UseResult5,
				focusEventName = FocusNavigationEventNameEnum.ViewProfile
			},
			{ onActivated = function() end }
		}
	end, { UseResult5 })
	local UseResult6 = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult1 (copy), UseStateResult2_1 (ref)
		UseRefResult1.current = Current
		
		if UseStateResult2_1 then
			UseStateResult2_1(Current)
		end
	end, { UseStateResult2_1 })
	ReactModule.useEffect(function()
		-- upvalues: UseSocialCarouselContextModuleResult (copy), UseRefResult (copy), p1 (copy)
		if UseSocialCarouselContextModuleResult.unifiedLogging then
			UseSocialCarouselContextModuleResult.unifiedLogging.tagTileForImpressions(UseRefResult, p1.index)
		end
	end, { p1.index })
	ReactModule.useEffect(function()
		-- upvalues: UseSocialCarouselContextModuleResult (copy), ConstantsModule (upval), FFlagSocialCarouselEnableUserSeenEventsModule (upval), FFlagShowRequestsInCarouselForAllUsers (upval), UserSeenFunction (copy), p1 (copy)
		UseSocialCarouselContextModuleResult.onSuccessfulRender(ConstantsModule.ANALYTICS.UI_LOADING_EVENTS.CAROUSEL_FRIEND)
		
		if FFlagSocialCarouselEnableUserSeenEventsModule and not FFlagShowRequestsInCarouselForAllUsers then
			UserSeenFunction(p1.item, { absolutePosition = p1.index })
		end
	end, {})
	local UseRefResult2 = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: FFlagShowRequestsInCarouselForAllUsers (upval), FFlagSocialCarouselEnableUserSeenEventsModule (upval), IsTileTypeMatch (ref), Enabled1 (copy), UseRefResult2 (copy), p1 (copy), UserSeenFunction (copy), UseMemoResult1 (copy)
		if FFlagShowRequestsInCarouselForAllUsers and FFlagSocialCarouselEnableUserSeenEventsModule and (not IsTileTypeMatch or Enabled1) and UseRefResult2.current ~= p1.item.id then
			UseRefResult2.current = p1.item.id
			UserSeenFunction(UseMemoResult1, { absolutePosition = p1.index })
		end
	end, {
		UseMemoResult1, IsTileTypeMatch, Enabled1, UserSeenFunction, p1.item.id,
		p1.index
	})
	
	if FFlagShowRequestsInCarouselForAllUsers then
		ReactModule.useEffect(function()
			-- upvalues: p1 (copy), UseMemoResult1 (copy)
			if p1.onTileContentChanged then
				p1.onTileContentChanged(p1.item.id, p1.index, UseMemoResult1)
			end
		end, {
			p1.item.id,
			p1.index,
			UseMemoResult1,
			p1.onTileContentChanged
		})
	else
		ReactModule.useEffect(function()
			-- upvalues: p1 (copy)
			if p1.onTileContentChanged then
				p1.onTileContentChanged(p1.item.id, p1.index)
			end
		end, { p1.item.id, p1.index })
	end
	local Id = p1.item.id
	local UseResult7 = ReactModule.useCallback(function()
		-- upvalues: SetOpenGameJoinCardUserIdFunction (copy), Id (copy), UseStateResult2 (ref)
		if SetOpenGameJoinCardUserIdFunction then
			SetOpenGameJoinCardUserIdFunction(function(Id1)
				-- upvalues: Id (upval)
				return if Id1 == Id then nil else Id1
			end)
			
			return
		end
		if UseStateResult2 then
			UseStateResult2(false)
		end
	end, { Id, SetOpenGameJoinCardUserIdFunction })
	local UseGameJoinCardNavigationResult = UseGameJoinCardNavigationFunction(if FFlagConsoleOpenGameJoinCard and IsConsoleCard then nil elseif FFlagDesktopGameJoinCardGamepadSupport and not IsConsoleCard then nil else UseStateResult1, IsConsoleCard and not FFlagConsoleOpenGameJoinCard, UseRefResult)
	local Presence = p1.item.presence
	local IsUserPresenceTypeMatch1: boolean = Presence and Presence.userPresenceType == PresenceTypes.InGame
	local HasSubjectPresence: boolean = if UseStateResult then if IsUserPresenceTypeMatch1 then SubjectPresence ~= nil else FFlagCoplayHistoryGameJoinCard and (Enabled and SubjectPresence ~= nil) else UseGameJoinCardNavigationResult and (if IsUserPresenceTypeMatch1 then SubjectPresence ~= nil else FFlagCoplayHistoryGameJoinCard and (Enabled and SubjectPresence ~= nil))
	local HasSubjectPresence1: boolean = IsUserPresenceTypeMatch1 and (IsConsoleCard and HasSubjectPresence)
	local IsUserPresenceTypeMatch11: boolean = if FFlagCoplayHistoryGameJoinCard then HasSubjectPresence and IsUserPresenceTypeMatch1 else HasSubjectPresence
	ReactModule.useEffect(function()
		-- upvalues: IsUserPresenceTypeMatch11 (copy), IXPService (upval), SocialViewFriendSortInGameFriendsLayer (upval)
		if IsUserPresenceTypeMatch11 then
			IXPService:LogFlagLinkedUserLayerExposure(SocialViewFriendSortInGameFriendsLayer)
		end
	end, { IsUserPresenceTypeMatch11 })
	
	return ReactModule.createElement(View, {
		BackgroundTransparency = 1,
		Size = p1.itemSize,
		LayoutOrder = p1.index,
		ref = UseRefResult,
		stateLayer = {
			affordance = FoundationModule.Enums.StateLayerAffordance.None
		}
	}, {
		UserTile = ReactModule.createElement(UserTileModule, CryoModule.Dictionary.join(p1, {
			item = if FFlagShowRequestsInCarouselForAllUsers then UseMemoResult else nil,
			itemSize = UDim2.fromScale(1, 1),
			onActivated = UseResult2,
			name = if p1.item.tileType == Tile.Recommendation then PlatformName else CombinedName,
			contextualText = UseMemoResult4,
			overlayIcon = if FFlagShowRequestsInCarouselForAllUsers and IsTileTypeMatch then FoundationModule.Enums.IconName.PersonPlus else nil,
			contextualInfo = if FFlagSocialCarouselBuildPresence and ContextualInfo then ContextualInfo.text else nil,
			contextualInfoIcon = if FFlagSocialCarouselBuildPresence and ContextualInfo then ContextualInfo.icon else nil,
			tileRef = UseRefResult,
			titleIcon = if p1.item.tileType == Tile.Recommendation then SocialCarouselVendorImagePath else nil,
			isRobloxSubscriber = if FFlagSocialCarouselShowPlusBadgeModule then UseIsRobloxSubscriberResult else nil,
			showPlayIcon = if FFlagSocialCarouselInGamePlayIcon then IsUserPresenceTypeMatch else nil,
			onPlayIconActivated = if FFlagSocialCarouselInGamePlayIcon and IsUserPresenceTypeMatch then UseResult4 else nil,
			onTextActivated = if FFlagSocialCarouselInGamePlayIcon and IsUserPresenceTypeMatch then UseResult3 else nil
		})),
		GameJoinCardPopover = if FFlagSocialCarouselBuildPresence and UseBuildCardModuleResult.isInBuild then nil elseif SubjectPresence and Presence then ReactModule.createElement(DesktopGameJoinCardContainer, {
			layoutOrder = 1,
			playerName = CombinedName or "",
			platformName = PlatformName or "",
			platformProfileId = PlatformProfileId,
			universeId = if FFlagCoplayHistoryGameJoinCard and (HasSubjectPresence and MostFrequentUniverseId ~= nil) then MostFrequentUniverseId else tostring(Presence.universeId),
			experienceName = Presence.lastLocation,
			userId = p1.item.id,
			presence = Presence,
			anchorRef = UseRefResult,
			isOpen = HasSubjectPresence == true,
			onClose = UseResult7,
			homepageCarouselAbsolutePosition = p1.index,
			showGamepadJoinFocus = HasSubjectPresence1 == true,
			onCardGuiObjectChanged = UseResult6,
			isFocused = UseGameJoinCardNavigationResult,
			isConsole = IsConsoleCard,
			experienceUtilities = if FFlagSocialCarouselInGamePlayIcon then UseJoinUserInExperienceResult else nil,
			isCoplayInviteCard = if FFlagCoplayHistoryGameJoinCard then HasSubjectPresence == true and Enabled == true else nil
		}) else nil,
		BuildJoinCardPopover = if FFlagSocialCarouselBuildPresence then UseBuildCardModuleResult.popover else nil,
		TileEventHandlers = ReactModule.createElement(UserTileEventHandlers, {
			tileRef = UseRefResult,
			buttons = if IsDirectionalInput then UseMemoResult5 else nil,
			onTileActivated = function() end
		}),
		CardEventHandlers = if IsDirectionalInput and UseStateResult1 then ReactModule.createElement(UserTileEventHandlers, {
			tileRef = UseRefResult1,
			buttons = UseMemoResult5,
			onTileActivated = function() end
		}) else nil
	})
end