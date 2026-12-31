local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local _ = require(AvatarWorkshop.Stores.AvatarStateTypes)
local _ = require(AvatarWorkshop.Stores.Creators.createOutfitSaverStore)
local _ = require(AvatarWorkshop.Stores.Creators.createSaveAvatarFlowStore)
local GetSaveAvatarFlowStoreModule = require(AvatarWorkshop.Stores.Getters.getSaveAvatarFlowStore)
local UseCanUseCustomOutfitNamesModule = require(AvatarWorkshop.Hooks.useCanUseCustomOutfitNames)
local UseDismissToastModule = require(AvatarWorkshop.Hooks.useDismissToast)
local UseShowToastModule = require(AvatarWorkshop.Hooks.useShowToast)
local SaveAvatarFlowStepEnumModule = require(AvatarWorkshop.Enums.SaveAvatarFlowStepEnum)
local _ = require(script.Parent.SaveAvatarFlowView)
local FFlagAvatarWorkshopUnifiedEventsModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopUnifiedEvents)
local SendUnifiedEventModule = if FFlagAvatarWorkshopUnifiedEventsModule then require(AvatarWorkshop.Telemetry.sendUnifiedEvent) else nil
local UnifiedEventElementsModule = if FFlagAvatarWorkshopUnifiedEventsModule then require(AvatarWorkshop.Telemetry.UnifiedEventElements) else nil
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local Config = if FFlagAvatarWorkshopUnifiedEventsModule then {
	[SaveAvatarFlowStepEnumModule.DuplicateNotice] = UnifiedEventElementsModule.DUPLICATE_AVATAR_CANCEL_BUTTON,
	[SaveAvatarFlowStepEnumModule.AddAvatar] = UnifiedEventElementsModule.ADD_AVATAR_CANCEL_BUTTON,
	[SaveAvatarFlowStepEnumModule.NameAvatar] = UnifiedEventElementsModule.NAME_AVATAR_CANCEL_BUTTON
} else nil
local config = {
	OutfitLimitReached = "Feature.Avatar.Message.ReachedMaxOutfits",
	InvalidName = "Feature.Avatar.Message.InvalidName",
	PermissionDenied = "Feature.Avatar.Message.UnknownErrorCreatingOutfit",
	SaveInProgress = "Feature.Avatar.Message.UnknownErrorCreatingOutfit",
	Other = "Feature.Avatar.Message.UnknownErrorCreatingOutfit"
}

