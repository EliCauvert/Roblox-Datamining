-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.5ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local RoactUtilsModule = require(Parent.RoactUtils)
local NavigationRoduxModule = require(Parent.NavigationRodux)
local RobloxAppEnumsModule = require(Parent.RobloxAppEnums)
local AvatarExperienceProfilePictureEditorModule = require(Parent.AvatarExperienceProfilePictureEditor)
local EditProfileImage = AvatarExperienceProfilePictureEditorModule.EditProfileImage
local Enums = AvatarExperienceProfilePictureEditorModule.Enums
local CloseProfilePictureEditorFunction = AvatarExperienceProfilePictureEditorModule.closeProfilePictureEditor
local ShowEditProfileImageToast = AvatarExperienceProfilePictureEditorModule.showEditProfileImageToast
local EnumsModule = require(ProfilePlatform.Common.Enums)
local UseProfileWrapperContextModule = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local RobloxAppHooksModule = require(Parent.RobloxAppHooks)
local FFlagEditProfileImageR15UpgradePrompt = require(Parent.SharedFlags).FFlagEditProfileImageR15UpgradePrompt
local FFlagEditProfileFramesEnabled = require(Parent.SharedFlags).FFlagEditProfileFramesEnabled
local FFlagEditProfileFramesImpression = require(Parent.EditProfile).Flags.FFlagEditProfileFramesImpression
local FFlagSignalsNavP3hMisc = require(Parent.SharedFlags).FFlagSignalsNavP3hMisc
local FFlagProfilePlatformExitStandaloneEditor = require(Parent.SharedFlags).FFlagProfilePlatformExitStandaloneEditor
local FFlagSplitPaneProfileEditFillPane = require(Parent.SharedFlags).FFlagSplitPaneProfileEditFillPane
local SplitPaneModule = if FFlagSplitPaneProfileEditFillPane then require(Parent.SplitPane) else nil
local UseReportFramesImpressionModule = require(ProfilePlatform.Hooks.useReportFramesImpression)
local View = FoundationModule.View
local UseScreenSizeFunction = RobloxAppHooksModule.useScreenSize
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local SignalsModule = require(Parent.Signals)
local Selectors = NavigationRoduxModule.Selectors
local GetLegacyNavigationStoreFunction = NavigationRoduxModule.GetLegacyNavigationStore
local AppPage = RobloxAppEnumsModule.AppPage
local AXEditProfileImageFillCardHeight = game:DefineFastFlag("AXEditProfileImageFillCardHeight", false)

