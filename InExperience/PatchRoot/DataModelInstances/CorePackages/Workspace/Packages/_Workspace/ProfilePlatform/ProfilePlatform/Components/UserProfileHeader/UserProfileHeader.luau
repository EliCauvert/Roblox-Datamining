-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 17.9ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local SharedFlagsModule = require(Parent.SharedFlags)
local View = require(Parent.Foundation).View
local ConstantsModule = require(ProfilePlatform.Common.Constants)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local SocialIdentityContainerModule = require(ProfilePlatform.Components.UserProfileHeader.SocialIdentityContainer)
local ContextualInformationModule = require(ProfilePlatform.Components.UserProfileHeader.ContextualInformation)
local SocialChipCountsRowContainer = require(ProfilePlatform.Components.UserProfileHeader.SocialChipCountsRow).SocialChipCountsRowContainer
local UserProfileAvatarModule = require(ProfilePlatform.Components.UserProfileHeader.UserProfileAvatar)
local UserProfileSettingsToggleModule = require(ProfilePlatform.Components.UserProfileHeader.UserProfileSettingsToggle)
local AvatarHeadshotComponentModule = require(ProfilePlatform.Components.UserProfileHeader.AvatarHeadshotComponent)
local InspectAvatarTooltipModule = require(ProfilePlatform.Components.InspectAvatar.InspectAvatarTooltip)
local FFlagMoveInExperienceModeToEditProfile = require(Parent.SharedFlags).FFlagMoveInExperienceModeToEditProfile
local DisableStreamerModeToggle = game:DefineFastFlag("DisableStreamerModeToggle", false)
local FFlagProfilePlatformNewProfileHeader = SharedFlagsModule.FFlagProfilePlatformNewProfileHeader
local FFlagSwitchProfileWidthHookToSocialCommon = SharedFlagsModule.FFlagSwitchProfileWidthHookToSocialCommon
local FFlagTrustedFriendStarEnabled = SharedFlagsModule.FFlagTrustedFriendStarEnabled
local UseProfileFormFactorModule = require(ProfilePlatform.Hooks.useProfileFormFactor)
local UseProfileScrollContextModule = require(ProfilePlatform.Contexts.ProfileScrollContext.useProfileScrollContext)
local UseProfileCardWidthModule = require(ProfilePlatform.Hooks.useProfileCardWidth)
local UseProfileCardWidthFunction = require(Parent.ProfilePlatformCommon).Hooks.useProfileCardWidth
local UseShouldShowContextualInformationModule = require(ProfilePlatform.Hooks.useShouldShowContextualInformation)
local UseProfileWrapperContextModule = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local UseShouldResizeAvatarModule = require(ProfilePlatform.Hooks.useShouldResizeAvatar)
local UseOpenAboutDetailsSheetModule = require(ProfilePlatform.Hooks.useOpenAboutDetailsSheet)
local FFlagProfilePlatformMeTabMobileProfileHero = SharedFlagsModule.FFlagProfilePlatformMeTabMobileProfileHero
local PresenceModule = require(ProfilePlatform.Rodux.Presence)
local ConvertPresenceEnumModule = require(ProfilePlatform.Utils.convertPresenceEnum)
local UseEffectOnMountFunction = require(Parent.RoactUtils).Hooks.useEffectOnMount
local FFlagSocialEnableProfileInspectAndBuy = require(Parent.SharedFlags).FFlagSocialEnableProfileInspectAndBuy
local FFlagProfileInspectAvatarCWEntryModule = require(ProfilePlatform.Flags.FFlagProfileInspectAvatarCWEntry)
local FFlagProfileInspectAvatarSlideIn = require(Parent.SharedFlags).FFlagProfileInspectAvatarSlideIn
local FFlagProfileInspectAvatarShopChip = require(Parent.SharedFlags).FFlagProfileInspectAvatarShopChip
local InspectAvatarShopChipModule = if FFlagProfileInspectAvatarShopChip then require(ProfilePlatform.Components.InspectAvatar.InspectAvatarShopChip) else nil
local UseInspectAvatarHeroRegistrationModule = if FFlagProfileInspectAvatarSlideIn then require(ProfilePlatform.Components.InspectAvatar.SlideIn.useInspectAvatarHeroRegistration) else nil
local UseInspectAvatarChromeFadeModule = if FFlagProfileInspectAvatarSlideIn then require(ProfilePlatform.Components.InspectAvatar.SlideIn.useInspectAvatarChromeFade) else nil
local FFlagSocialEnableProfileInspectAndBuyAnalytics = require(Parent.SharedFlags).FFlagSocialEnableProfileInspectAndBuyAnalytics
local FFlagEnableSocialTabsPage = require(Parent.SharedFlags).FFlagEnableSocialTabsPage
local UseGetPresenceByUserIdFunction = require(Parent.FriendsCommon).Hooks.useGetPresenceByUserId
local GetResult = require(Parent.DataHydration).Presence.PresenceStore.get()
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local UseLocalUserIdFunction = require(Parent.RobloxAppHooks).useLocalUserId
local UseProfileAnalyticsContextModule = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local EventNamesModule = require(ProfilePlatform.Analytics.EventNames)
local Flags = { skipFetch = true }

