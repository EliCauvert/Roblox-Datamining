local BuildExperience = script:FindFirstAncestor("BuildExperience")
local ReactModule = require(BuildExperience.Parent.React)
local _ = require(BuildExperience.Chat.chatTypes)
local ChatAttachmentTileStatusModule = require(script.Parent.ChatAttachmentTileStatus)
local ImageTileModule = require(script.Parent.ImageTile)
local config = {
	uploading = ChatAttachmentTileStatusModule.Loading,
	uploaded = ChatAttachmentTileStatusModule.Ready,
	failed = ChatAttachmentTileStatusModule.Error
}

return function(Frame)
	-- upvalues: ChatAttachmentTileStatusModule (copy), config (copy), ReactModule (copy), ImageTileModule (copy)
	local Image = Frame.image
	local Ready = if Image.uploadStatus == nil then ChatAttachmentTileStatusModule.Ready else config[Image.uploadStatus]
	
	if Ready == nil then
		error(`CaptureTile cannot show uploadStatus {Image.uploadStatus}`)
	end
	local Content = if typeof(Image.capture) == "Object" then Content.fromObject(Image.capture) else Image.uri
	
	if Content == nil then
		error("CaptureTile needs a capture object or a uri")
	end
	return ReactModule.createElement(ImageTileModule, {
		image = Content,
		status = Ready,
		onRetry = Frame.onRetry,
		onRemove = Frame.onRemove,
		LayoutOrder = Frame.LayoutOrder,
		testId = Frame.testId or "CaptureTile"
	})
end