local function isAppItemDetailsPage(CurrentPageName): boolean --[[ Line: 44 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: AppPage (copy)
	return CurrentPageName == AppPage.AvatarExperienceWrapper or CurrentPageName == AppPage.AvatarExperienceWrapperTransparent
end

return function(p1)
	-- upvalues: UseProfileWrapperContextModule (copy), UseScreenSizeFunction (copy), UseSelectorFunction (copy), FFlagSignalsNavP3hMisc (copy), ReactModule (copy), SignalsModule (copy), GetLegacyNavigationStoreFunction (copy), AppPage (copy), UseSignalStateFunction (copy), Selectors (copy), UseDispatchFunction (copy), FFlagSplitPaneProfileEditFillPane (copy), SplitPaneModule (copy), FFlagProfilePlatformExitStandaloneEditor (copy), CloseProfilePictureEditorFunction (copy), ShowEditProfileImageToast (copy), EnumsModule (copy), FFlagEditProfileImageR15UpgradePrompt (copy), FFlagEditProfileFramesImpression (copy), FFlagEditProfileFramesEnabled (copy), UseReportFramesImpressionModule (copy), Enums (copy), View (copy), AXEditProfileImageFillCardHeight (copy), EditProfileImage (copy), isAppItemDetailsPage (copy)
	local UseProfileWrapperContextModuleResult = UseProfileWrapperContextModule()
	local RenderRecommendedEmotePurchaseFooter = UseProfileWrapperContextModuleResult.renderRecommendedEmotePurchaseFooter
	assert(RenderRecommendedEmotePurchaseFooter, "Edit Profile Image requires a host purchase-footer renderer")
	local UseScreenSizeResult = UseScreenSizeFunction()
	local UseSelectorResult = UseSelectorFunction(function(p2)
		return p2.GlobalGuiInset
	end)
	local UseSignalStateResult = nil
	
	if FFlagSignalsNavP3hMisc then
		UseSignalStateResult = UseSignalStateFunction((ReactModule.useMemo(function()
			-- upvalues: SignalsModule (upval), GetLegacyNavigationStoreFunction (upval), AppPage (upval), isAppItemDetailsPage (upval)
			return SignalsModule.createComputed(function(p2): boolean
				-- upvalues: GetLegacyNavigationStoreFunction (upval), AppPage (upval), isAppItemDetailsPage (upval)
				local CurrentPageName = GetLegacyNavigationStoreFunction(false).getCurrentPageName(p2)
				
				return isAppItemDetailsPage(CurrentPageName)
			end)
		end, {})))
	else
		local UseSelectorResult1 = UseSelectorFunction(Selectors.selectCurrentPageName)
		UseSignalStateResult = isAppItemDetailsPage(UseSelectorResult1)
	end
	local UseDispatchResult = UseDispatchFunction()
	local Largest = math.max(0, UseScreenSizeResult.X - UseSelectorResult.left - UseSelectorResult.right)
	local HasProfileSplitPaneEligibility = false
	local v1: Vector2? = nil
	
	if FFlagSplitPaneProfileEditFillPane then
		local Store = SplitPaneModule.SplitPaneStore.getStore()
		local UseSignalStateResult1 = UseSignalStateFunction(Store.getSupportPaneModeIfActive)
		local UseSignalStateResult2 = UseSignalStateFunction(Store.getSupportWidthFraction)
		HasProfileSplitPaneEligibility = UseSignalStateResult1 ~= nil and SplitPaneModule.SplitPaneVariant.getProfileSplitPaneEligibility(UseSignalStateResult1) ~= nil
		
		if HasProfileSplitPaneEligibility then
			v1 = Vector2.new(if UseSignalStateResult1 == SplitPaneModule.SupportPaneMode.Expanded then Largest else UseScreenSizeResult.X * UseSignalStateResult2, UseScreenSizeResult.Y)
		end
	end
	local CloseProfileRoute = if FFlagProfilePlatformExitStandaloneEditor then UseProfileWrapperContextModuleResult.navigateTo.closeProfileRoute else nil
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: CloseProfileRoute (copy), CloseProfilePictureEditorFunction (upval), p1 (copy)
		if CloseProfileRoute then
			CloseProfileRoute()
		else
			CloseProfilePictureEditorFunction(p1.navigation)
		end
	end, { p1.navigation, CloseProfileRoute })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: ShowEditProfileImageToast (upval), UseDispatchResult (copy), UseResult (copy)
		ShowEditProfileImageToast.showSaveSuccessToast(UseDispatchResult)
		UseResult()
	end, { UseDispatchResult, UseResult })
	local UseResult2 = ReactModule.useCallback(function(p2)
		-- upvalues: UseProfileWrapperContextModuleResult (copy), EnumsModule (upval)
		local NavigateTo = UseProfileWrapperContextModuleResult.navigateTo
		local Flags = { mountAnimation = true }
		
		if NavigateTo.itemOrBundleDetails then
			NavigateTo.itemOrBundleDetails(p2, EnumsModule.ItemTypes.Asset, Flags)
		else
			NavigateTo.itemDetails(p2, Flags)
		end
	end, { UseProfileWrapperContextModuleResult.navigateTo })
	local UseResult3 = ReactModule.useCallback(function(p2)
		-- upvalues: UseProfileWrapperContextModuleResult (copy), EnumsModule (upval)
		local PreparePurchaseItemFunction: (any, any) -> () = UseProfileWrapperContextModuleResult.navigateTo.preparePurchaseItem
		
		if PreparePurchaseItemFunction then
			PreparePurchaseItemFunction(p2, EnumsModule.ItemTypes.Asset)
		end
	end, { UseProfileWrapperContextModuleResult.navigateTo })
	local UseResult4 = ReactModule.useCallback(function()
		-- upvalues: UseProfileWrapperContextModuleResult (copy)
		local ShopForMoreEmotesFunction: () -> () = UseProfileWrapperContextModuleResult.navigateTo.shopForMoreEmotes
		
		if ShopForMoreEmotesFunction then
			ShopForMoreEmotesFunction()
		end
	end, { UseProfileWrapperContextModuleResult.navigateTo })
	local UseResult5 = if FFlagEditProfileImageR15UpgradePrompt then ReactModule.useCallback(function(p2)
		-- upvalues: UseProfileWrapperContextModuleResult (copy)
		local PromptR15UpgradeFunction: (any) -> () = UseProfileWrapperContextModuleResult.navigateTo.promptR15Upgrade
		
		if PromptR15UpgradeFunction then
			PromptR15UpgradeFunction(p2)
		end
	end, { UseProfileWrapperContextModuleResult.navigateTo }) else nil
	
	if FFlagEditProfileFramesImpression and FFlagEditProfileFramesEnabled then
		UseReportFramesImpressionModule()
	end
	local ModeParam = if p1.navigation.getParam then p1.navigation.getParam("mode", Enums.EditProfileImageMode.Default) else Enums.EditProfileImageMode.Default
	
	return ReactModule.createElement(View, {
		tag = "bg-surface-0",
		Size = if FFlagSplitPaneProfileEditFillPane and HasProfileSplitPaneEligibility then UDim2.fromScale(1, 1) elseif AXEditProfileImageFillCardHeight then UDim2.new(0, Largest, 1, 0) else UDim2.fromOffset(Largest, UseScreenSizeResult.Y),
		padding = { bottom = UDim.new(0, UseSelectorResult.bottom) }
	}, {
		Content = ReactModule.createElement(View, { tag = "size-full-full" }, {
			EditProfileImage = ReactModule.createElement(EditProfileImage, {
				mode = ModeParam,
				onClose = UseResult,
				onSaveSuccess = UseResult1,
				onOpenEmoteDetails = UseResult2,
				onPrepareRecommendedEmotePurchase = UseResult3,
				onShopForMoreEmotes = UseResult4,
				onPromptR15Upgrade = UseResult5,
				accountRigType = if FFlagEditProfileImageR15UpgradePrompt then UseProfileWrapperContextModuleResult.accountRigType else nil,
				renderRecommendedEmotePurchaseFooter = RenderRecommendedEmotePurchaseFooter,
				containerSize = if FFlagSplitPaneProfileEditFillPane and HasProfileSplitPaneEligibility then v1 else nil
			})
		}),
		DetailsInputBlocker = if UseSignalStateResult then ReactModule.createElement(View, {
			tag = "position-top-left size-full",
			ZIndex = 10,
			Active = true
		}) else nil
	})
end