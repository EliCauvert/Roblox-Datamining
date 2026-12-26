-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.7ms ]]

local SocialUpsell = script:FindFirstAncestor("SocialUpsell")
local Parent = SocialUpsell.Parent
local ReactModule = require(Parent.React)
local SharedFlagsModule = require(Parent.SharedFlags)
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local FoundationCloudAssetsModule = require(Parent.FoundationCloudAssets)
local FIntCommsFAELockTimestampModule = require(SocialUpsell.Flag.FIntCommsFAELockTimestamp)
local UpsellOverlayModule = require(SocialUpsell.Components.UpsellOverlay)
local CreateCommonOverlayPropsModule = require(SocialUpsell.Utils.createCommonOverlayProps)
local StartFacialAgeEstimationModule = require(SocialUpsell.Thunks.startFacialAgeEstimation)
local UpsellEntrySurfaceTypeModule = require(SocialUpsell.Analytics.Enum.UpsellEntrySurfaceType)
local SocialUpsellTypeModule = require(SocialUpsell.Enum.SocialUpsellType)
local UpsellComponentModule = require(SocialUpsell.Analytics.Enum.UpsellComponent)
local FFlagEnableCountdownBadgeModule = require(SocialUpsell.Flag.FFlagEnableCountdownBadge)
local Assets = FoundationCloudAssetsModule.Assets
local PreloadAssetFunction: (any) -> () = FoundationCloudAssetsModule.preloadAsset
PreloadAssetFunction("pictograms/chat_security")
local PictogramsChatSecurity = Assets["pictograms/chat_security"]
local AssetId = PictogramsChatSecurity and PictogramsChatSecurity.assetId or nil
local FFlagAddFriendsPageFAEUpsell = SharedFlagsModule.FFlagAddFriendsPageFAEUpsell
local AssetId1 = nil

if FFlagAddFriendsPageFAEUpsell then
	PreloadAssetFunction("pictograms/lock_closed")
	local PictogramsLockClosed = Assets["pictograms/lock_closed"]
	AssetId1 = PictogramsLockClosed and PictogramsLockClosed.assetId or nil
end
local UseSocialUpsellOverlayControllerModule = require(SocialUpsell.Hooks.useSocialUpsellOverlayController)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local FFlagEnableAEGIS2CommsFAEUpsell = SharedFlagsModule.FFlagEnableAEGIS2CommsFAEUpsell
local AEGISPhase2ShowImageOnFAEOverlay = game:DefineFastFlag("AEGISPhase2ShowImageOnFAEOverlay", false)
local ForceAegisPhase2Modal = game:DefineFastFlag("ForceAegisPhase2Modal", false)

