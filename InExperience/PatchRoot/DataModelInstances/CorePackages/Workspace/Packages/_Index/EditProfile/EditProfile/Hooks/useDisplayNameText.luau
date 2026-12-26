-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
local TextKeysModule = require(EditProfile.Common.TextKeys)
local RealNamesInDisplayNamesIXPModule = require(EditProfile.Flags.RealNamesInDisplayNamesIXP)
local FFlagEditProfileDisplayNameUseUnder17DescriptionModule = require(EditProfile.Flags.FFlagEditProfileDisplayNameUseUnder17Description)
local UseRealNamesInDisplayNamesEnabledModule = require(script.Parent.useRealNamesInDisplayNamesEnabled)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local Data = {
	displayNameCaption = TextKeysModule.DisplayNameCaption,
	displayNameChangeError = TextKeysModule.DisplayNameError,
	displayNameChangeMixedCharactersError = TextKeysModule.DisplayNameError,
	displayNameModalCaption = TextKeysModule.DisplayNameModalCaption,
	displayNameCoolDownMessage = TextKeysModule.DisplayNameRecently,
	displayNameTooShortError = TextKeysModule.DisplayNameTooShort,
	displayNameUpdatedMessage = TextKeysModule.DisplayNameUpdated,
	displayNameEditMessage = TextKeysModule.EditDisplayName,
	displayNameTitle = TextKeysModule.DisplayName,
	nameTooShortError = TextKeysModule.NameTooShortError,
	nameTooLongError = TextKeysModule.NameTooLongError,
	nameUnsupportedCharsError = TextKeysModule.NameUnsupportedCharsError,
	nameInappropriateError = TextKeysModule.NameInappropriateError,
	nameHasChangedError = TextKeysModule.NameHasChangedError,
	nameNotAvailableError = TextKeysModule.NameNotAvailableError,
	searchForFriendsPrompt = TextKeysModule.SearchForFriendPrompt
}
local Data1 = {
	displayNameCaption = TextKeysModule.AgedUpDisplayNameConnectionsCaption,
	displayNameChangeError = TextKeysModule.AgedUpDisplayNameError,
	displayNameChangeMixedCharactersError = TextKeysModule.AgedUpDisplayNameMixedCharactersError,
	displayNameModalCaption = TextKeysModule.AgedUpDisplayNameModalCaption,
	displayNameCoolDownMessage = TextKeysModule.AgedUpDisplayNameRecently,
	displayNameTooShortError = TextKeysModule.AgedUpDisplayNameTooShort,
	displayNameUpdatedMessage = TextKeysModule.AgedUpDisplayNameUpdated,
	displayNameEditMessage = TextKeysModule.EditAgedUpDisplayName,
	displayNameTitle = TextKeysModule.AgedUpDisplayName,
	nameTooShortError = TextKeysModule.AgedUpNameTooShortError,
	nameTooLongError = TextKeysModule.AgedUpNameTooLongError,
	nameUnsupportedCharsError = TextKeysModule.AgedUpNameUnsupportedCharsError,
	nameInappropriateError = TextKeysModule.AgedUpNameInappropriateError,
	nameHasChangedError = TextKeysModule.AgedUpNameHasChangedError,
	nameNotAvailableError = TextKeysModule.AgedUpNameNotAvailableError,
	searchForFriendsPrompt = TextKeysModule.AgedUpSearchForFriendsPrompt
}

return function()
	-- upvalues: UseRealNamesInDisplayNamesEnabledModule (copy), RealNamesInDisplayNamesIXPModule (copy), Data1 (copy), Data (copy), FFlagEditProfileDisplayNameUseUnder17DescriptionModule (copy), UseLocalizationFunction (copy)
	local UseRealNamesInDisplayNamesEnabledModuleResult = UseRealNamesInDisplayNamesEnabledModule()
	local Data2 = if RealNamesInDisplayNamesIXPModule.useIsExperimentEnabled({ isExposureEnabled = true }) and UseRealNamesInDisplayNamesEnabledModuleResult then Data1 else Data
	local Data3 = Data2
	
	if FFlagEditProfileDisplayNameUseUnder17DescriptionModule then
		Data3 = table.clone(Data2)
		Data3.displayNameCaption = Data.displayNameCaption
		Data3.displayNameModalCaption = Data.displayNameModalCaption
	end
	return UseLocalizationFunction(Data3)
end