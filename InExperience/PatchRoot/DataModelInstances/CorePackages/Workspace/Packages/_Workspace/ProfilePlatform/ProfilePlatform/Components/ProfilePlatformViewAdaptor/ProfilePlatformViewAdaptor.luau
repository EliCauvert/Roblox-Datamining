-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.8ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local InputUiModule = require(Parent.InputUi)
local RoactUtilsModule = require(Parent.RoactUtils)
local RobloxAppHooksModule = require(Parent.RobloxAppHooks)
local UseScreenSizeFunction = RobloxAppHooksModule.useScreenSize
local UseTopBarHeightFunction = RobloxAppHooksModule.useTopBarHeight
local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector
local ProfileTopBarModule = require(ProfilePlatform.Components.ProfileTopBar)
local UseProfileFormFactorModule = require(ProfilePlatform.Hooks.useProfileFormFactor)
local UseProfileWrapperContextModule = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local UseProfileScrollContextModule = require(ProfilePlatform.Contexts.ProfileScrollContext.useProfileScrollContext)
local UseProfileCardWidthModule = require(ProfilePlatform.Hooks.useProfileCardWidth)
local UseProfileCardWidthFunction = require(Parent.ProfilePlatformCommon).Hooks.useProfileCardWidth
local GetPeekViewOpenHeightByProfileTypeModule = require(ProfilePlatform.Utils.getPeekViewOpenHeightByProfileType)
local GetSafeAreaSizeFunction = InputUiModule.getSafeAreaSize
local UseProfilePeekViewHeightModule = require(ProfilePlatform.Hooks.useProfilePeekViewHeight)
local UseShouldShowContextualInformationModule = require(ProfilePlatform.Hooks.useShouldShowContextualInformation)
local ConstantsModule = require(ProfilePlatform.Common.Constants)
local PresenceModule = require(ProfilePlatform.Rodux.Presence)
local ConvertPresenceEnumModule = require(ProfilePlatform.Utils.convertPresenceEnum)
local UseEffectOnMountFunction = RoactUtilsModule.Hooks.useEffectOnMount
local EnumsModule = require(ProfilePlatform.Common.Enums)
local ProfileModalViewModule = require(script.Parent.ProfileModalView)
local ProfileFullViewModule = require(script.Parent.ProfileFullView)
local ProfilePlatformPageModule = require(ProfilePlatform.Components.ProfilePlatformPage)
local ProfilePeekViewModule = require(script.Parent.ProfilePeekView)
local IsPeekViewStateFullyOpenModule = require(ProfilePlatform.Utils.isPeekViewStateFullyOpen)
local FFlagProfileInspectAvatarSlideIn = require(Parent.SharedFlags).FFlagProfileInspectAvatarSlideIn
local FFlagProfileInspectAvatarShopChip = require(Parent.SharedFlags).FFlagProfileInspectAvatarShopChip
local FFlagProfilePlatformNewProfileHeader = require(Parent.SharedFlags).FFlagProfilePlatformNewProfileHeader
local FFlagProfilePlatformSeededPymk = require(Parent.SharedFlags).FFlagProfilePlatformSeededPymk
local FFlagSwitchProfileWidthHookToSocialCommon = require(Parent.SharedFlags).FFlagSwitchProfileWidthHookToSocialCommon
local UseGetPresenceByUserIdFunction = require(Parent.FriendsCommon).Hooks.useGetPresenceByUserId
local GetResult = require(Parent.DataHydration).Presence.PresenceStore.get()
local FFlagEnableSplitPane = require(Parent.SharedFlags).FFlagEnableSplitPane
local SplitPaneModule = if FFlagEnableSplitPane then require(Parent.SplitPane) else nil
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local Flags = { skipFetch = true }

