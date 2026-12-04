local BuildExperience = script:FindFirstAncestor("BuildExperience")
local ReactModule = require(BuildExperience.Parent.React)
local _ = require(BuildExperience.Chat.chatTypes)
local GetChatImageContentModule = require(BuildExperience.Chat.getChatImageContent)
local FFlagBuildChatAttachPhotosModule = require(BuildExperience.Flags.FFlagBuildChatAttachPhotos)
local FFlagBuildChatCompactMessageAttachmentsModule = require(BuildExperience.Flags.FFlagBuildChatCompactMessageAttachments)
local FFlagBuildChatPreviewImagesModule = require(BuildExperience.Flags.FFlagBuildChatPreviewImages)
local ChatAttachmentTileStatusModule = require(script.Parent.ChatAttachmentTileStatus)
local ImageTileModule = require(script.Parent.ImageTile)
local config = {
	uploading = ChatAttachmentTileStatusModule.Loading,
	uploaded = ChatAttachmentTileStatusModule.Ready,
	failed = ChatAttachmentTileStatusModule.Error
}

return function(Frame)
	-- upvalues: ChatAttachmentTileStatusModule (copy), config (copy), FFlagBuildChatAttachPhotosModule (copy), FFlagBuildChatCompactMessageAttachmentsModule (copy), GetChatImageContentModule (copy), ReactModule (copy), ImageTileModule (copy), FFlagBuildChatPreviewImagesModule (copy)
	local Image = Frame.image
	local Ready = if Image.uploadStatus == nil then ChatAttachmentTileStatusModule.Ready else config[Image.uploadStatus]
	
	if Ready == nil then
		error(`CaptureTile cannot show uploadStatus {Image.uploadStatus}`)
	end
	local ChatImageContentModule = if FFlagBuildChatAttachPhotosModule or FFlagBuildChatCompactMessageAttachmentsModule then GetChatImageContentModule(Image) elseif typeof(Image.capture) == "Object" then Content.fromObject(Image.capture) else Image.uri
	
	if ChatImageContentModule == nil and (not FFlagBuildChatAttachPhotosModule or Ready == ChatAttachmentTileStatusModule.Ready) then
		error("CaptureTile needs a capture object or a uri")
	end
	return ReactModule.createElement(ImageTileModule, {
		image = ChatImageContentModule,
		imageAspectRatio = if FFlagBuildChatAttachPhotosModule then Image.aspectRatio else nil,
		status = Ready,
		onActivated = if FFlagBuildChatPreviewImagesModule then Frame.onActivated else nil,
		onRetry = Frame.onRetry,
		onRemove = Frame.onRemove,
		LayoutOrder = Frame.LayoutOrder,
		testId = Frame.testId or "CaptureTile"
	})
end