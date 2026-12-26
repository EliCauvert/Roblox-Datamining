-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local ResponsiveModule = require(Parent.Responsive)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local _ = require(script.Parent.chatTypes)
local FFlagBuildChatAttachPhotosModule = require(BuildExperience.Flags.FFlagBuildChatAttachPhotos)
local FIntBuildChatTextAttachmentMaxUtf16CodeUnitsModule = require(BuildExperience.Flags.FIntBuildChatTextAttachmentMaxUtf16CodeUnits)
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local UseLocalizedFileSizeModule = require(BuildExperience.utils.useLocalizedFileSize)
local Data = {
	NotSupported = LocalizationStringsModule.CHAT_ATTACHMENT_FILE_TYPES_NOT_SUPPORTED,
	TooLarge = LocalizationStringsModule.CHAT_ATTACHMENT_FILES_EXCEED_SIZE_LIMIT,
	LoadFailed = LocalizationStringsModule.CHAT_ATTACHMENTS_LOAD_FAILED,
	UploadFailed = LocalizationStringsModule.CHAT_IMAGE_UPLOAD_FAILED_CLICK_RETRY,
	ModerationTimedOut = LocalizationStringsModule.CHAT_IMAGE_UPLOAD_FAILED_CLICK_RETRY,
	Rejected = LocalizationStringsModule.CHAT_IMAGE_MOD_REJECTED
}
local Data1 = {
	UploadFailed = LocalizationStringsModule.CHAT_IMAGE_UPLOAD_FAILED_TAP_RETRY,
	ModerationTimedOut = LocalizationStringsModule.CHAT_IMAGE_UPLOAD_FAILED_TAP_RETRY
}

return function(p1, p2)
	-- upvalues: FFlagBuildChatAttachPhotosModule (copy), ResponsiveModule (copy), Data1 (copy), Data (copy), UseLocalizedFileSizeModule (copy), FIntBuildChatTextAttachmentMaxUtf16CodeUnitsModule (copy), UseLocalizationFunction (copy)
	local IsUsePreferredInputResultMatch = if FFlagBuildChatAttachPhotosModule then ResponsiveModule.usePreferredInput() == ResponsiveModule.Input.Touch else nil
	local Entry = if p1 == nil then nil else (if FFlagBuildChatAttachPhotosModule and IsUsePreferredInputResultMatch then Data1[p1] else nil) or Data[p1]
	local UseLocalizedFileSizeModuleResult = UseLocalizedFileSizeModule(if FFlagBuildChatAttachPhotosModule and p2 ~= nil then p2 else FIntBuildChatTextAttachmentMaxUtf16CodeUnitsModule)
	
	return UseLocalizationFunction({
		errorText = if Entry == nil then nil else { Entry, size = UseLocalizedFileSizeModuleResult }
	}).errorText
end