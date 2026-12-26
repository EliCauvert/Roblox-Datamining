-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.4ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local RoactAnalyticsCommonGameEvents = require(Parent.RoactServiceTags).RoactAnalyticsCommonGameEvents
local UseRoactServiceFunction = require(Parent.RobloxAppHooks).useRoactService
local AppPage = require(Parent.RobloxAppEnums).AppPage
local RoactUtilsModule = require(Parent.RoactUtils)
local UseEffectOnMountFunction = RoactUtilsModule.Hooks.useEffectOnMount
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local OpenGameDetailsFunction = require(Parent.GameDetail).OpenGameDetails
local UIBloxModule = require(Parent.UIBlox)
local UseStyleFunction = UIBloxModule.Core.Style.useStyle
local Images = UIBloxModule.App.ImageSet.Images
local IconSize = UIBloxModule.App.ImageSet.Enum.IconSize
local GetIconSizeFunction = UIBloxModule.App.ImageSet.getIconSize
local PlayerContext = UIBloxModule.App.Indicator.PlayerContext
local PresenceType = require(ProfilePlatform.Rodux.Presence).Enums.PresenceType
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local TextKeysModule = require(ProfilePlatform.Common.TextKeys)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local UseProfileAnalyticsContextModule = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local EventNamesModule = require(ProfilePlatform.Analytics.EventNames)
local UseProfileWrapperContextModule = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local ConvertPresenceEnumModule = require(ProfilePlatform.Utils.convertPresenceEnum)
local FFlagProfilePlatformImproveGameDetailsAnalytics = require(Parent.SharedFlags).FFlagProfilePlatformImproveGameDetailsAnalytics
local UseGetPresenceByUserIdFunction = require(Parent.FriendsCommon).Hooks.useGetPresenceByUserId
local GetResult = require(Parent.DataHydration).Presence.PresenceStore.get()
local Data = {
	lastLocation = "",
	universeId = "",
	placeId = "",
	userPresenceType = PresenceType.Offline
}
local Flags = { skipFetch = true }
local Map = {
	[EnumsModule.PresenceTypes.Offline] = Images["component_assets/circle_26_stroke_3"],
	[EnumsModule.PresenceTypes.Online] = Images["component_assets/circle_16"],
	[EnumsModule.PresenceTypes.InGame] = Images["icons/menu/games_small"],
	[EnumsModule.PresenceTypes.InStudio] = Images["icons/logo/studiologo_small"]
}

