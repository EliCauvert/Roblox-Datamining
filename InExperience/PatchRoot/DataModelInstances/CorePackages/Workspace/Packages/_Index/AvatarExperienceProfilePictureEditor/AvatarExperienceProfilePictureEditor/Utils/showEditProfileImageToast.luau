-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local ToastRoduxModule = require(AvatarExperienceProfilePictureEditor.Parent.ToastRodux)
local TextKeysModule = require(AvatarExperienceProfilePictureEditor.Common.TextKeys)
local ToastType = ToastRoduxModule.Enums.ToastType
local SetCurrentToastMessageFunction = ToastRoduxModule.Actions.SetCurrentToastMessage
local Data = {
	toastMessage = "Feature.Profile.Heading.ProfilePictureSaved",
	isLocalized = false,
	toastType = ToastType.SuccessConfirmation
}
local Data1 = {
	isLocalized = false,
	toastMessage = TextKeysModule.SaveFailed,
	toastType = ToastType.NetworkingError
}

return {
	showSaveSuccessToast = function(Callback: (any) -> ())
		-- upvalues: SetCurrentToastMessageFunction (copy), Data (copy)
		Callback(SetCurrentToastMessageFunction(Data))
	end,
	showSaveFailureToast = function(Callback: (any) -> ())
		-- upvalues: SetCurrentToastMessageFunction (copy), Data1 (copy)
		Callback(SetCurrentToastMessageFunction(Data1))
	end
}