return function(p1)
	-- upvalues: FFlagProfileInspectAvatarShopChip (copy), FFlagSocialEnableProfileInspectAndBuy (copy), UseLocalUserIdFunction (copy), UseNavigationFunction (copy), ReactModule (copy), FFlagSocialEnableProfileInspectAndBuyAnalytics (copy), UseProfileAnalyticsContextModule (copy), UseProfileWrapperContextModule (copy), EventNamesModule (copy), EnumsModule (copy), FFlagProfileInspectAvatarSlideIn (copy), UseInspectAvatarHeroRegistrationModule (copy), UseInspectAvatarChromeFadeModule (copy), FFlagTrustedFriendStarEnabled (copy), UseOpenAboutDetailsSheetModule (copy), FFlagProfilePlatformNewProfileHeader (copy), UseProfileFormFactorModule (copy), UseProfileScrollContextModule (copy), FFlagSwitchProfileWidthHookToSocialCommon (copy), UseProfileCardWidthFunction (copy), UseProfileCardWidthModule (copy), UseEffectOnMountFunction (copy), GetResult (copy), UseGetPresenceByUserIdFunction (copy), Flags (copy), ConvertPresenceEnumModule (copy), PresenceModule (copy), UseShouldShowContextualInformationModule (copy), FFlagProfilePlatformMeTabMobileProfileHero (copy), UseShouldResizeAvatarModule (copy), ConstantsModule (copy), View (copy), UserProfileAvatarModule (copy), InspectAvatarShopChipModule (copy), FFlagProfileInspectAvatarCWEntryModule (copy), InspectAvatarTooltipModule (copy), AvatarHeadshotComponentModule (copy), ContextualInformationModule (copy), SocialChipCountsRowContainer (copy), FFlagEnableSocialTabsPage (copy), SocialIdentityContainerModule (copy), FFlagMoveInExperienceModeToEditProfile (copy), DisableStreamerModeToggle (copy), UserProfileSettingsToggleModule (copy)
	local UserThumbnail = p1.userThumbnail
	local IsPeekView: boolean? = nil
	local v1 = if FFlagProfileInspectAvatarShopChip then true else nil
	local Height = nil
	local LayoutVariant = nil
	local v2 = false
	local UserPresenceType = nil
	local UseLocalUserIdResult = if FFlagSocialEnableProfileInspectAndBuy then UseLocalUserIdFunction() else nil
	local IsTextMatch = if FFlagSocialEnableProfileInspectAndBuy then tostring(p1.userId) == tostring(UseLocalUserIdResult) else nil
	local UseNavigationResult = if FFlagSocialEnableProfileInspectAndBuy then UseNavigationFunction() else nil
	local UseRefResult = if FFlagSocialEnableProfileInspectAndBuy then ReactModule.useRef(nil) else nil
	local UseRefResult1 = if FFlagSocialEnableProfileInspectAndBuy then ReactModule.useRef(nil) else nil
	local UseProfileAnalyticsContextModuleResult = if FFlagSocialEnableProfileInspectAndBuyAnalytics then UseProfileAnalyticsContextModule() else nil
	local ProfileSessionId = if FFlagSocialEnableProfileInspectAndBuyAnalytics then UseProfileWrapperContextModule().profileSessionId else nil
	local UseResult = if FFlagSocialEnableProfileInspectAndBuy then ReactModule.useCallback(function(p2)
		-- upvalues: FFlagSocialEnableProfileInspectAndBuyAnalytics (upval), UseProfileAnalyticsContextModuleResult (copy), EventNamesModule (upval), ProfileSessionId (copy), FFlagProfileInspectAvatarShopChip (upval), UseRefResult1 (copy), UseNavigationResult (copy), EnumsModule (upval)
		if FFlagSocialEnableProfileInspectAndBuyAnalytics then
			UseProfileAnalyticsContextModuleResult.fireAnalyticsEvent(EventNamesModule.InspectAvatarOpened, {
				profileSessionId = ProfileSessionId,
				source = if FFlagProfileInspectAvatarShopChip then p2 else nil
			})
		end
		if UseRefResult1.current then
			UseRefResult1.current.onDismiss()
		end
		UseNavigationResult.navigate(EnumsModule.Screens.InspectAvatarSheet)
	end, {
		UseProfileAnalyticsContextModuleResult,
		ProfileSessionId,
		UseNavigationResult,
		UseRefResult1
	}) else nil
	local UseResult1 = if FFlagProfileInspectAvatarShopChip then ReactModule.useCallback(function()
		-- upvalues: UseResult (copy)
		UseResult("avatar")
	end, { UseResult }) else nil
	local UseResult2 = if FFlagProfileInspectAvatarShopChip then ReactModule.useCallback(function()
		-- upvalues: UseResult (copy)
		UseResult("shopChip")
	end, { UseResult }) else nil
	local UseInspectAvatarHeroRegistrationModuleResult = if FFlagProfileInspectAvatarSlideIn then UseInspectAvatarHeroRegistrationModule((tostring(p1.userId))) else nil
	local v3 = nil
	local Callback = nil
	local v4 = nil
	
	if FFlagProfileInspectAvatarShopChip then
		v3, Callback = ReactModule.useState(nil)
		local UseRefResult2 = ReactModule.useRef((tostring(p1.userId)))
		UseRefResult2.current = tostring(p1.userId)
		v4 = UseRefResult2
	end
	local IsTextMatch1: boolean = if FFlagProfileInspectAvatarShopChip then v3 == tostring(p1.userId) else false
	local UseResult3 = if FFlagProfileInspectAvatarSlideIn or FFlagProfileInspectAvatarShopChip then ReactModule.useCallback(function(p2)
		-- upvalues: UseInspectAvatarHeroRegistrationModuleResult (copy), p1 (copy), Callback (ref), v4 (ref)
		if UseInspectAvatarHeroRegistrationModuleResult then
			UseInspectAvatarHeroRegistrationModuleResult(p2)
		end
		local Text = tostring(p1.userId)
		
		if Callback and v4 and v4.current == Text then
			Callback(Text)
		end
	end, { UseInspectAvatarHeroRegistrationModuleResult, p1.userId }) else nil
	local UseInspectAvatarChromeFadeModuleResult = if FFlagProfileInspectAvatarSlideIn then UseInspectAvatarChromeFadeModule((tostring(p1.userId))) else nil
	local UseOpenAboutDetailsSheetModuleResult = if FFlagTrustedFriendStarEnabled then UseOpenAboutDetailsSheetModule() else nil
	
	if FFlagProfilePlatformNewProfileHeader then
		local UseProfileFormFactorModuleResult = UseProfileFormFactorModule()
		IsPeekView = UseProfileFormFactorModuleResult.formFactor == EnumsModule.ProfileFormFactor.PeekView
		
		if FFlagProfileInspectAvatarShopChip then
			local IsPeekViewFullyOpen = UseProfileScrollContextModule().isPeekViewFullyOpen
			v1 = not IsPeekView or IsPeekViewFullyOpen
		end
		local IsFormFactorMatch = UseProfileFormFactorModuleResult.formFactor == EnumsModule.ProfileFormFactor.Wide
		local UseProfileCardWidthResult = if FFlagSwitchProfileWidthHookToSocialCommon then UseProfileCardWidthFunction() else UseProfileCardWidthModule(IsFormFactorMatch)
		local ProfileId = UseProfileWrapperContextModule().profileId
		UseEffectOnMountFunction(function()
			-- upvalues: GetResult (upval), ProfileId (copy)
			GetResult.RefreshPresenceByUserId((tostring(ProfileId)))
		end)
		local UseGetPresenceByUserIdResult = UseGetPresenceByUserIdFunction(ProfileId, Flags)
		UserPresenceType = ConvertPresenceEnumModule(if UseGetPresenceByUserIdResult then UseGetPresenceByUserIdResult.userPresenceType else PresenceModule.Enums.PresenceType.Offline, if UseGetPresenceByUserIdResult and UseGetPresenceByUserIdResult.universeId ~= "" then tonumber(UseGetPresenceByUserIdResult.universeId) else nil)
		v2 = UseShouldShowContextualInformationModule(UserPresenceType)
		local UseShouldResizeAvatarModuleResult = if FFlagProfilePlatformMeTabMobileProfileHero then UseShouldResizeAvatarModule() else false
		Height = if FFlagProfilePlatformMeTabMobileProfileHero and UseShouldResizeAvatarModuleResult then UseProfileCardWidthResult * (ConstantsModule.ME_TAB_MOBILE_AVATAR_HEIGHT_ASPECT + ConstantsModule.ME_TAB_MOBILE_TOP_BACKGROUND_INSET_RATIO) else UseProfileCardWidthResult * 0.75
		LayoutVariant = if FFlagProfilePlatformMeTabMobileProfileHero and UseShouldResizeAvatarModuleResult then EnumsModule.ProfileAvatarLayoutVariant.MeTabMobile else nil
	end
	if FFlagProfileInspectAvatarShopChip then
		local IsTextMatch1_1: boolean = FFlagProfilePlatformNewProfileHeader and (not IsTextMatch and (v1 and IsTextMatch1))
		local UseRefResult3 = ReactModule.useRef(nil)
		ReactModule.useEffect(function()
			-- upvalues: IsTextMatch1_1 (copy), FFlagSocialEnableProfileInspectAndBuyAnalytics (upval), UseRefResult3 (copy), ProfileSessionId (copy), UseProfileAnalyticsContextModuleResult (copy), EventNamesModule (upval)
			if not IsTextMatch1_1 or not FFlagSocialEnableProfileInspectAndBuyAnalytics then return end
			local Current = UseRefResult3.current
			
			if not Current or Current.sessionId ~= ProfileSessionId then
				UseRefResult3.current = { sessionId = ProfileSessionId }
				UseProfileAnalyticsContextModuleResult.fireAnalyticsEvent(EventNamesModule.InspectAvatarShopChipShown, { profileSessionId = ProfileSessionId })
			end
		end, {
			IsTextMatch1_1,
			UseProfileAnalyticsContextModuleResult,
			ProfileSessionId
		})
	end
	if FFlagProfilePlatformNewProfileHeader then
		return ReactModule.createElement(View, {
			tag = "col gap-large size-full-0 auto-y",
			BackgroundTransparency = 1,
			LayoutOrder = p1.layoutOrder
		}, {
			UserProfileAvatar = if FFlagSocialEnableProfileInspectAndBuy and not IsTextMatch then ReactModule.createElement("TextButton", {
				Size = UDim2.new(1, 0, 0, Height or 0),
				BackgroundTransparency = 1,
				Text = "",
				LayoutOrder = 1,
				[ReactModule.Event.Activated] = if FFlagProfileInspectAvatarShopChip then UseResult1 else UseResult
			}, {
				Avatar = ReactModule.createElement(UserProfileAvatarModule, {
					layoutOrder = 1,
					userThumbnail = UserThumbnail,
					userId = p1.userId,
					isPeekView = IsPeekView,
					height = Height,
					layoutVariant = LayoutVariant,
					onSceneReady = if FFlagProfileInspectAvatarSlideIn or FFlagProfileInspectAvatarShopChip then UseResult3 else nil
				}),
				ShopChip = if FFlagProfileInspectAvatarShopChip and v1 then ReactModule.createElement(InspectAvatarShopChipModule, {
					onActivated = UseResult2,
					bottomInset = ConstantsModule.AVATAR_HEADSHOT_HEIGHT / 2,
					fade = if FFlagProfileInspectAvatarSlideIn then UseInspectAvatarChromeFadeModuleResult else nil,
					isReady = IsTextMatch1
				}) else nil,
				TooltipAnchor = if FFlagProfileInspectAvatarCWEntryModule then nil else ReactModule.createElement(View, {
					tag = "position-center-center anchor-center-center size-50",
					BackgroundTransparency = 1,
					ref = UseRefResult
				}),
				Tooltip = if FFlagProfileInspectAvatarCWEntryModule then nil else ReactModule.createElement(InspectAvatarTooltipModule, { anchorRef = UseRefResult, ref = UseRefResult1 })
			}) else ReactModule.createElement(UserProfileAvatarModule, {
				layoutOrder = 1,
				userThumbnail = UserThumbnail,
				userId = p1.userId,
				isPeekView = IsPeekView,
				height = Height,
				layoutVariant = LayoutVariant
			}),
			AvatarHeadshotContainer = ReactModule.createElement(View, {
				BackgroundTransparency = 1,
				LayoutOrder = 2,
				tag = { ["size-full-0 auto-y"] = true }
			}, {
				AvatarHeadshotComponent = ReactModule.createElement(AvatarHeadshotComponentModule, {
					layoutOrder = 1,
					groupTransparency = if FFlagProfileInspectAvatarSlideIn then UseInspectAvatarChromeFadeModuleResult else nil,
					userId = tostring(p1.userId),
					primaryName = p1.primaryName,
					username = p1.username,
					userPresenceType = UserPresenceType,
					isPremium = p1.isPremium,
					isVerified = p1.isVerified,
					isRobloxAdmin = p1.isRobloxAdmin,
					platformName = p1.platformName,
					showInsignia = if FFlagTrustedFriendStarEnabled then true else nil,
					openAboutDetailsSheet = if FFlagTrustedFriendStarEnabled then UseOpenAboutDetailsSheetModuleResult else nil
				})
			}),
			ContextualInformation = if v2 then ReactModule.createElement(ContextualInformationModule, { layoutOrder = 3, size = UDim2.fromScale(1, 0) }) else nil,
			SocialCountsRow = if p1.shouldDisplayCounts then ReactModule.createElement(SocialChipCountsRowContainer, {
				layoutOrder = 4,
				size = UDim2.fromScale(1, 0),
				title = if FFlagEnableSocialTabsPage then `@{p1.username}` else nil
			}) else nil
		})
	else
		return ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, ConstantsModule.USER_PROFILE_HEADER_HEIGHT),
			LayoutOrder = p1.layoutOrder
		}, {
			UserProfileAvatar = if FFlagSocialEnableProfileInspectAndBuy and not IsTextMatch then ReactModule.createElement("TextButton", {
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Text = "",
				[ReactModule.Event.Activated] = if FFlagProfileInspectAvatarShopChip then UseResult1 else UseResult
			}, {
				Avatar = ReactModule.createElement(UserProfileAvatarModule, { userThumbnail = UserThumbnail, userId = p1.userId }),
				TooltipAnchor = if FFlagProfileInspectAvatarCWEntryModule then nil else ReactModule.createElement(View, {
					tag = "position-center-center anchor-center-center size-50",
					BackgroundTransparency = 1,
					ref = UseRefResult
				}),
				Tooltip = if FFlagProfileInspectAvatarCWEntryModule then nil else ReactModule.createElement(InspectAvatarTooltipModule, { anchorRef = UseRefResult, ref = UseRefResult1 })
			}) else ReactModule.createElement(UserProfileAvatarModule, { userThumbnail = UserThumbnail, userId = p1.userId }),
			ProfileTextFrame = ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				ZIndex = 10,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				Position = UDim2.new(0, 0, 1, 0),
				AnchorPoint = Vector2.new(0, 1)
			}, {
				UIListLayoutOrder = ReactModule.createElement("UIListLayout", {
					SortOrder = Enum.SortOrder.LayoutOrder,
					FillDirection = Enum.FillDirection.Vertical,
					Padding = UDim.new(0, 8)
				}),
				SocialIdentity = ReactModule.createElement(SocialIdentityContainerModule, {
					layoutOrder = 1,
					size = UDim2.fromScale(1, 0),
					primaryName = p1.primaryName,
					username = p1.username,
					isPremium = p1.isPremium,
					isVerified = p1.isVerified,
					isEdited = p1.isEdited,
					openEditName = p1.openEditName,
					platformName = p1.platformName
				}),
				UserProfileSettingsToggle = if FFlagMoveInExperienceModeToEditProfile or DisableStreamerModeToggle or not p1.shouldDisplayUserProfileSettings then nil else ReactModule.createElement(UserProfileSettingsToggleModule, {
					layoutOrder = 2,
					size = UDim2.new(1, 0, 0, 30),
					isInExperienceNameEnabled = p1.isInExperienceNameEnabled
				}),
				ContextualInformation = ReactModule.createElement(ContextualInformationModule, {
					size = UDim2.fromScale(1, 0),
					layoutOrder = if FFlagMoveInExperienceModeToEditProfile then 2 else 3
				}),
				SocialCountsRow = if p1.shouldDisplayCounts then ReactModule.createElement(SocialChipCountsRowContainer, {
					size = UDim2.fromScale(1, 0),
					layoutOrder = if FFlagMoveInExperienceModeToEditProfile then 3 else 4,
					title = if FFlagEnableSocialTabsPage then `@{p1.username}` else nil
				}) else nil
			})
		})
	end
end