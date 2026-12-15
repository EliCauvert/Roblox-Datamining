local BuildExperience = script:FindFirstAncestor("BuildExperience")
local ReactModule = require(BuildExperience.Parent.React)
local _ = require(BuildExperience.Chat.chatTypes)
local GetRemainingImageAttachmentsModule = require(BuildExperience.Chat.getRemainingImageAttachments)
local GetPhotoAttachmentFlowModule = require(BuildExperience.FilePicker.getPhotoAttachmentFlow)
local IsMacPlatformModule = require(BuildExperience.FilePicker.isMacPlatform)
local UsePickFilesModule = require(script.Parent.usePickFiles)
local FFlagBuildChatPickMacPhotosFromFilesModule = require(BuildExperience.Flags.FFlagBuildChatPickMacPhotosFromFiles)
local FFlagBuildChatCapturesMaxImagesMessageModule = require(BuildExperience.Flags.FFlagBuildChatCapturesMaxImagesMessage)
local FFlagBuildChatAttachmentTelemetryModule = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local config = { Source = "Library", MediaTypes = { "Image" } }
local config1 = {
	Uncompressed = {
		Source = "Files",
		Extensions = { "png", "jpg", "jpeg" },
		MimeTypes = { "image/png", "image/jpeg" }
	},
	Compressed = {
		Source = "Files",
		Extensions = { "png", "jpg", "jpeg", "webp" },
		MimeTypes = { "image/png", "image/jpeg", "image/webp" }
	}
}

local function getPickerOptions()
	-- upvalues: GetPhotoAttachmentFlowModule (copy), IsMacPlatformModule (copy), config1 (copy), config (copy)
	local PhotoAttachmentFlowModule = GetPhotoAttachmentFlowModule()
	
	return if PhotoAttachmentFlowModule == nil or not IsMacPlatformModule() then config else config1[PhotoAttachmentFlowModule]
end

return function(p1)
	-- upvalues: ReactModule (copy), GetPhotoAttachmentFlowModule (copy), FFlagBuildChatPickMacPhotosFromFilesModule (copy), getPickerOptions (copy), config (copy), UsePickFilesModule (copy), GetRemainingImageAttachmentsModule (copy), FFlagBuildChatCapturesMaxImagesMessageModule (copy), FFlagBuildChatAttachmentTelemetryModule (copy)
	local UseMemoResult = ReactModule.useMemo(function(): boolean
		-- upvalues: GetPhotoAttachmentFlowModule (upval)
		return GetPhotoAttachmentFlowModule() ~= nil
	end, {})
	
	return UsePickFilesModule({
		pickerOptions = if FFlagBuildChatPickMacPhotosFromFilesModule then ReactModule.useMemo(getPickerOptions, {}) else config,
		remainingCount = GetRemainingImageAttachmentsModule(p1.images),
		onAddPickedFiles = if UseMemoResult then p1.onAddPickedImages else nil,
		onPickAtLimit = if FFlagBuildChatCapturesMaxImagesMessageModule then p1.onPickAtLimit else nil,
		onPickFinished = if FFlagBuildChatAttachmentTelemetryModule then p1.onPickFinished else nil
	})
end