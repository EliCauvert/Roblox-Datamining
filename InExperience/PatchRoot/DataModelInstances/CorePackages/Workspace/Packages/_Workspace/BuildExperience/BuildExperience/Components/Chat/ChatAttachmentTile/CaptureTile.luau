-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local ReactModule = require(BuildExperience.Parent.React)
local _ = require(BuildExperience.Chat.chatTypes)
local GetChatImageContentModule = require(BuildExperience.Chat.getChatImageContent)
local GetImageAttachmentStatusModule = require(BuildExperience.Chat.getImageAttachmentStatus)
local FFlagBuildChatAttachPhotosModule = require(BuildExperience.Flags.FFlagBuildChatAttachPhotos)
local FFlagBuildChatAttachmentTelemetryModule = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local FFlagBuildChatCompactMessageAttachmentsModule = require(BuildExperience.Flags.FFlagBuildChatCompactMessageAttachments)
local FFlagBuildChatPreviewImagesModule = require(BuildExperience.Flags.FFlagBuildChatPreviewImages)
local ChatAttachmentTileStatusModule = require(script.Parent.ChatAttachmentTileStatus)
local ImageTileModule = require(script.Parent.ImageTile)
local Data = {
	uploading = ChatAttachmentTileStatusModule.Loading,
	uploaded = ChatAttachmentTileStatusModule.Ready,
	failed = ChatAttachmentTileStatusModule.Error
}

return function(Frame)
	-- upvalues: FFlagBuildChatAttachmentTelemetryModule (copy), GetImageAttachmentStatusModule (copy), ChatAttachmentTileStatusModule (copy), Data (copy), FFlagBuildChatAttachPhotosModule (copy), FFlagBuildChatCompactMessageAttachmentsModule (copy), GetChatImageContentModule (copy), ReactModule (copy), ImageTileModule (copy), FFlagBuildChatPreviewImagesModule (copy)
	local Image = Frame.image
	local ImageAttachmentStatusModule = if FFlagBuildChatAttachmentTelemetryModule then GetImageAttachmentStatusModule(Image) elseif Image.uploadStatus == nil then ChatAttachmentTileStatusModule.Ready else Data[Image.uploadStatus]
	
	if ImageAttachmentStatusModule == nil then
		error(`CaptureTile cannot show uploadStatus {Image.uploadStatus}`)
	end
	local ChatImageContentModule = if FFlagBuildChatAttachPhotosModule or FFlagBuildChatCompactMessageAttachmentsModule then GetChatImageContentModule(Image) elseif typeof(Image.capture) == "Object" then Content.fromObject(Image.capture) else Image.uri
	
	if ChatImageContentModule == nil and (not FFlagBuildChatAttachPhotosModule or ImageAttachmentStatusModule == ChatAttachmentTileStatusModule.Ready) then
		error("CaptureTile needs a capture object or a uri")
	end
	return ReactModule.createElement(ImageTileModule, {
		image = ChatImageContentModule,
		imageAspectRatio = if FFlagBuildChatAttachPhotosModule then Image.aspectRatio else nil,
		status = ImageAttachmentStatusModule,
		onActivated = if FFlagBuildChatPreviewImagesModule then Frame.onActivated else nil,
		onRetry = Frame.onRetry,
		onRemove = Frame.onRemove,
		LayoutOrder = Frame.LayoutOrder,
		testId = Frame.testId or "CaptureTile"
	})
end