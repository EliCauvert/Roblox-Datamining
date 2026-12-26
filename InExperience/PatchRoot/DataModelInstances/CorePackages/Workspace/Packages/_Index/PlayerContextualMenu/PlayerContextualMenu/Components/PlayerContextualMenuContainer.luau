-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 18.5ms ]]

local HttpService = game:GetService("HttpService")
local PlayerContextualMenu = script:FindFirstAncestor("PlayerContextualMenu")
local Parent = PlayerContextualMenu.Parent
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local UserProfilesModule = require(Parent.UserProfiles)
local Url = require(Parent.Http).Url
local RoactRodux = require(Parent.RoactUtils).Hooks.RoactRodux
local RobloxAppHooksModule = require(Parent.RobloxAppHooks)
local RobloxAppEnumsModule = require(Parent.RobloxAppEnums)
local AppPage = RobloxAppEnumsModule.AppPage
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local ToastRoduxModule = require(Parent.ToastRodux)
local DiscoveryAnalyticsModule = require(Parent.DiscoveryAnalytics)
local NavigationModule = require(Parent.Navigation)
local GetCurrentRouteStateFunction = NavigationModule.getCurrentRouteState
local ExperienceService = require(Parent.ExperienceService).ExperienceService
local AppSessionService = require(Parent.RoactServiceTags).AppSessionService
local RobloxAppSessionizationModule = require(Parent.RobloxAppSessionization)
local DashModule = require(Parent.Dash)
local SetGamePlaySessionFunction = RobloxAppSessionizationModule.SetGamePlaySession
local SessionType = RobloxAppSessionizationModule.SessionType
local NewResult = require(Parent.Loggers).Logger:new(script.Name)
local SharedFlagsModule = require(Parent.SharedFlags)
local GetFFlagAppChatPCMFixBlockingFunction = SharedFlagsModule.getFFlagAppChatPCMFixBlocking
local FFlagSocialPlayIarcRatingLogo = SharedFlagsModule.FFlagSocialPlayIarcRatingLogo
local FFlagExperienceGuidelinesRatingDisplayStoreModule = require(Parent.DataHydration.FFlagExperienceGuidelinesRatingDisplayStore)
local RecommendationContextType = require(Parent.FriendsRodux).config({ keyPath = "PlayerContextualMenu.Friends" }).Enums.RecommendationContextType
local SocialCommonModule = require(Parent.SocialCommon)
local UseRecommendationContextualInfoDisplayFunction = SocialCommonModule.Hooks.useRecommendationContextualInfoDisplay
local UseGetFullRatingIcon = if FFlagSocialPlayIarcRatingLogo and FFlagExperienceGuidelinesRatingDisplayStoreModule then SocialCommonModule.Hooks.useGetFullRatingIcon else nil
local _ = require(script.Parent.Types)
local GetPresenceIconModule = require(script.Parent.getPresenceIcon)
local GetPresenceTextModule = require(script.Parent.getPresenceText)
local UIBloxModule = require(Parent.UIBlox)
local Images = UIBloxModule.App.ImageSet.Images
local Button = UIBloxModule.App.Button.Button
local ButtonType = UIBloxModule.App.Button.Enum.ButtonType
local UseDesignTokensFunction = require(Parent.Style).useDesignTokens
local AnalyticsModule = require(PlayerContextualMenu.Analytics)
local SetupFireEventFunction = AnalyticsModule.setupFireEvent
local EventNames = AnalyticsModule.EventNames
local AnalyticsService = AnalyticsModule.AnalyticsService
local BlockingModule = require(PlayerContextualMenu.Http.Blocking)
local PlayerContextualMenuComponentModule = require(PlayerContextualMenu.Components.PlayerContextualMenuComponent)
local UseHttpRequestModule = require(script.Parent.HttpRequest.useHttpRequest)
local _ = require(Parent.FriendsNetworking).Enums
local GetResult = require(Parent.DataHydration).Friends.FriendsStore.get()
local FFlagUserProfileConsoleUseNewReportFlowModule = require(PlayerContextualMenu.Flags.FFlagUserProfileConsoleUseNewReportFlow)
local CloseCentralOverlayFunction = nil
local AbuseVectorModule = nil
local Callback = nil

if FFlagUserProfileConsoleUseNewReportFlowModule then
	CloseCentralOverlayFunction = require(Parent.CentralOverlay).Thunks.CloseCentralOverlay
	AbuseVectorModule = require(Parent.GenericAbuseReporting.AbuseVector)
	Callback = require(Parent.GenericAbuseReporting.OpenDynamicAbuseReport)
end
local PlayerContextualMenuVendorImagePath = game:DefineFastString("PlayerContextualMenuVendorImagePath", "rbxasset://textures/ui/Shell/Icons/PlatformLogo.png")
local FFlagUserBlockingApiPlayerContextMenuEnabledModule = require(PlayerContextualMenu.Flags.FFlagUserBlockingApiPlayerContextMenuEnabled)
local FFlagSkipBlockModal = require(Parent.SharedFlags).FFlagSkipBlockModal
local PlatformFriendsService = if game:GetEngineFeature("PlatformFriendsService") and game:GetEngineFeature("PlatformFriendsProfile") then game:GetService("PlatformFriendsService") else nil

