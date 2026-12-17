local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local LocalizationModule = require(Parent.Localization)
local SignalsReactModule = require(Parent.SignalsReact)
local FFlagAvatarWorkshopBuildPageModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopBuildPage)
local FFlagAvatarWorkshopPreviewCategoryFocusModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopPreviewCategoryFocus)
local _ = require(script.Parent.CurrentAvatarPreviewView)
local _ = require(AvatarWorkshop.Constants.InventoryPagesData)
local GetAvatarStateStoreModule = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local UseSignalStateFunction = SignalsReactModule.useSignalState

return function(p1)
	-- upvalues: UseSignalStateFunction (copy), GetAvatarStateStoreModule (copy), FFlagAvatarWorkshopBuildPageModule (copy), UseLocalizationFunction (copy), FFlagAvatarWorkshopPreviewCategoryFocusModule (copy)
	local UseSignalStateResult = UseSignalStateFunction(GetAvatarStateStoreModule)
	local UseSignalStateResult1 = UseSignalStateFunction(if FFlagAvatarWorkshopBuildPageModule then UseSignalStateResult.getPreviewedAvatarState else UseSignalStateResult.getAvatarState)
	local UseSignalStateResult2 = UseSignalStateFunction(UseSignalStateResult.getLoadCurrentAvatarFailed)
	local UseLocalizationResult = UseLocalizationFunction({
		loadAvatarError = "Feature.Avatar.Message.FailedToLoadAvatar",
		tryAgain = "Feature.AvatarWorkshop.Action.TryAgain"
	})
	
	return {
		avatarState = UseSignalStateResult1,
		pageData = if FFlagAvatarWorkshopPreviewCategoryFocusModule and p1 then p1.pageData else nil,
		loadFailed = UseSignalStateResult2,
		loadErrorText = UseLocalizationResult.loadAvatarError,
		tryAgainText = UseLocalizationResult.tryAgain,
		onTryAgain = UseSignalStateResult.loadCurrentAvatar
	}
end