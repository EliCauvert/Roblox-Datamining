-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local _ = require(BuildExperience.Chat.chatTypes)
local GetRemainingResourceAttachmentsModule = require(BuildExperience.Chat.getRemainingResourceAttachments)
local GetTextFilePickerExtensionsModule = require(BuildExperience.FilePicker.getTextFilePickerExtensions)
local UsePickFilesModule = require(script.Parent.usePickFiles)
local FFlagBuildChatPickAnyTextFileTypeModule = require(BuildExperience.Flags.FFlagBuildChatPickAnyTextFileType)
local FFlagBuildChatTextFilePickerExtraExtensionsModule = require(BuildExperience.Flags.FFlagBuildChatTextFilePickerExtraExtensions)
local FFlagBuildChatCapturesMaxImagesMessageModule = require(BuildExperience.Flags.FFlagBuildChatCapturesMaxImagesMessage)
local FFlagBuildChatAttachmentTelemetryModule = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local PickerOptions = {
	Source = "Files",
	Extensions = if FFlagBuildChatTextFilePickerExtraExtensionsModule then GetTextFilePickerExtensionsModule(game:GetService("UserInputService"):GetPlatform()) else { "txt", "md" },
	MimeTypes = if FFlagBuildChatPickAnyTextFileTypeModule then {
		"text/*",
		"application/json",
		"application/xml",
		"application/x-yaml"
	} else { "text/plain", "text/markdown" }
}

return function(p1)
	-- upvalues: UsePickFilesModule (copy), PickerOptions (copy), GetRemainingResourceAttachmentsModule (copy), FFlagBuildChatCapturesMaxImagesMessageModule (copy), FFlagBuildChatAttachmentTelemetryModule (copy)
	return UsePickFilesModule({
		pickerOptions = PickerOptions,
		remainingCount = GetRemainingResourceAttachmentsModule(p1.resourceAttachments),
		onAddPickedFiles = p1.onAddPickedTextFiles,
		onPickAtLimit = if FFlagBuildChatCapturesMaxImagesMessageModule then p1.onPickAtLimit else nil,
		onPickFinished = if FFlagBuildChatAttachmentTelemetryModule then p1.onPickFinished else nil
	})
end