return function(p1)
	-- upvalues: UseDispatchFunction (copy), UseSocialUpsellOverlayControllerModule (copy), UseLocalizationFunction (copy), FFlagAddFriendsPageFAEUpsell (copy), FFlagEnableAEGIS2CommsFAEUpsell (copy), ReactModule (copy), ForceAegisPhase2Modal (copy), UpsellEntrySurfaceTypeModule (copy), UpsellComponentModule (copy), StartFacialAgeEstimationModule (copy), SocialUpsellTypeModule (copy), FFlagEnableCountdownBadgeModule (copy), FIntCommsFAELockTimestampModule (copy), UpsellOverlayModule (copy), CreateCommonOverlayPropsModule (copy), AssetId1 (ref), AEGISPhase2ShowImageOnFAEOverlay (copy), AssetId (copy)
	local p2 = p1 or {}
	local UseDispatchResult = UseDispatchFunction()
	local UseSocialUpsellOverlayControllerModuleResult = UseSocialUpsellOverlayControllerModule(p2.isInExperience)
	local UseLocalizationResult = UseLocalizationFunction({
		ToKeepChattingLetsCheckYourAge = "Feature.FAE.Label.ToKeepChattingLetsCheckYourAge",
		ModalBodyInApp = "Feature.FAE.Label.ModalBodyInApp",
		LetsCheckYourAgeSoYouCanUseChat = "Feature.FAE.Label.LetsCheckYourAgeSoYouCanUseChat",
		ModalBodyInAppV3 = "Feature.FAE.Label.ModalBodyInAppV3",
		YourSafetyMattersLetsCheckYourAge = "Feature.FAE.Label.YourSafetyMattersLetsCheckYourAge",
		YouNeedAnAgeCheckToUseChatThisMakesChatSafer = "Feature.FAE.Label.YouNeedAnAgeCheckToUseChatThisMakesChatSafer",
		Continue = "Feature.FAE.Action.Continue",
		ThisHelpsYouToChatSafelyItOnlyTakesAMoment = "Feature.FAE.Label.ThisHelpsYouToChatSafelyItOnlyTakesAMoment",
		LetsCheckYourAge = "Feature.FAE.Label.LetsCheckYourAge",
		ToAddTrustedFriendDoAgeCheck = "Feature.FAE.Label.ModalBodyTFUnlock",
		ChatWithFriends = if FFlagAddFriendsPageFAEUpsell then "Feature.FAE.Label.ChatWithFriends" else nil,
		GetASecureAgeCheckToUnlockChatAndAddTrustedFriends = if FFlagAddFriendsPageFAEUpsell then "Feature.FAE.Label.GetASecureAgeCheckToUnlockChatAndAddTrustedFriends" else nil,
		Unlock = if FFlagAddFriendsPageFAEUpsell then "Feature.FAE.Action.Unlock" else nil,
		ThisAllowsYouToChatSafelyItOnlyTakesAMoment = if FFlagEnableAEGIS2CommsFAEUpsell then "Feature.FAE.Label.ThisAllowsYouToChatSafelyItOnlyTakesAMoment" else nil,
		UnlockChat = if FFlagEnableAEGIS2CommsFAEUpsell then "Feature.FAE.Action.UnlockChat" else nil
	})
	local UseRefResult = ReactModule.useRef(false)
	local UseMemoResult, UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: FFlagEnableAEGIS2CommsFAEUpsell (upval), ForceAegisPhase2Modal (upval), p2 (copy), UseLocalizationResult (copy), UpsellEntrySurfaceTypeModule (upval), UpsellComponentModule (upval), FFlagAddFriendsPageFAEUpsell (upval)
		if FFlagEnableAEGIS2CommsFAEUpsell and (ForceAegisPhase2Modal or p2.isPhase2) then
			return UseLocalizationResult.LetsCheckYourAgeSoYouCanUseChat, UseLocalizationResult.ThisHelpsYouToChatSafelyItOnlyTakesAMoment
		elseif p2.upsellEntrySurface == UpsellEntrySurfaceTypeModule.Homepage and p2.upsellEntryComponent == UpsellComponentModule.Modal or p2.upsellEntrySurface == UpsellEntrySurfaceTypeModule.NotifPush then
			return UseLocalizationResult.YourSafetyMattersLetsCheckYourAge, UseLocalizationResult.YouNeedAnAgeCheckToUseChatThisMakesChatSafer
		elseif FFlagAddFriendsPageFAEUpsell and p2.upsellEntrySurface == UpsellEntrySurfaceTypeModule.AddFriendsPage then
			return UseLocalizationResult.ChatWithFriends, UseLocalizationResult.GetASecureAgeCheckToUnlockChatAndAddTrustedFriends
		elseif p2.upsellEntrySurface == UpsellEntrySurfaceTypeModule.TrustedFriends or p2.upsellEntrySurface == UpsellEntrySurfaceTypeModule.TrustedFriendsInExperience then
			return UseLocalizationResult.LetsCheckYourAge, UseLocalizationResult.ToAddTrustedFriendDoAgeCheck
		else
			return UseLocalizationResult.LetsCheckYourAgeSoYouCanUseChat, UseLocalizationResult.ModalBodyInAppV3
		end
	end, {
		if FFlagEnableAEGIS2CommsFAEUpsell then p2.isPhase2 else nil,
		p2.upsellEntrySurface,
		UseLocalizationResult,
		if FFlagAddFriendsPageFAEUpsell then p2.upsellEntryComponent else nil
	})
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseSocialUpsellOverlayControllerModuleResult (copy), p2 (copy), FFlagEnableAEGIS2CommsFAEUpsell (upval), UseDispatchResult (copy), StartFacialAgeEstimationModule (upval), SocialUpsellTypeModule (upval)
		UseSocialUpsellOverlayControllerModuleResult.closeSocialOverlay()
		
		if p2.onAccept then
			p2.onAccept()
		end
		if game.JobId == "" or FFlagEnableAEGIS2CommsFAEUpsell then
			UseDispatchResult(StartFacialAgeEstimationModule(if p2.shouldIncludeVPC then p2.entryPointEventCtx or SocialUpsellTypeModule.FacialAgeEstimation .. (p2.upsellEntrySurface or "") else p2.entryPointEventCtx, p2.onSuccess, p2.onFailure, p2.upsellEntrySurface, if FFlagEnableAEGIS2CommsFAEUpsell then p2.isInExperience else nil, p2.shouldIncludeVPC))
		end
	end, {
		UseDispatchResult,
		UseSocialUpsellOverlayControllerModuleResult.closeSocialOverlay,
		p2.upsellEntrySurface, p2.entryPointEventCtx, p2.onAccept,
		p2.onSuccess, p2.onFailure, p2.isInExperience, p2.shouldIncludeVPC
	})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: p2 (copy)
		if p2.onDismiss then
			p2.onDismiss()
		end
	end, { p2.onDismiss })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: FFlagEnableCountdownBadgeModule (upval), p2 (copy), FIntCommsFAELockTimestampModule (upval)
		return if FFlagEnableCountdownBadgeModule and p2.countDownBadgeText then {
			text = p2.countDownBadgeText,
			deadlineUtcTimestamp = FIntCommsFAELockTimestampModule
		} else nil
	end, { p2.countDownBadgeText })
	local UseMemoResult3 = ReactModule.useMemo(function()
		-- upvalues: FFlagAddFriendsPageFAEUpsell (upval), p2 (copy), UpsellEntrySurfaceTypeModule (upval), UseLocalizationResult (copy), FFlagEnableAEGIS2CommsFAEUpsell (upval), ForceAegisPhase2Modal (upval), UseResult (copy)
		return {
			text = if FFlagAddFriendsPageFAEUpsell and p2.upsellEntrySurface == UpsellEntrySurfaceTypeModule.AddFriendsPage then UseLocalizationResult.Unlock elseif FFlagEnableAEGIS2CommsFAEUpsell and (ForceAegisPhase2Modal or p2.isPhase2) then if p2.isInExperience then UseLocalizationResult.Continue else UseLocalizationResult.UnlockChat else UseLocalizationResult.Continue,
			onActivated = UseResult
		}
	end, {
		if FFlagEnableAEGIS2CommsFAEUpsell then p2.isPhase2 else nil,
		p2.isInExperience,
		UseLocalizationResult,
		UseResult,
		if FFlagAddFriendsPageFAEUpsell then p2.upsellEntrySurface else nil
	})
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), p2 (copy)
		if not UseRefResult.current and p2.onMounted then
			p2.onMounted()
		end
		UseRefResult.current = true
	end, { p2.onMounted })
	
	return ReactModule.createElement(UpsellOverlayModule, CreateCommonOverlayPropsModule({
		onClose = UseResult1,
		countDownBadge = UseMemoResult1,
		bodyText = UseMemoResult2,
		title = UseMemoResult,
		imageId = if FFlagAddFriendsPageFAEUpsell and p2.upsellEntrySurface == UpsellEntrySurfaceTypeModule.AddFriendsPage then AssetId1 elseif FFlagEnableAEGIS2CommsFAEUpsell and (ForceAegisPhase2Modal or p2.isPhase2) and (not AEGISPhase2ShowImageOnFAEOverlay and p2.isInExperience) then nil else AssetId,
		primaryAction = UseMemoResult3,
		impressionId = p2.impressionId,
		upsellEntryComponent = p2.upsellEntryComponent,
		upsellEntrySurface = p2.upsellEntrySurface,
		upsellPurpose = SocialUpsellTypeModule.FacialAgeEstimation,
		containerRef = p2.containerRef
	}, p2))
end