local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseSignalStateFunction = SignalsReactModule.useSignalState
local FFlagAvatarWorkshopGamepadSupportModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopGamepadSupport)
local DialogPreviewClaimsModule = require(AvatarWorkshop.Utils.dialogPreviewClaims)
local _ = require(AvatarWorkshop.Components.AvatarPreview.useAvatarPreviewViewModel)
local _ = require(AvatarWorkshop.Stores.AvatarStateTypes)
local GetAvatarStateStoreModule = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)
local _ = require(script.Parent.AddAvatarDialogView)

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), UseSignalStateFunction (copy), GetAvatarStateStoreModule (copy), ReactModule (copy), FFlagAvatarWorkshopGamepadSupportModule (copy), DialogPreviewClaimsModule (copy)
	local UseLocalizationResult = UseLocalizationFunction({
		title = "Feature.AvatarWorkshop.Heading.AddAvatar",
		body = "Feature.AvatarWorkshop.Description.AddAvatar",
		add = "Feature.Avatar.Label.Add",
		cancel = "Feature.Avatar.Action.Cancel",
		previewFailed = "Feature.Avatar.Message.FailedToLoadAvatar",
		tryAgain = "Feature.AvatarWorkshop.Action.TryAgain"
	})
	local UseSignalStateResult = UseSignalStateFunction(GetAvatarStateStoreModule)
	local UseSignalStateResult1 = UseSignalStateFunction(UseSignalStateResult.getAvatarState)
	local UseSignalStateResult2 = UseSignalStateFunction(UseSignalStateResult.getLoadCurrentAvatarFailed)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(p2)
	end, {})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(nil)
	end, {})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseSignalStateResult1 (copy), UseResult (copy), FFlagAvatarWorkshopGamepadSupportModule (upval)
		return if UseSignalStateResult1 == nil then nil else {
			avatarState = UseSignalStateResult1,
			onBuildFailed = UseResult,
			gamepadActionName = if FFlagAvatarWorkshopGamepadSupportModule then "AvatarWorkshopAddAvatarPreviewGamepad" else nil
		}
	end, { UseSignalStateResult1, UseResult })
	local IsUseStateResultMatch: boolean = UseSignalStateResult1 ~= nil and UseStateResult == UseSignalStateResult1
	
	if FFlagAvatarWorkshopGamepadSupportModule then
		local NoIsUseStateResultMatch: boolean = UseMemoResult ~= nil and not IsUseStateResultMatch
		ReactModule.useEffect(function()
			-- upvalues: NoIsUseStateResultMatch (copy), DialogPreviewClaimsModule (upval)
			return if NoIsUseStateResultMatch then DialogPreviewClaimsModule.claim() else function() end
		end, { NoIsUseStateResultMatch })
	end
	local OnConfirmFunction = p1.onConfirm
	
	return {
		previewProps = UseMemoResult,
		hasLoadFailed = UseSignalStateResult1 == nil and UseSignalStateResult2,
		onRetryLoad = UseSignalStateResult.loadCurrentAvatar,
		hasPreviewFailed = IsUseStateResultMatch,
		onRetryPreview = UseResult1,
		onConfirm = ReactModule.useCallback(function()
			-- upvalues: UseSignalStateResult1 (copy), OnConfirmFunction (copy)
			if UseSignalStateResult1 then
				OnConfirmFunction(UseSignalStateResult1)
			end
		end, { UseSignalStateResult1, OnConfirmFunction }),
		onCancel = p1.onCancel,
		titleText = UseLocalizationResult.title,
		bodyText = UseLocalizationResult.body,
		addText = UseLocalizationResult.add,
		cancelText = UseLocalizationResult.cancel,
		previewFailedText = UseLocalizationResult.previewFailed,
		tryAgainText = UseLocalizationResult.tryAgain
	}
end