return function()
	-- upvalues: UseSignalStateFunction (copy), GetSaveAvatarFlowStoreModule (copy), UseCanUseCustomOutfitNamesModule (copy), ReactModule (copy), UseLocalizationFunction (copy), config (copy), UseShowToastModule (copy), UseDismissToastModule (copy), SaveAvatarFlowStepEnumModule (copy), ButtonVariant (copy), FFlagAvatarWorkshopUnifiedEventsModule (copy), SendUnifiedEventModule (copy), UnifiedEventElementsModule (copy), Config (copy)
	local UseSignalStateResult = UseSignalStateFunction(GetSaveAvatarFlowStoreModule)
	local UseSignalStateResult1 = UseSignalStateFunction(UseSignalStateResult.getStep)
	local UseSignalStateResult2 = UseSignalStateFunction(UseSignalStateResult.getDuplicateOutfitName)
	local UseSignalStateResult3 = UseSignalStateFunction(UseSignalStateResult.getDefaultName)
	local UseSignalStateResult4 = UseSignalStateFunction(UseSignalStateResult.getSaveFailure)
	local UseSignalStateResult5 = UseSignalStateFunction(UseSignalStateResult.getCanRetry)
	local UseSignalStateResult6 = UseSignalStateFunction(UseSignalStateResult.getAddedAvatar)
	local UseCanUseCustomOutfitNamesModuleResult = UseCanUseCustomOutfitNamesModule()
	ReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult (copy)
		return function()
			-- upvalues: UseSignalStateResult (upval)
			UseSignalStateResult.cancel()
			UseSignalStateResult.dismissAddedAvatar()
		end
	end, { UseSignalStateResult })
	local UseLocalizationResult = UseLocalizationFunction({
		tryAgain = "Feature.AvatarWorkshop.Action.TryAgain",
		message = if UseSignalStateResult4 then config[UseSignalStateResult4] else "Feature.Avatar.Message.UnknownErrorCreatingOutfit"
	})
	local UseShowToastModuleResult = UseShowToastModule()
	local UseDismissToastModuleResult = UseDismissToastModule()
	local Retry = if UseSignalStateResult5 then UseSignalStateResult.retry else nil
	local Cancel = UseSignalStateResult.cancel
	local DismissFailure = UseSignalStateResult.dismissFailure
	local Message = if UseSignalStateResult1 == SaveAvatarFlowStepEnumModule.SaveFailed and UseSignalStateResult4 then UseLocalizationResult.message else nil
	local TryAgain = UseLocalizationResult.tryAgain
	ReactModule.useEffect(function()
		-- upvalues: Message (copy), Retry (copy), TryAgain (copy), ButtonVariant (upval), UseShowToastModuleResult (copy), DismissFailure (copy), UseDismissToastModuleResult (copy)
		if Message == nil then
			return function() end
		else
			local UseShowToastModuleResultResult = UseShowToastModuleResult({
				testId = "avatar-workshop-save-avatar-failed-toast",
				title = Message,
				actions = if Retry then {
					{
						text = TryAgain,
						variant = ButtonVariant.Emphasis,
						onActivated = Retry
					}
				} else nil,
				onDismiss = DismissFailure
			})
			
			return function()
				-- upvalues: UseDismissToastModuleResult (upval), UseShowToastModuleResultResult (copy)
				UseDismissToastModuleResult(UseShowToastModuleResultResult)
			end
		end
	end, {
		UseShowToastModuleResult, UseDismissToastModuleResult, Message, TryAgain,
		Retry, DismissFailure
	})
	local DismissAddedAvatarFunction = UseSignalStateResult.dismissAddedAvatar
	local Name = if UseSignalStateResult6 then UseSignalStateResult6.name else ""
	local CommonUIFeaturesLabelAvatar = UseLocalizationFunction({ name = "CommonUI.Features.Label.Avatar" })
	local Text = UseLocalizationFunction({
		text = {
			"Feature.AvatarWorkshop.Message.AvatarAdded",
			avatarName = if Name == "" then CommonUIFeaturesLabelAvatar.name else Name
		}
	}).text
	ReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult6 (copy), UseShowToastModuleResult (copy), Text (copy), DismissAddedAvatarFunction (copy)
		if UseSignalStateResult6 ~= nil then
			UseShowToastModuleResult({
				testId = "avatar-workshop-avatar-added-toast",
				title = Text
			})
			DismissAddedAvatarFunction()
			
			return
		end
	end, {
		UseShowToastModuleResult,
		DismissAddedAvatarFunction,
		UseSignalStateResult6,
		Text
	})
	local ConfirmAvatarFunction = UseSignalStateResult.confirmAvatar
	local UseResult = if FFlagAvatarWorkshopUnifiedEventsModule then ReactModule.useCallback(function()
		-- upvalues: SendUnifiedEventModule (upval), UnifiedEventElementsModule (upval), UseSignalStateResult (copy)
		SendUnifiedEventModule(UnifiedEventElementsModule.DUPLICATE_AVATAR_CONFIRM_BUTTON)
		UseSignalStateResult.confirmDuplicate()
	end, { UseSignalStateResult }) else nil
	local UseResult1 = if FFlagAvatarWorkshopUnifiedEventsModule then ReactModule.useCallback(function(p1)
		-- upvalues: SendUnifiedEventModule (upval), UnifiedEventElementsModule (upval), UseSignalStateResult (copy)
		SendUnifiedEventModule(UnifiedEventElementsModule.NAME_AVATAR_CONFIRM_BUTTON)
		UseSignalStateResult.confirmName(p1)
	end, { UseSignalStateResult }) else nil
	local UseResult2 = if FFlagAvatarWorkshopUnifiedEventsModule then ReactModule.useCallback(function()
		-- upvalues: UseSignalStateResult1 (copy), Config (upval), SendUnifiedEventModule (upval), UseSignalStateResult (copy)
		local Entry = if UseSignalStateResult1 then Config[UseSignalStateResult1] else nil
		
		if Entry then
			SendUnifiedEventModule(Entry)
		end
		UseSignalStateResult.cancel()
	end, { UseSignalStateResult, UseSignalStateResult1 }) else nil
	
	return {
		step = UseSignalStateResult1,
		duplicateOutfitName = UseSignalStateResult2 or "",
		defaultName = UseSignalStateResult3,
		onConfirmDuplicate = if FFlagAvatarWorkshopUnifiedEventsModule then UseResult else UseSignalStateResult.confirmDuplicate,
		onConfirmAvatar = ReactModule.useCallback(function(p1)
			-- upvalues: FFlagAvatarWorkshopUnifiedEventsModule (upval), SendUnifiedEventModule (upval), UnifiedEventElementsModule (upval), ConfirmAvatarFunction (copy), UseCanUseCustomOutfitNamesModuleResult (copy)
			if FFlagAvatarWorkshopUnifiedEventsModule then
				SendUnifiedEventModule(UnifiedEventElementsModule.ADD_AVATAR_CONFIRM_BUTTON)
			end
			ConfirmAvatarFunction(p1, UseCanUseCustomOutfitNamesModuleResult)
		end, {
			ConfirmAvatarFunction,
			UseCanUseCustomOutfitNamesModuleResult
		}),
		onConfirmName = if FFlagAvatarWorkshopUnifiedEventsModule then UseResult1 else UseSignalStateResult.confirmName,
		onCancel = if FFlagAvatarWorkshopUnifiedEventsModule then UseResult2 else Cancel
	}
end