return function(p1)
	-- upvalues: UseDispatchFunction (copy), UseNavigationFunction (copy), UseStyleFunction (copy), UseProfileAnalyticsContextModule (copy), FFlagProfilePlatformImproveGameDetailsAnalytics (copy), UseRoactServiceFunction (copy), RoactAnalyticsCommonGameEvents (copy), ReactModule (copy), UseProfileWrapperContextModule (copy), UseEffectOnMountFunction (copy), GetResult (copy), UseGetPresenceByUserIdFunction (copy), Flags (copy), Data (copy), ConvertPresenceEnumModule (copy), EventNamesModule (copy), AppPage (copy), OpenGameDetailsFunction (copy), UseLocalizationFunction (copy), EnumsModule (copy), TextKeysModule (copy), Map (copy), GetIconSizeFunction (copy), IconSize (copy), PlayerContext (copy)
	local UseDispatchResult = UseDispatchFunction()
	local UseNavigationResult = UseNavigationFunction()
	local UseStyleResult = UseStyleFunction()
	local UseProfileAnalyticsContextModuleResult = UseProfileAnalyticsContextModule()
	local UseRoactServiceResult = if FFlagProfilePlatformImproveGameDetailsAnalytics then UseRoactServiceFunction(RoactAnalyticsCommonGameEvents) else nil
	local UseRefResult = ReactModule.useRef(false)
	local ProfileId = UseProfileWrapperContextModule().profileId
	local UseGetPresenceByUserIdResult1 = nil
	UseEffectOnMountFunction(function()
		-- upvalues: GetResult (upval), ProfileId (copy)
		GetResult.RefreshPresenceByUserId((tostring(ProfileId)))
	end)
	local UseGetPresenceByUserIdResult, UseGetPresenceByUserIdResult2 = UseGetPresenceByUserIdFunction(ProfileId, Flags)
	UseGetPresenceByUserIdResult1 = if UseGetPresenceByUserIdResult then UseGetPresenceByUserIdResult else p1.presenceInfoOverride or Data
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), UseGetPresenceByUserIdResult2 (copy), ConvertPresenceEnumModule (upval), UseGetPresenceByUserIdResult1 (ref), UseProfileAnalyticsContextModuleResult (copy), EventNamesModule (upval)
		if UseRefResult.current then return end
		if UseGetPresenceByUserIdResult2 == "Ready" or UseGetPresenceByUserIdResult2 == "Failed" then
			UseRefResult.current = true
			UseProfileAnalyticsContextModuleResult.fireAnalyticsEvent(EventNamesModule.ProfilePresenceLoaded, {
				presenceType = ConvertPresenceEnumModule(UseGetPresenceByUserIdResult1.userPresenceType, if UseGetPresenceByUserIdResult1.universeId then tonumber(UseGetPresenceByUserIdResult1.universeId) else nil),
				universeId = UseGetPresenceByUserIdResult1.universeId
			})
		end
	end, {
		UseGetPresenceByUserIdResult1,
		UseGetPresenceByUserIdResult2,
		UseProfileAnalyticsContextModuleResult
	})
	local ConvertPresenceEnumModuleResult = ConvertPresenceEnumModule(UseGetPresenceByUserIdResult1.userPresenceType, if UseGetPresenceByUserIdResult1.universeId then tonumber(UseGetPresenceByUserIdResult1.universeId) else nil)
	local LastLocation = UseGetPresenceByUserIdResult1.lastLocation
	local UniverseId = UseGetPresenceByUserIdResult1.universeId
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseProfileAnalyticsContextModuleResult (copy), EventNamesModule (upval), FFlagProfilePlatformImproveGameDetailsAnalytics (upval), UseRoactServiceResult (copy), UseGetPresenceByUserIdResult1 (ref), AppPage (upval), ProfileId (copy), UseDispatchResult (copy), OpenGameDetailsFunction (upval), UniverseId (copy), UseNavigationResult (copy)
		UseProfileAnalyticsContextModuleResult.fireAnalyticsEvent(EventNamesModule.GameDetailsButton)
		
		if FFlagProfilePlatformImproveGameDetailsAnalytics then
			UseRoactServiceResult.reportOpenGameDetailFromProfileContext(UseGetPresenceByUserIdResult1.placeId, UseGetPresenceByUserIdResult1.universeId, AppPage.ProfilePlatform, ProfileId, "ProfilePlatformContextualPresence")
		end
		UseDispatchResult(OpenGameDetailsFunction(UniverseId, UseNavigationResult, { mountAsFullView = true, showBackButton = true }))
	end, {
		UniverseId,
		UseNavigationResult,
		UseProfileAnalyticsContextModuleResult
	})
	local UseLocalizationResult = UseLocalizationFunction({
		[EnumsModule.PresenceTypes.Online] = TextKeysModule.Online,
		[EnumsModule.PresenceTypes.Offline] = TextKeysModule.Offline,
		[EnumsModule.PresenceTypes.InStudio] = TextKeysModule.InStudio
	})
	local Icon = nil
	local Color = nil
	local Transparency = nil
	local InStudio = nil
	local TextMuted = nil
	local XOffset = nil
	local OnActivated = nil
	
	if UseGetPresenceByUserIdResult1 then
		if ConvertPresenceEnumModuleResult == EnumsModule.PresenceTypes.Online then
			Icon = Map[EnumsModule.PresenceTypes.Online]
			Color = UseStyleResult.Theme.OnlineStatus.Color
			Transparency = UseStyleResult.Theme.OnlineStatus.Transparency
			InStudio = UseLocalizationResult.Online
			TextMuted = UseStyleResult.Theme.TextMuted
			XOffset = 12
		elseif ConvertPresenceEnumModuleResult == EnumsModule.PresenceTypes.InGame then
			Icon = Map[EnumsModule.PresenceTypes.InGame]
			Color = UseStyleResult.Theme.IconEmphasis.Color
			Transparency = UseStyleResult.Theme.IconEmphasis.Transparency
			InStudio = LastLocation
			TextMuted = UseStyleResult.Theme.TextEmphasis
			XOffset = GetIconSizeFunction(IconSize.Small)
			OnActivated = UseResult
		elseif ConvertPresenceEnumModuleResult == EnumsModule.PresenceTypes.InStudio then
			Icon = Map[EnumsModule.PresenceTypes.InStudio]
			Color = UseStyleResult.Theme.TextDefault.Color
			Transparency = UseStyleResult.Theme.TextDefault.Transparency
			InStudio = UseLocalizationResult.InStudio
			TextMuted = UseStyleResult.Theme.TextMuted
			XOffset = GetIconSizeFunction(IconSize.Small)
		else
			Icon = Map[EnumsModule.PresenceTypes.Offline]
			Color = UseStyleResult.Theme.OfflineStatus.Color
			Transparency = UseStyleResult.Theme.OfflineStatus.Transparency
			XOffset = 12
			InStudio = UseLocalizationResult.Offline
			TextMuted = UseStyleResult.Theme.TextMuted
		end
	end
	return ReactModule.createElement(PlayerContext, {
		layoutOrder = 2,
		fontStyle = UseStyleResult.Font.CaptionBody,
		icon = Icon,
		iconColor = Color,
		iconSize = UDim2.fromOffset(XOffset, XOffset),
		iconTransparency = Transparency,
		text = InStudio,
		textColorStyle = TextMuted,
		onActivated = OnActivated
	})
end