local function NO_OPT_CALLBACK() end

local function launchGameWithAnalytics(Callback: (any, any) -> (), PageName, FriendId, SubjectPresence, UseRoactServiceResult)
	-- upvalues: SetGamePlaySessionFunction (copy), SessionType (copy), EventNames (copy), HttpService (copy), DiscoveryAnalyticsModule (copy), AnalyticsService (copy), ExperienceService (copy)
	SetGamePlaySessionFunction(UseRoactServiceResult, SessionType.StructuralIdentifier.GamePlayFromFriendsList, true)
	Callback(EventNames.JoinExperience, { profileUserId = FriendId })
	local Guid = HttpService:GenerateGUID(false)
	DiscoveryAnalyticsModule.Events.gamePlayIntent(AnalyticsService.EventStream, DiscoveryAnalyticsModule.Constants.Context.PlayerContextualMenu, {
		friendId = FriendId,
		pageName = PageName,
		placeId = if SubjectPresence then SubjectPresence.locationPlaceId else nil,
		rootPlaceId = if SubjectPresence then SubjectPresence.locationRootPlaceId else nil,
		joinAttemptId = Guid
	})
	ExperienceService:LaunchExperience({ userId = FriendId, joinAttemptId = Guid }, "PlayerContextualMenu")
end

local Config = { enableExperienceCTAs = true, width = UDim.new(0, 400) }
local Config1 = {
	AcceptConnection = "Feature.Friends.Action.AcceptFriend",
	AddConnection = "Feature.Profile.Label.AddFriend",
	IgnoreConnectionRequest = "Feature.AddFriends.Action.IgnoreFriendRequest",
	RemoveConnection = "Feature.Friends.Action.Unfriend",
	Block = "Feature.Friends.Action.Block",
	Unblock = "Feature.Friends.Action.Unblock",
	Chat = "CommonUI.Features.Label.Chat",
	Join = "Feature.Chat.Drawer.Join",
	PendingRequest = "Feature.Friends.Action.PendingRequest",
	Report = "Feature.Catalog.Action.Report",
	ViewDetails = "Feature.Profile.Label.ViewDetails",
	ViewPlatformProfile = "Feature.Friends.Action.ViewPlatformProfile",
	ConnectionAdded = "Feature.Friends.Action.FriendAdded",
	ConnectionRequestSent = "Feature.Friends.Action.FriendRequestSent",
	ConnectionRemoved = "Feature.Friends.Action.FriendRemoved",
	FriendRequestIgnored = "Feature.AddFriends.Action.RequestIgnored",
	SomethingIsWrong = "Feature.Toast.NetworkingError.SomethingIsWrong",
	UserBlocked = "Feature.Profile.Action.UserBlocked"
}

