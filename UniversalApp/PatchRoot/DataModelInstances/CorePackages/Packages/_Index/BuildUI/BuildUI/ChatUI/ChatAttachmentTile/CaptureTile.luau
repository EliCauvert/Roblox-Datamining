local BuildUI = script:FindFirstAncestor("BuildUI")
local ReactModule = require(BuildUI.Parent.React)
local ChatAttachmentTileStatusModule = require(script.Parent.ChatAttachmentTileStatus)
local ChatCoreModule = require(BuildUI.ChatCore)
local ImageTileModule = require(script.Parent.ImageTile)
local GetChatImageContentFunction = ChatCoreModule.getChatImageContent
local config = {
	uploading = ChatAttachmentTileStatusModule.Loading,
	uploaded = ChatAttachmentTileStatusModule.Ready,
	failed = ChatAttachmentTileStatusModule.Error
}

return function(Frame)
	-- upvalues: ChatAttachmentTileStatusModule (copy), config (copy), GetChatImageContentFunction (copy), ReactModule (copy), ImageTileModule (copy)
	local Image = Frame.image
	
	return ReactModule.createElement(ImageTileModule, {
		image = GetChatImageContentFunction(Image),
		imageAspectRatio = Image.aspectRatio,
		status = if Image.uploadStatus == nil then ChatAttachmentTileStatusModule.Ready else config[Image.uploadStatus] or ChatAttachmentTileStatusModule.Ready,
		onActivated = Frame.onActivated,
		onRetry = Frame.onRetry,
		onRemove = Frame.onRemove,
		LayoutOrder = Frame.LayoutOrder,
		testId = Frame.testId or "CaptureTile"
	})
end