return function(_)
	-- upvalues: UseProfileWrapperContextModule (copy), UseProfileScrollContextModule (copy), UseScreenSizeFunction (copy), UseTopBarHeightFunction (copy), ReactModule (copy), UseSelectorFunction (copy), UseProfileFormFactorModule (copy), EnumsModule (copy), FFlagEnableSplitPane (copy), SplitPaneModule (copy), UseSignalStateFunction (copy), ProfilePlatformPageModule (copy), ProfileTopBarModule (copy), GetSafeAreaSizeFunction (copy), FFlagProfilePlatformNewProfileHeader (copy), FFlagSwitchProfileWidthHookToSocialCommon (copy), UseProfileCardWidthFunction (copy), UseProfileCardWidthModule (copy), ConstantsModule (copy), UseEffectOnMountFunction (copy), GetResult (copy), UseGetPresenceByUserIdFunction (copy), Flags (copy), ConvertPresenceEnumModule (copy), PresenceModule (copy), UseShouldShowContextualInformationModule (copy), UseProfilePeekViewHeightModule (copy), GetPeekViewOpenHeightByProfileTypeModule (copy), ProfileFullViewModule (copy), ProfileModalViewModule (copy), ProfilePeekViewModule (copy), FFlagProfileInspectAvatarSlideIn (copy), FFlagProfileInspectAvatarShopChip (copy), FFlagProfilePlatformSeededPymk (copy), IsPeekViewStateFullyOpenModule (copy)
	local UseProfileWrapperContextModuleResult = UseProfileWrapperContextModule()
	local UseProfileScrollContextModuleResult = UseProfileScrollContextModule()
	local ProfileType = UseProfileWrapperContextModuleResult.profileType
	local PreviousViewFunction = UseProfileWrapperContextModuleResult.navigateTo.previousView
	local UseScreenSizeResult = UseScreenSizeFunction()
	local UseTopBarHeightResult = UseTopBarHeightFunction()
	local MountAsFullView = UseProfileWrapperContextModuleResult.mountAsFullView or false
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: PreviousViewFunction (copy)
		PreviousViewFunction(false)
	end, { PreviousViewFunction })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: PreviousViewFunction (copy)
		PreviousViewFunction(true)
	end, { PreviousViewFunction })
	local UseSelectorResult = UseSelectorFunction(function(p1)
		return p1.GlobalGuiInset
	end)
	local UseProfileFormFactorModuleResult = UseProfileFormFactorModule()
	local IsFormFactorMatch = UseProfileFormFactorModuleResult.formFactor == EnumsModule.ProfileFormFactor.Wide
	local HasProfileSplitPaneEligibility = false
	
	if FFlagEnableSplitPane then
		local UseSignalStateResult = UseSignalStateFunction(SplitPaneModule.SplitPaneStore.getStore().getSupportPaneModeIfActive)
		HasProfileSplitPaneEligibility = UseSignalStateResult ~= nil and SplitPaneModule.SplitPaneVariant.getProfileSplitPaneEligibility(UseSignalStateResult) ~= nil
	end
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: ReactModule (upval), ProfilePlatformPageModule (upval)
		return ReactModule.createElement(ProfilePlatformPageModule, {})
	end, {})
	local HasProfileSplitPaneEligibility1: boolean = FFlagEnableSplitPane and HasProfileSplitPaneEligibility
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: ReactModule (upval), ProfileTopBarModule (upval), UseResult (copy), FFlagEnableSplitPane (upval), HasProfileSplitPaneEligibility1 (copy)
		return ReactModule.createElement(ProfileTopBarModule, {
			transparentBackground = true,
			backgroundTransparency = nil,
			navigateBack = UseResult,
			hideNavigationButton = if FFlagEnableSplitPane then HasProfileSplitPaneEligibility1 else nil
		})
	end, if FFlagEnableSplitPane then { UseResult, HasProfileSplitPaneEligibility1 } else {})
	local SafeAreaSize = GetSafeAreaSizeFunction(UseScreenSizeResult, UseSelectorResult)
	local UseProfileCardWidthResult = if FFlagProfilePlatformNewProfileHeader then if FFlagSwitchProfileWidthHookToSocialCommon then UseProfileCardWidthFunction() else UseProfileCardWidthModule(IsFormFactorMatch) else math.min(SafeAreaSize.X.Offset, ConstantsModule.MAXIMUM_CONTAINER_WIDTH)
	local v1 = nil
	
	if FFlagProfilePlatformNewProfileHeader then
		local ProfileId = UseProfileWrapperContextModuleResult.profileId
		UseEffectOnMountFunction(function()
			-- upvalues: GetResult (upval), ProfileId (copy)
			GetResult.RefreshPresenceByUserId((tostring(ProfileId)))
		end)
		local UseGetPresenceByUserIdResult = UseGetPresenceByUserIdFunction(ProfileId, Flags)
		v1 = UseProfilePeekViewHeightModule(UseProfileCardWidthResult, (UseShouldShowContextualInformationModule((ConvertPresenceEnumModule(UseGetPresenceByUserIdResult and UseGetPresenceByUserIdResult.userPresenceType or PresenceModule.Enums.PresenceType.Offline, UseGetPresenceByUserIdResult and UseGetPresenceByUserIdResult.universeId ~= "" and tonumber(UseGetPresenceByUserIdResult.universeId) or nil)))))
	end
	local PeekViewOpenHeightByProfileTypeModule = if FFlagProfilePlatformNewProfileHeader and ProfileType == EnumsModule.ProfileTypes.User then v1 else GetPeekViewOpenHeightByProfileTypeModule(ProfileType)
	local _UDim: UDim = if PeekViewOpenHeightByProfileTypeModule > SafeAreaSize.Y.Offset - UseTopBarHeightResult then UDim.new(1, 0) else UDim.new(0, PeekViewOpenHeightByProfileTypeModule)
	
	if UseProfileFormFactorModuleResult.isFullView then
		return ReactModule.createElement(ProfileFullViewModule, { renderContent = UseResult2, navigateBack = UseResult })
	elseif IsFormFactorMatch then
		return ReactModule.createElement(ProfileModalViewModule, {
			renderContent = UseResult2,
			renderTopBar = UseResult3,
			topBarHeight = UseTopBarHeightResult,
			viewWidth = UseProfileCardWidthResult,
			fillPane = HasProfileSplitPaneEligibility,
			navigateBack = UseResult
		})
	else
		return ReactModule.createElement(ProfilePeekViewModule, {
			bottomDockedContainerHeight = 0,
			briefViewContentHeight = _UDim,
			contentSlot = UseResult2(),
			fullViewContentHeight = UDim.new(1, 0),
			mountAsFullView = MountAsFullView,
			onClosed = UseResult1,
			onViewStateChanged = if FFlagProfileInspectAvatarSlideIn or FFlagProfileInspectAvatarShopChip or FFlagProfilePlatformSeededPymk then function(p1)
				-- upvalues: FFlagProfileInspectAvatarSlideIn (upval), FFlagProfileInspectAvatarShopChip (upval), UseProfileScrollContextModuleResult (copy), IsPeekViewStateFullyOpenModule (upval), FFlagProfilePlatformSeededPymk (upval)
				if FFlagProfileInspectAvatarSlideIn or FFlagProfileInspectAvatarShopChip then
					UseProfileScrollContextModuleResult.setIsPeekViewFullyOpen(IsPeekViewStateFullyOpenModule(p1))
				end
				if FFlagProfilePlatformSeededPymk and UseProfileScrollContextModuleResult.setPeekViewState then
					UseProfileScrollContextModuleResult.setPeekViewState(p1)
				end
			end else nil,
			peekViewState = if FFlagProfilePlatformSeededPymk then UseProfileScrollContextModuleResult.peekViewState else nil,
			topBarHeight = UseTopBarHeightResult,
			topBarSlot = UseResult3(),
			viewWidth = UDim.new(0, SafeAreaSize.X.Offset),
			transitionPercentCallback = function(p1)
				-- upvalues: UseProfileScrollContextModuleResult (copy)
				UseProfileScrollContextModuleResult.setPeekViewOpenPercent(p1)
			end,
			profileType = if FFlagProfilePlatformNewProfileHeader then ProfileType else nil
		})
	end
end