return function(p1)
	-- upvalues: CryoModule (copy), Config (copy), RoactRodux (copy), RobloxAppHooksModule (copy), NavigationModule (copy), AppSessionService (copy), FFlagSocialPlayIarcRatingLogo (copy), UseLocalizationFunction (copy), Config1 (copy), ToastRoduxModule (copy), ReactModule (copy), SetupFireEventFunction (copy), AnalyticsService (copy), UseHttpRequestModule (copy), Url (copy), GetFFlagAppChatPCMFixBlockingFunction (copy), FFlagUserBlockingApiPlayerContextMenuEnabledModule (copy), BlockingModule (copy), NewResult (copy), UseDesignTokensFunction (copy), UserProfilesModule (copy), PlatformFriendsService (copy), RecommendationContextType (copy), GetPresenceIconModule (copy), GetPresenceTextModule (copy), UseRecommendationContextualInfoDisplayFunction (copy), RobloxAppEnumsModule (copy), UseGetFullRatingIcon (copy), EventNames (copy), SetGamePlaySessionFunction (copy), SessionType (copy), DiscoveryAnalyticsModule (copy), GetCurrentRouteStateFunction (copy), AppPage (copy), Button (copy), ButtonType (copy), launchGameWithAnalytics (copy), FFlagUserProfileConsoleUseNewReportFlowModule (copy), Callback (ref), AbuseVectorModule (ref), CloseCentralOverlayFunction (ref), FFlagSkipBlockModal (copy), GetResult (copy), Images (copy), PlayerContextualMenuVendorImagePath (copy), NO_OPT_CALLBACK (copy), DashModule (copy), PlayerContextualMenuComponentModule (copy)
	local UnionResult = CryoModule.Dictionary.union(Config, p1)
	local UseDispatchResult = RoactRodux.useDispatch()
	local UseLocalUserIdResult = RobloxAppHooksModule.useLocalUserId()
	local UseNavigationResult = NavigationModule.useNavigation()
	local UseRoactServiceResult = RobloxAppHooksModule.useRoactService(AppSessionService)
	local UseDeviceTypeResult = if FFlagSocialPlayIarcRatingLogo then RobloxAppHooksModule.useDeviceType() else nil
	local UseLocalizationResult = UseLocalizationFunction(Config1)
	local Data = {
		isLocalized = true,
		toastMessage = UseLocalizationResult.SomethingIsWrong,
		toastType = ToastRoduxModule.Enums.ToastType.NetworkingError
	}
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: SetupFireEventFunction (upval), AnalyticsService (upval), UseLocalUserIdResult (copy)
		return SetupFireEventFunction({
			analytics = AnalyticsService,
			infoForAllEvents = { uid = UseLocalUserIdResult }
		})
	end, { UseLocalUserIdResult })
	local UseHttpRequestModuleResult = UseHttpRequestModule()
	local UseStateResult, UseStateResult2 = ReactModule.useState({ status = "NotStarted", isPlayable = false })
	ReactModule.useEffect(function()
		-- upvalues: UnionResult (copy), UseStateResult2 (copy), UseHttpRequestModuleResult (copy), Url (upval)
		if UnionResult.subjectPresence and UnionResult.subjectPresence.locationUniverseId then
			UseStateResult2({ status = "Fetching", isPlayable = false })
			UseHttpRequestModuleResult(Url.GAME_URL .. "v1/games/multiget-playability-status?universeIds=" .. UnionResult.subjectPresence.locationUniverseId, "GET"):andThen(function(Result)
				-- upvalues: UseStateResult2 (upval)
				if Result.responseBody and Result.responseBody[1] then
					UseStateResult2({
						status = "Finished",
						isPlayable = Result.responseBody[1].isPlayable
					})
				end
			end):catch(function(_)
				-- upvalues: UseStateResult2 (upval)
				UseStateResult2({ status = "Failed", isPlayable = false })
			end)
		end
	end, { (tostring(UnionResult.subjectPresence)) })
	local UseSelectorResult = nil
	
	if GetFFlagAppChatPCMFixBlockingFunction() then
		UseSelectorResult = RoactRodux.useSelector(function(p2): boolean
			-- upvalues: FFlagUserBlockingApiPlayerContextMenuEnabledModule (upval), UnionResult (copy)
			return (if FFlagUserBlockingApiPlayerContextMenuEnabledModule then p2.PlayerContextualMenu.UserBlocking.isBlockedByMe else p2.PlayerContextualMenu.IsBlockedByMe)[UnionResult.subjectUserId] == nil
		end)
		ReactModule.useEffect(function()
			-- upvalues: UseSelectorResult (ref), UseDispatchResult (copy), BlockingModule (upval), UnionResult (copy), NewResult (upval)
			if UseSelectorResult then
				UseDispatchResult(BlockingModule.IsBlockedById.API({ userId = UnionResult.subjectUserId })):andThen(function() end):catch(function()
					-- upvalues: NewResult (upval)
					NewResult:warning("Failed to check if subject user is blocked")
				end)
			end
		end, {
			UseSelectorResult,
			UseDispatchResult,
			UnionResult.subjectUserId
		})
	end
	local UseDesignTokensResult = UseDesignTokensFunction(function(p2)
		return {
			iconEmphasis = p2.Color.Content.Emphasis,
			onlinePresence = p2.Color.System.Success,
			joinEventButtonHeight = p2.Size.Size_1200
		}
	end)
	local UseUserProfilesFetchResult = UserProfilesModule.Hooks.useUserProfilesFetch({
		userIds = { UnionResult.subjectUserId },
		query = UserProfilesModule.Queries.userProfilesDisplayUserPlatformNamesByUserIds
	})
	local UsernameFromId = ""
	local ContactName = ""
	local PlatformNameFromId = ""
	local PlatformProfileIdFromId = ""
	
	if UseUserProfilesFetchResult.data then
		UsernameFromId = UserProfilesModule.Selectors.getUsernameFromId(UseUserProfilesFetchResult.data, UnionResult.subjectUserId)
		ContactName = UserProfilesModule.Selectors.getDisplayNameFromId(UseUserProfilesFetchResult.data, UnionResult.subjectUserId)
		PlatformNameFromId = UserProfilesModule.Selectors.getPlatformNameFromId(UseUserProfilesFetchResult.data, UnionResult.subjectUserId)
		
		if PlatformFriendsService then
			PlatformProfileIdFromId = UserProfilesModule.Selectors.getPlatformProfileIdFromId(UseUserProfilesFetchResult.data, UnionResult.subjectUserId)
		end
	end
	local IsNotPlatformNameFromIdMatch: boolean = if PlatformNameFromId then PlatformNameFromId ~= "" else false
	
	if UnionResult.recommendationContext == RecommendationContextType.Contacts then
		ContactName = UnionResult.contactName or ""
	end
	local PresenceIconModule, PresenceIconModule2 = GetPresenceIconModule(UnionResult.subjectPresence, UseDesignTokensResult)
	
	if UnionResult.robloxFriendshipStatus ~= Enum.FriendStatus.Friend then
		PresenceIconModule = nil
		PresenceIconModule2 = nil
	end
	local PresenceTextModule = if UnionResult.robloxFriendshipStatus == Enum.FriendStatus.Friend then GetPresenceTextModule(UnionResult.subjectPresence) else nil
	
	if UnionResult.recommendationContext then
		local UseRecommendationContextualInfoDisplayResult = UseRecommendationContextualInfoDisplayFunction({
			contextType = UnionResult.recommendationContext,
			mutualFriendsCount = UnionResult.mutualFriendsCount
		})
		PresenceTextModule = UseRecommendationContextualInfoDisplayResult.text
		PresenceIconModule = UseRecommendationContextualInfoDisplayResult.icon
	end
	local IarcRatingIcon = nil
	local IarcRatingIconAspectRatio = nil
	
	if FFlagSocialPlayIarcRatingLogo then
		local IsUseDeviceTypeResultMatch = UseDeviceTypeResult == RobloxAppEnumsModule.DeviceType.Console
		local IsInGame: boolean = UnionResult.subjectPresence ~= nil and UnionResult.subjectPresence.status == "InGame"
		
		if UseGetFullRatingIcon ~= nil then
			IarcRatingIcon, IarcRatingIconAspectRatio = UseGetFullRatingIcon(if IsUseDeviceTypeResultMatch and IsInGame and UnionResult.subjectPresence then UnionResult.subjectPresence.locationUniverseId else nil)
		end
		if not IsUseDeviceTypeResultMatch or not IsInGame then
			IarcRatingIcon = nil
			IarcRatingIconAspectRatio = nil
		end
	end
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseMemoResult (copy), EventNames (upval), UnionResult (copy), UseDispatchResult (copy), UseRoactServiceResult (copy), SetGamePlaySessionFunction (upval), SessionType (upval), DiscoveryAnalyticsModule (upval), AnalyticsService (upval), GetCurrentRouteStateFunction (upval), UseNavigationResult (copy), AppPage (upval)
		UseMemoResult(EventNames.ViewExperienceDetails, { profileUserId = UnionResult.subjectUserId })
		UseDispatchResult(UnionResult.closeCentralOverlayThunk())
		
		if UnionResult.subjectPresence and UnionResult.subjectPresence.locationUniverseId then
			local Text = tostring(UnionResult.subjectPresence.locationUniverseId)
			
			if UseRoactServiceResult then
				SetGamePlaySessionFunction(UseRoactServiceResult, SessionType.StructuralIdentifier.GameDetailSource, false)
			end
			DiscoveryAnalyticsModule.Events.gameDetailReferral(AnalyticsService.EventStream, DiscoveryAnalyticsModule.Constants.Context.PlayerContextualMenu, {
				pg = GetCurrentRouteStateFunction(UseNavigationResult).routeName,
				universeId = Text,
				pid = UnionResult.subjectPresence.locationPlaceId,
				friendId = UnionResult.subjectUserId
			})
			UseNavigationResult.navigate(AppPage.ExperienceDetail, { detail = Text })
		end
	end, {
		UseMemoResult, UnionResult.subjectUserId, UnionResult.closeCentralOverlayThunk,
		UnionResult.subjectPresence, UseNavigationResult, UseRoactServiceResult
	})
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: UnionResult (copy), UseStateResult (copy), ReactModule (upval), Button (upval), ButtonType (upval), UseResult (copy), UseDesignTokensResult (copy), UseLocalizationResult (copy)
		if UnionResult.enableExperienceCTAs then
			local IsInGame: boolean = if UnionResult.subjectPresence then UnionResult.subjectPresence.status == "InGame" else false
			
			return if IsInGame and not UseStateResult.isPlayable then function()
				-- upvalues: ReactModule (upval), Button (upval), ButtonType (upval), UseResult (upval), UseDesignTokensResult (upval), UseLocalizationResult (upval)
				return ReactModule.createElement(Button, {
					isLoading = false,
					layoutOrder = 100,
					buttonType = ButtonType.PrimarySystem,
					onActivated = UseResult,
					size = UDim2.new(1, 0, 0, UseDesignTokensResult.joinEventButtonHeight),
					text = UseLocalizationResult.ViewDetails
				})
			end else nil
		else
			return function()
				-- upvalues: ReactModule (upval)
				return ReactModule.createElement("Folder")
			end
		end
	end, {
		UseStateResult,
		tostring(UnionResult.subjectPresence),
		UnionResult.enableExperienceCTAs
	})
	local Join = if UnionResult.robloxFriendshipStatus == Enum.FriendStatus.Friend and UnionResult.subjectPresence and UnionResult.subjectPresence.status == "InGame" then UseLocalizationResult.Join else nil
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: launchGameWithAnalytics (upval), UseMemoResult (copy), GetCurrentRouteStateFunction (upval), UseNavigationResult (copy), UnionResult (copy), UseRoactServiceResult (copy)
		launchGameWithAnalytics(UseMemoResult, GetCurrentRouteStateFunction(UseNavigationResult).routeName, UnionResult.subjectUserId, UnionResult.subjectPresence, UseRoactServiceResult)
	end, {
		UseMemoResult,
		UseNavigationResult,
		UnionResult.subjectUserId,
		UnionResult.subjectPresence,
		UseRoactServiceResult
	})
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseMemoResult (copy), EventNames (upval), UnionResult (copy), UseDispatchResult (copy), FFlagUserProfileConsoleUseNewReportFlowModule (upval), Callback (upval), AbuseVectorModule (upval), CloseCentralOverlayFunction (upval), UseNavigationResult (copy), AppPage (upval)
		UseMemoResult(EventNames.ReportPlayer, { profileUserId = UnionResult.subjectUserId })
		
		if UnionResult.onReportActivated then
			UnionResult.onReportActivated()
			
			return
		end
		UseDispatchResult(UnionResult.closeCentralOverlayThunk())
		
		if FFlagUserProfileConsoleUseNewReportFlowModule then
			UseDispatchResult(Callback({
				abuseVector = AbuseVectorModule.UserProfile,
				targetId = UnionResult.subjectUserId,
				onClose = function()
					-- upvalues: UseDispatchResult (upval), CloseCentralOverlayFunction (upval)
					UseDispatchResult(CloseCentralOverlayFunction())
				end
			}))
		else
			UseNavigationResult.navigate(AppPage.ReportScreen, {
				reportData = {
					reportAbuseVector = "user",
					context = "profile",
					platform = "console",
					assetId = UnionResult.subjectUserId
				}
			})
		end
	end, {
		UseDispatchResult,
		UseNavigationResult,
		UnionResult.subjectUserId,
		UnionResult.closeCentralOverlayThunk,
		UnionResult.onReportActivated
	})
	local UseResult3 = if PlatformFriendsService then ReactModule.useCallback(function()
		-- upvalues: UseMemoResult (copy), EventNames (upval), UnionResult (copy), PlatformFriendsService (upval), PlatformProfileIdFromId (ref)
		UseMemoResult(EventNames.ViewPlatformProfile, { profileUserId = UnionResult.subjectUserId })
		PlatformFriendsService:ShowProfile(PlatformProfileIdFromId)
	end, {
		PlatformProfileIdFromId,
		UseDispatchResult,
		UseNavigationResult,
		UnionResult.subjectUserId,
		UnionResult.closeCentralOverlayThunk
	}) else nil
	local UseResult4 = ReactModule.useCallback(function()
		-- upvalues: UseMemoResult (copy), EventNames (upval), UnionResult (copy), FFlagSkipBlockModal (upval), UseDispatchResult (copy), UseNavigationResult (copy), AppPage (upval), ToastRoduxModule (upval), UseLocalizationResult (copy), BlockingModule (upval), UseLocalUserIdResult (copy), Data (copy)
		UseMemoResult(EventNames.BlockPlayer, { profileUserId = UnionResult.subjectUserId })
		
		if FFlagSkipBlockModal and UnionResult.skipBlockModal then
			UseDispatchResult(BlockingModule.BlockUserById.API({
				userId = UnionResult.subjectUserId,
				currentUserId = UseLocalUserIdResult
			})):andThen(function()
				-- upvalues: UseDispatchResult (upval), ToastRoduxModule (upval), UseLocalizationResult (upval), UnionResult (upval)
				UseDispatchResult(ToastRoduxModule.Actions.SetCurrentToastMessage({
					isLocalized = true,
					toastMessage = UseLocalizationResult.UserBlocked,
					toastType = ToastRoduxModule.Enums.ToastType.SuccessConfirmation
				}))
				UseDispatchResult(UnionResult.closeCentralOverlayThunk())
			end):catch(function(_)
				-- upvalues: UseDispatchResult (upval), ToastRoduxModule (upval), Data (upval)
				UseDispatchResult(ToastRoduxModule.Actions.SetCurrentToastMessage(Data))
			end)
			
			return
		end
		if UnionResult.onBlockActivated then
			UnionResult.onBlockActivated()
		else
			UseDispatchResult(UnionResult.closeCentralOverlayThunk())
			UseNavigationResult.push(AppPage.BlockingModal, {
				navProps = {
					userId = UnionResult.subjectUserId,
					onBlockSuccess = function()
						-- upvalues: UseDispatchResult (upval), ToastRoduxModule (upval), UseLocalizationResult (upval)
						UseDispatchResult(ToastRoduxModule.Actions.SetCurrentToastMessage({
							isLocalized = true,
							toastMessage = UseLocalizationResult.UserBlocked,
							toastType = ToastRoduxModule.Enums.ToastType.SuccessConfirmation
						}))
					end
				}
			})
		end
	end, {
		UseLocalizationResult, UseLocalUserIdResult, UseDispatchResult,
		UnionResult.closeCentralOverlayThunk, UnionResult.subjectUserId,
		UnionResult.onBlockActivated,
		if FFlagSkipBlockModal then UnionResult.skipBlockModal else nil
	})
	local UseResult5 = ReactModule.useCallback(function()
		-- upvalues: UseDispatchResult (copy), BlockingModule (upval), UnionResult (copy), UseLocalUserIdResult (copy), ToastRoduxModule (upval), Data (copy)
		UseDispatchResult(BlockingModule.UnblockUserById.API({
			userId = UnionResult.subjectUserId,
			currentUserId = UseLocalUserIdResult
		})):andThen(function()
			-- upvalues: UseDispatchResult (upval), UnionResult (upval)
			UseDispatchResult(UnionResult.closeCentralOverlayThunk())
		end):catch(function(_)
			-- upvalues: UseDispatchResult (upval), ToastRoduxModule (upval), Data (upval)
			UseDispatchResult(ToastRoduxModule.Actions.SetCurrentToastMessage(Data))
		end)
	end, {
		UseLocalUserIdResult,
		UseDispatchResult,
		UnionResult.closeCentralOverlayThunk,
		UnionResult.subjectUserId
	})
	local UseResult6 = ReactModule.useCallback(function()
		-- upvalues: UseMemoResult (copy), EventNames (upval), UnionResult (copy), GetResult (upval), UseDispatchResult (copy), ToastRoduxModule (upval), UseLocalizationResult (copy), Data (copy)
		UseMemoResult(EventNames.Unfriend, { profileUserId = UnionResult.subjectUserId })
		GetResult.Unfriend(UnionResult.subjectUserId):andThen(function()
			-- upvalues: UseDispatchResult (upval), ToastRoduxModule (upval), UseLocalizationResult (upval), UnionResult (upval)
			UseDispatchResult(ToastRoduxModule.Actions.SetCurrentToastMessage({
				isLocalized = true,
				toastMessage = UseLocalizationResult.ConnectionRemoved,
				toastType = ToastRoduxModule.Enums.ToastType.SuccessConfirmation
			}))
			UseDispatchResult(UnionResult.closeCentralOverlayThunk())
		end):catch(function()
			-- upvalues: UseDispatchResult (upval), ToastRoduxModule (upval), Data (upval)
			UseDispatchResult(ToastRoduxModule.Actions.SetCurrentToastMessage(Data))
		end)
	end, {
		UseLocalizationResult,
		UseLocalUserIdResult,
		UseDispatchResult,
		UnionResult.subjectUserId,
		UnionResult.closeCentralOverlayThunk
	})
	local UseResult7 = ReactModule.useCallback(function()
		-- upvalues: UseMemoResult (copy), EventNames (upval), UnionResult (copy), RecommendationContextType (upval), GetResult (upval), UseDispatchResult (copy), ToastRoduxModule (upval), UseLocalizationResult (copy), Data (copy)
		UseMemoResult(EventNames.RequestFriendship, { profileUserId = UnionResult.subjectUserId })
		local ContactId = UnionResult.contactId
		local ContactId1 = UnionResult.recommendationContext == RecommendationContextType.Contacts and ContactId;
		(if ContactId1 then GetResult.RequestFriendship(ContactId, UnionResult.friendshipOriginSourceType, { isContact = true }) else GetResult.RequestFriendship(UnionResult.subjectUserId, UnionResult.friendshipOriginSourceType)):andThen(function()
			-- upvalues: UseDispatchResult (upval), ToastRoduxModule (upval), UseLocalizationResult (upval), UnionResult (upval)
			UseDispatchResult(ToastRoduxModule.Actions.SetCurrentToastMessage({
				isLocalized = true,
				toastMessage = UseLocalizationResult.ConnectionRequestSent,
				toastType = ToastRoduxModule.Enums.ToastType.SuccessConfirmation
			}))
			UseDispatchResult(UnionResult.closeCentralOverlayThunk())
		end):catch(function()
			-- upvalues: UseDispatchResult (upval), ToastRoduxModule (upval), Data (upval)
			UseDispatchResult(ToastRoduxModule.Actions.SetCurrentToastMessage(Data))
		end)
	end, {
		UseLocalizationResult, UseLocalUserIdResult, UseDispatchResult,
		UnionResult.closeCentralOverlayThunk, UnionResult.subjectUserId,
		UnionResult.recommendationContext, UnionResult.contactId,
		UnionResult.friendshipOriginSourceType
	})
	local UseResult8 = ReactModule.useCallback(function()
		-- upvalues: UseMemoResult (copy), EventNames (upval), UnionResult (copy), GetResult (upval), UseDispatchResult (copy), ToastRoduxModule (upval), UseLocalizationResult (copy), Data (copy)
		UseMemoResult(EventNames.AcceptFriendRequest, { profileUserId = UnionResult.subjectUserId })
		GetResult.AcceptFriendRequest(UnionResult.subjectUserId):andThen(function()
			-- upvalues: UseDispatchResult (upval), ToastRoduxModule (upval), UseLocalizationResult (upval), UnionResult (upval)
			UseDispatchResult(ToastRoduxModule.Actions.SetCurrentToastMessage({
				isLocalized = true,
				toastMessage = UseLocalizationResult.ConnectionAdded,
				toastType = ToastRoduxModule.Enums.ToastType.SuccessConfirmation
			}))
			UseDispatchResult(UnionResult.closeCentralOverlayThunk())
		end):catch(function()
			-- upvalues: UseDispatchResult (upval), ToastRoduxModule (upval), Data (upval)
			UseDispatchResult(ToastRoduxModule.Actions.SetCurrentToastMessage(Data))
		end)
	end, {
		UseLocalizationResult,
		UseLocalUserIdResult,
		UseDispatchResult,
		UnionResult.closeCentralOverlayThunk,
		UnionResult.subjectUserId
	})
	local UseResult9 = ReactModule.useCallback(function()
		-- upvalues: UseMemoResult (copy), EventNames (upval), UnionResult (copy), GetResult (upval), UseDispatchResult (copy), ToastRoduxModule (upval), UseLocalizationResult (copy), Data (copy)
		UseMemoResult(EventNames.IgnoreFriendRequest, { profileUserId = UnionResult.subjectUserId })
		GetResult.DeclineFriendRequest(UnionResult.subjectUserId):andThen(function()
			-- upvalues: UseDispatchResult (upval), ToastRoduxModule (upval), UseLocalizationResult (upval), UnionResult (upval)
			UseDispatchResult(ToastRoduxModule.Actions.SetCurrentToastMessage({
				isLocalized = true,
				toastMessage = UseLocalizationResult.FriendRequestIgnored,
				toastType = ToastRoduxModule.Enums.ToastType.SuccessConfirmation
			}))
			UseDispatchResult(UnionResult.closeCentralOverlayThunk())
		end):catch(function()
			-- upvalues: UseDispatchResult (upval), ToastRoduxModule (upval), Data (upval)
			UseDispatchResult(ToastRoduxModule.Actions.SetCurrentToastMessage(Data))
		end)
	end, {
		UseLocalizationResult,
		UseLocalUserIdResult,
		UseDispatchResult,
		UnionResult.closeCentralOverlayThunk,
		UnionResult.subjectUserId
	})
	local UseSelectorResult1 = RoactRodux.useSelector(function(p2)
		-- upvalues: FFlagUserBlockingApiPlayerContextMenuEnabledModule (upval), UnionResult (copy)
		return (if FFlagUserBlockingApiPlayerContextMenuEnabledModule then p2.PlayerContextualMenu.UserBlocking.isBlockedByMe else p2.PlayerContextualMenu.IsBlockedByMe)[UnionResult.subjectUserId] or false
	end)
	local UseMemoFunction = ReactModule.useMemo
	
	local function v93()
		-- upvalues: Images (upval), UseLocalizationResult (copy), UseResult2 (copy), PlayerContextualMenuVendorImagePath (upval), UseResult3 (copy), UseResult4 (copy), UseSelectorResult (ref), UseResult5 (copy), UseResult6 (copy), UseResult7 (copy), NO_OPT_CALLBACK (upval), UseResult8 (copy), UseResult9 (copy), UseSelectorResult1 (copy), UnionResult (copy), GetFFlagAppChatPCMFixBlockingFunction (upval), CryoModule (upval), PlatformFriendsService (upval), PlatformProfileIdFromId (ref), DashModule (upval)
		local Data = {
			icon = Images["icons/actions/feedback"],
			text = UseLocalizationResult.Report,
			onActivated = UseResult2
		}
		local Data1 = {
			icon = PlayerContextualMenuVendorImagePath,
			text = UseLocalizationResult.ViewPlatformProfile,
			onActivated = UseResult3
		}
		local Data2 = {
			icon = Images["icons/actions/block"],
			text = UseLocalizationResult.Block,
			onActivated = UseResult4,
			disabled = UseSelectorResult
		}
		local Data3 = {
			icon = Images["icons/actions/block"],
			text = UseLocalizationResult.Unblock,
			onActivated = UseResult5
		}
		local Data4 = {
			icon = Images["icons/actions/friends/friendRemove"],
			text = UseLocalizationResult.RemoveConnection,
			onActivated = UseResult6
		}
		local Data5 = {
			icon = Images["icons/actions/friends/friendAdd"],
			text = UseLocalizationResult.AddConnection,
			onActivated = UseResult7
		}
		local Data6 = {
			icon = Images["icons/actions/friends/friendpending"],
			text = UseLocalizationResult.PendingRequest,
			onActivated = NO_OPT_CALLBACK
		}
		local Data7 = {
			icon = Images["icons/actions/friends/friendpending"],
			text = UseLocalizationResult.AcceptConnection,
			onActivated = UseResult8
		}
		local Data8 = {
			icon = Images["icons/actions/reject"],
			text = UseLocalizationResult.IgnoreConnectionRequest,
			onActivated = UseResult9
		}
		
		local function makeCtas()
			-- upvalues: UseSelectorResult1 (upval), Data3 (copy), Data2 (copy), UnionResult (upval), Data (copy), GetFFlagAppChatPCMFixBlockingFunction (upval), Data4 (copy), Data5 (copy), Data6 (copy), Data7 (copy), Data8 (copy), CryoModule (upval)
			local Data1 = if UseSelectorResult1 then Data3 else Data2
			local List = if UnionResult.robloxFriendshipStatus == Enum.FriendStatus.Friend then {
				Data,
				if GetFFlagAppChatPCMFixBlockingFunction() then Data1 else Data2,
				Data4
			} elseif UnionResult.robloxFriendshipStatus == Enum.FriendStatus.NotFriend then if UnionResult.contactId then { Data5 } else { Data5, Data, Data1 } elseif UnionResult.robloxFriendshipStatus == Enum.FriendStatus.FriendRequestSent then { Data6, Data, Data1 } elseif UnionResult.robloxFriendshipStatus == Enum.FriendStatus.FriendRequestReceived then { Data7, Data8, Data, Data1 } else { Data, Data1 }
			
			if UnionResult.additionalButtons then
				List = CryoModule.List.join(List, UnionResult.additionalButtons)
			end
			return List
		end
		
		if PlatformFriendsService and PlatformFriendsService:IsProfileEnabled() and PlatformProfileIdFromId and PlatformProfileIdFromId ~= "" then
			return DashModule.append({ Data1 }, (makeCtas()))
		else
			return (makeCtas())
		end
	end
	
	local UnionFunction = CryoModule.Dictionary.union
	local List = if PlatformFriendsService then {
		UnionResult.robloxFriendshipStatus,
		UseSelectorResult1,
		PlatformProfileIdFromId,
		UnionResult.contactId,
		UnionResult.additionalButtons
	} else {
		UnionResult.robloxFriendshipStatus,
		UseSelectorResult1,
		UnionResult.contactId,
		UnionResult.additionalButtons
	}
	local List1 = if GetFFlagAppChatPCMFixBlockingFunction() then { UseSelectorResult } else {}
	
	return ReactModule.createElement(PlayerContextualMenuComponentModule, {
		headerProps = ReactModule.useMemo(function()
			-- upvalues: ContactName (ref), UseUserProfilesFetchResult (copy), UnionResult (copy), RecommendationContextType (upval), UsernameFromId (ref), PlatformNameFromId (ref), IsNotPlatformNameFromIdMatch (copy), PlayerContextualMenuVendorImagePath (upval), PresenceTextModule (ref), PresenceIconModule (ref), PresenceIconModule2 (ref), Join (copy), UseResult1 (copy), UseMemoResult1 (copy), IarcRatingIcon (ref), IarcRatingIconAspectRatio (ref)
			return {
				displayNameItem = {
					icon = nil,
					labelText = ContactName,
					isLoading = UseUserProfilesFetchResult.loading
				},
				userNameItem = if UnionResult.recommendationContext == RecommendationContextType.Contacts then nil else {
					icon = nil,
					labelText = "@" .. UsernameFromId,
					isLoading = UseUserProfilesFetchResult.loading
				},
				vendorNameItem = if PlatformNameFromId == "" then nil else {
					labelText = PlatformNameFromId or "",
					icon = IsNotPlatformNameFromIdMatch and {
						Image = PlayerContextualMenuVendorImagePath,
						ImageRectOffset = Vector2.zero,
						ImageRectSize = Vector2.zero
					} or nil,
					isLoading = UseUserProfilesFetchResult.loading
				},
				contextText = PresenceTextModule,
				contextIcon = PresenceIconModule,
				contextIconColor = if PresenceIconModule2 then PresenceIconModule2.Color3 else nil,
				contextIconTransparency = if PresenceIconModule2 then PresenceIconModule2.Transparency else nil,
				joinEventText = Join,
				joinEventOnActivated = UseResult1,
				renderJoinEventButton = UseMemoResult1,
				iarcRatingIcon = IarcRatingIcon,
				iarcRatingIconAspectRatio = IarcRatingIconAspectRatio
			}
		end, {
			UseUserProfilesFetchResult, ContactName, UsernameFromId, PlatformNameFromId,
			IsNotPlatformNameFromIdMatch, PresenceIconModule, PresenceTextModule,
			PresenceIconModule2, UseMemoResult1, Join, UseResult1,
			UnionResult.recommendationContext, IarcRatingIcon, IarcRatingIconAspectRatio
		}),
		buttonProps = UseMemoFunction(v93, UnionFunction(List, List1)),
		width = UnionResult.width
	})
end