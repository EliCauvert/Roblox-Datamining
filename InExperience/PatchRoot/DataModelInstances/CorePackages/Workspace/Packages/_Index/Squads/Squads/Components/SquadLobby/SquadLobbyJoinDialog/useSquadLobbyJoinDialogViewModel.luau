-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.1ms ]]

local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local ExperienceServiceModule = require(Parent.ExperienceService)
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local InputHandlersModule = require(Parent.InputHandlers)
local _ = require(Parent.ReactFocusNavigation)
local UserProfilesModule = require(Parent.UserProfiles)
local UseVoiceStatusFunction = require(Parent.CrossExperienceVoice).Hooks.useVoiceStatus
local DependenciesModule = require(Squads.dependencies)
local SquadPartySheetActionEnumModule = require(Squads.Enums.SquadPartySheetActionEnum)
local EventNamesModule = require(Parent.SquadsCore.EventNames)
local SquadExternalContractContext = require(Parent.SquadsCore.SquadExternalContractProvider).SquadExternalContractContext
local SquadLocationEnum = require(Parent.SquadsCore.Enums).SquadLocationEnum
local UseCurrentSquadParentChannelIdFunction = require(Parent.SquadsCore.Hooks).useCurrentSquadParentChannelId
local _ = require(script.Parent.SquadLobbyJoinDialogView)
local SquadLobbyRatingIconModule = require(script.Parent.SquadLobbyRatingIcon)
local IsPresenceJoinableModule = require(Squads.Common.isPresenceJoinable)
local FFlagExperienceGuidelinesRatingDisplayStoreModule = require(Parent.DataHydration.FFlagExperienceGuidelinesRatingDisplayStore)
local UseGetRatingDisplayByUniverseId = if FFlagExperienceGuidelinesRatingDisplayStoreModule then require(Parent.SocialCommon).Hooks.useGetRatingDisplayByUniverseId else nil
local FFlagSquadLaunchExperienceMobileFix = DependenciesModule.SharedFlags.FFlagSquadLaunchExperienceMobileFix
local FFlagGameJoinRatingContextParams = DependenciesModule.SharedFlags.FFlagGameJoinRatingContextParams
local UseLocalizationFunction = DependenciesModule.Hooks.useLocalization
local UseGetPresenceByUserIdFunction = require(Parent.FriendsCommon).Hooks.useGetPresenceByUserId
local GameParams = ExperienceServiceModule.GameParams
local ExperienceService = ExperienceServiceModule.ExperienceService
local GetRbxThumbFunction = FoundationModule.Utility.getRbxThumb
local ThumbnailSize = FoundationModule.Enums.ThumbnailSize
local ThumbnailType = FoundationModule.Enums.ThumbnailType
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtilsModule.FocusNavigationEventNameEnum
local UseFocusRootFunction = FocusNavigationUtilsModule.useFocusRoot
local UseLastInputModeFunction = FocusNavigationUtilsModule.useLastInputMode
local Map = {
	[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
}

local function nonEmpty(PlaceId) --[[ Line: 64 | Recovered 7 calls inlined by the compiler ]]
	return if PlaceId == nil or PlaceId == "" then nil else tostring(PlaceId)
end

return function(p1)
	-- upvalues: ReactModule (copy), SquadExternalContractContext (copy), UseVoiceStatusFunction (copy), UseCurrentSquadParentChannelIdFunction (copy), UseGetPresenceByUserIdFunction (copy), IsPresenceJoinableModule (copy), FFlagGameJoinRatingContextParams (copy), FFlagExperienceGuidelinesRatingDisplayStoreModule (copy), UseGetRatingDisplayByUniverseId (copy), UserProfilesModule (copy), UseLocalizationFunction (copy), FFlagSquadLaunchExperienceMobileFix (copy), SquadLocationEnum (copy), GameParams (copy), ExperienceService (copy), EventNamesModule (copy), SquadPartySheetActionEnumModule (copy), FocusNavigationEventNameEnum (copy), InputHandlersModule (copy), UseFocusRootFunction (copy), FocusNavigableSurfaceIdentifierEnum (copy), Map (copy), UseLastInputModeFunction (copy), GetRbxThumbFunction (copy), ThumbnailType (copy), ThumbnailSize (copy), SquadLobbyRatingIconModule (copy), nonEmpty (copy)
	local UserId = p1.userId
	local OnCloseFunction = p1.onClose
	local UseContextResult = ReactModule.useContext(SquadExternalContractContext)
	local UseVoiceStatusResult = UseVoiceStatusFunction()
	local UseCurrentSquadParentChannelIdResult = UseCurrentSquadParentChannelIdFunction() or ""
	local UseGetPresenceByUserIdResult = UseGetPresenceByUserIdFunction(UserId)
	local Flag = false
	local PlaceId = nil
	
	if UseGetPresenceByUserIdResult then
		local PlaceId1 = UseGetPresenceByUserIdResult.placeId
		
		if nonEmpty(PlaceId1) then
			PlaceId = UseGetPresenceByUserIdResult.placeId
		else
			Flag = true
		end
	else
		Flag = true
	end
	if Flag then
		PlaceId = nil
	end
	local IsPresenceJoinableModule1 = IsPresenceJoinableModule(UseGetPresenceByUserIdResult)
	local UseGetPresenceByUserIdResult1 = UseGetPresenceByUserIdResult
	
	if UseGetPresenceByUserIdResult1 then
		local RootPlaceId = UseGetPresenceByUserIdResult.rootPlaceId
		UseGetPresenceByUserIdResult1 = nonEmpty(RootPlaceId)
		
		if not UseGetPresenceByUserIdResult1 then
			local PlaceId1 = UseGetPresenceByUserIdResult.placeId
			UseGetPresenceByUserIdResult1 = nonEmpty(PlaceId1)
		end
	end
	local UseGetPresenceByUserIdResult2 = UseGetPresenceByUserIdResult
	
	if UseGetPresenceByUserIdResult2 then
		local LastLocation = UseGetPresenceByUserIdResult.lastLocation
		UseGetPresenceByUserIdResult2 = nonEmpty(LastLocation)
	end
	local UniverseId = nil
	if FFlagGameJoinRatingContextParams then
		UniverseId = UseGetPresenceByUserIdResult
		
		if UniverseId then
			local UniverseId1 = UseGetPresenceByUserIdResult.universeId
			UniverseId = nonEmpty(UniverseId1)
		end
	else
		UniverseId = nil
	end
	local v1 = nil
	if FFlagExperienceGuidelinesRatingDisplayStoreModule then
		local UseGetPresenceByUserIdResult3 = UseGetPresenceByUserIdResult
		
		if UseGetPresenceByUserIdResult3 then
			local UniverseId2 = UseGetPresenceByUserIdResult.universeId
			UseGetPresenceByUserIdResult3 = nonEmpty(UniverseId2)
		end
		v1 = UseGetRatingDisplayByUniverseId(UseGetPresenceByUserIdResult3)
	else
		v1 = nil
	end
	local FullIconVariant = if type(v1) == "table" then v1.fullIconVariant else nil
	local UseUserProfilesFetchResult = UserProfilesModule.Hooks.useUserProfilesFetch({
		userIds = { UserId },
		query = UserProfilesModule.Queries.userProfilesCombinedNameByUserIds
	})
	local CombinedNameFromId = if UseUserProfilesFetchResult.data then UserProfilesModule.Selectors.getCombinedNameFromId(UseUserProfilesFetchResult.data, UserId) else nil
	local UseLocalizationResult = UseLocalizationFunction({
		inExperience = "Common.Presence.Label.InExperience",
		isPlaying = "Feature.Friends.Text.IsPlaying",
		join = "Feature.Profile.Action.JoinGame",
		viewProfile = "Feature.Profile.Action.ViewProfile"
	})
	local UseRefResult = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: IsPresenceJoinableModule1 (copy), UseRefResult (copy), OnCloseFunction (copy)
		if IsPresenceJoinableModule1 then
			UseRefResult.current = true
			
			return
		end
		if UseRefResult.current then
			OnCloseFunction()
		end
	end, { IsPresenceJoinableModule1, OnCloseFunction })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: OnCloseFunction (copy), p1 (copy), FFlagSquadLaunchExperienceMobileFix (upval), UseContextResult (copy), SquadLocationEnum (upval), GameParams (upval), UserId (copy), PlaceId (copy), UniverseId (copy), ExperienceService (upval)
		OnCloseFunction()
		
		if p1.isInExperience and FFlagSquadLaunchExperienceMobileFix then
			game:Shutdown()
		end
		local SquadLobbyFromUA: string = if UseContextResult.squadLocation == SquadLocationEnum.UniversalApp then "SquadLobbyFromUA" elseif UseContextResult.squadLocation == SquadLocationEnum.InExperience then "SquadLobbyFromInExp" else "SquadLobby"
		local FromUserIdResult = GameParams.fromUserId(UserId, PlaceId)
		
		if UniverseId then
			FromUserIdResult.universeId = UniverseId
		end
		ExperienceService:LaunchExperience(FromUserIdResult, SquadLobbyFromUA, nil)
	end, {
		PlaceId, OnCloseFunction, p1.isInExperience, UseContextResult.squadLocation,
		UserId, UniverseId
	})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseContextResult (copy), EventNamesModule (upval), UseCurrentSquadParentChannelIdResult (copy), SquadPartySheetActionEnumModule (upval), UseVoiceStatusResult (copy), OnCloseFunction (copy), p1 (copy), UserId (copy)
		UseContextResult.fireSquadAnalytics(EventNamesModule.PartySheetAction, {
			parentChannelId = UseCurrentSquadParentChannelIdResult,
			actionType = SquadPartySheetActionEnumModule.ViewProfileButtonClicked,
			voiceStatus = UseVoiceStatusResult
		})
		OnCloseFunction()
		p1.openViewProfile(UserId)
	end, {
		UseContextResult.fireSquadAnalytics, UseCurrentSquadParentChannelIdResult,
		UseVoiceStatusResult, OnCloseFunction, p1.openViewProfile, UserId
	})
	local UseFocusRootResult = UseFocusRootFunction({
		isAutoFocusRoot = true,
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
		eventMap = Map,
		eventHandlers = ReactModule.useMemo(function()
			-- upvalues: FocusNavigationEventNameEnum (upval), InputHandlersModule (upval), OnCloseFunction (copy)
			return {
				[FocusNavigationEventNameEnum.NavigateBack] = {
					handler = InputHandlersModule.onRelease(function(p2)
						-- upvalues: OnCloseFunction (upval)
						OnCloseFunction()
						p2:cancel()
					end)
				}
			}
		end, { OnCloseFunction })
	})
	local IsFocus = UseLastInputModeFunction() == "Focus"
	
	return {
		userId = tonumber(UserId) or 0,
		gameImage = if UseGetPresenceByUserIdResult1 then GetRbxThumbFunction(ThumbnailType.GameThumbnail, UseGetPresenceByUserIdResult1, ThumbnailSize.Large) else nil,
		playerName = nonEmpty(CombinedNameFromId),
		isPlayingText = UseLocalizationResult.isPlaying,
		experienceName = UseGetPresenceByUserIdResult2 or UseLocalizationResult.inExperience,
		joinText = UseLocalizationResult.join,
		onJoin = UseResult,
		viewProfileText = if p1.isInExperience then nil else UseLocalizationResult.viewProfile,
		onViewProfile = if p1.isInExperience then nil else UseResult1,
		onClose = if IsFocus then nil else OnCloseFunction,
		rating = if type(FullIconVariant) == "table" and type(FullIconVariant.contentId) == "string" and (FullIconVariant.contentId ~= "" and type(FullIconVariant.aspectRatio) == "number" and FullIconVariant.aspectRatio > 0) then ReactModule.createElement(SquadLobbyRatingIconModule, {
			image = FullIconVariant.contentId,
			aspectRatio = FullIconVariant.aspectRatio
		}) else nil,
		isWideMode = p1.isWideMode,
		dialogRef = UseFocusRootResult,
		testId = `--social-squad-lobby-join-dialog-{UserId}`
	}
end