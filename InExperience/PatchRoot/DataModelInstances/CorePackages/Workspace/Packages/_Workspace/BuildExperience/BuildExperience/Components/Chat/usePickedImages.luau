-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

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
local Config = { Source = "Library", MediaTypes = { "Image" } }
local Config1 = {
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
	-- upvalues: GetPhotoAttachmentFlowModule (copy), IsMacPlatformModule (copy), Config1 (copy), Config (copy)
	local PhotoAttachmentFlowModule = GetPhotoAttachmentFlowModule()
	
	return if PhotoAttachmentFlowModule == nil or not IsMacPlatformModule() then Config else Config1[PhotoAttachmentFlowModule]
end

return function(p1)
	-- upvalues: ReactModule (copy), GetPhotoAttachmentFlowModule (copy), FFlagBuildChatPickMacPhotosFromFilesModule (copy), getPickerOptions (copy), Config (copy), UsePickFilesModule (copy), GetRemainingImageAttachmentsModule (copy), FFlagBuildChatCapturesMaxImagesMessageModule (copy), FFlagBuildChatAttachmentTelemetryModule (copy)
	local UseMemoResult = ReactModule.useMemo(function(): boolean
		-- upvalues: GetPhotoAttachmentFlowModule (upval)
		return GetPhotoAttachmentFlowModule() ~= nil
	end, {})
	
	return UsePickFilesModule({
		pickerOptions = if FFlagBuildChatPickMacPhotosFromFilesModule then ReactModule.useMemo(getPickerOptions, {}) else Config,
		remainingCount = GetRemainingImageAttachmentsModule(p1.images),
		onAddPickedFiles = if UseMemoResult then p1.onAddPickedImages else nil,
		onPickAtLimit = if FFlagBuildChatCapturesMaxImagesMessageModule then p1.onPickAtLimit else nil,
		onPickFinished = if FFlagBuildChatAttachmentTelemetryModule then p1.onPickFinished else nil
	})
end