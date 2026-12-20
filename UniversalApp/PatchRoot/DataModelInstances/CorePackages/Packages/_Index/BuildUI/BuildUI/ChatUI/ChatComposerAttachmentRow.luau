local BuildUI = script:FindFirstAncestor("BuildUI")
local Parent = BuildUI.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ChatAttachmentTileModule = require(script.Parent.ChatAttachmentTile)
local ChatCoreModule = require(BuildUI.ChatCore)
local UseAttachmentPreviewModule = require(script.Parent.useAttachmentPreview)
local CaptureTile = ChatAttachmentTileModule.CaptureTile
local ChatAttachmentTileStatus = ChatAttachmentTileModule.ChatAttachmentTileStatus
local PastedTextTile = ChatAttachmentTileModule.PastedTextTile
local ResourceTile = ChatAttachmentTileModule.ResourceTile
local TextFileTile = ChatAttachmentTileModule.TextFileTile
local PastedTextAttachment = ChatCoreModule.pastedTextAttachment
local PickedTextFileAttachment = ChatCoreModule.pickedTextFileAttachment
local ScrollView = FoundationModule.ScrollView
local View = FoundationModule.View
local Visibility = FoundationModule.Enums.Visibility

local function _(p1)
	-- upvalues: ChatAttachmentTileStatus (copy)
	return if p1 == "Loading" then ChatAttachmentTileStatus.Loading elseif p1 == "Error" then ChatAttachmentTileStatus.Error else ChatAttachmentTileStatus.Ready
end

return function(Frame)
	-- upvalues: UseAttachmentPreviewModule (copy), PastedTextAttachment (copy), PickedTextFileAttachment (copy), ReactModule (copy), PastedTextTile (copy), TextFileTile (copy), ChatAttachmentTileStatus (copy), ResourceTile (copy), CaptureTile (copy), ScrollView (copy), Visibility (copy), View (copy)
	local TestId = Frame.testId or "ChatUI.Composer.AttachmentRow"
	local UseAttachmentPreviewModuleResult = UseAttachmentPreviewModule(TestId)
	local Elements = {}
	local LayoutOrder = 0
	
	for i, attachment in Frame.attachments do
		LayoutOrder += 1
		local PastedText = PastedTextAttachment.getPastedText(attachment)
		local FileName = PickedTextFileAttachment.getFileName(attachment)
		local OnRemove = if Frame.onRemoveAttachment == nil then nil else function()
			-- upvalues: Frame (copy), i (copy)
			Frame.onRemoveAttachment(i)
		end
		local OpenPreview = UseAttachmentPreviewModuleResult.getOpenPreview(attachment)
		local OpenPreview1 = if OpenPreview == nil then if Frame.onActivateAttachment == nil then nil else function()
			-- upvalues: Frame (copy), i (copy)
			Frame.onActivateAttachment(i)
		end else OpenPreview
		
		if PastedText ~= nil then
			Elements[`Attachment-{i}`] = ReactModule.createElement(PastedTextTile, {
				LayoutOrder = LayoutOrder,
				text = PastedText,
				onActivated = OpenPreview1,
				onRemove = OnRemove,
				testId = `{TestId}.Attachment.{i}`
			})
			continue
		end
		if FileName == nil then
			Elements[`Attachment-{i}`] = ReactModule.createElement(ResourceTile, {
				LayoutOrder = LayoutOrder,
				attachment = attachment,
				onActivated = OpenPreview1,
				onRemove = OnRemove,
				testId = `{TestId}.Attachment.{i}`
			})
		else
			local LoadStatus = if attachment.type == "resource" then attachment.loadStatus else nil
			Elements[`Attachment-{i}`] = ReactModule.createElement(TextFileTile, {
				LayoutOrder = LayoutOrder,
				fileName = FileName,
				status = if LoadStatus == "Loading" then ChatAttachmentTileStatus.Loading elseif LoadStatus == "Error" then ChatAttachmentTileStatus.Error else ChatAttachmentTileStatus.Ready,
				onActivated = OpenPreview1,
				onRemove = OnRemove,
				testId = `{TestId}.Attachment.{i}`
			})
		end
	end
	for i1, image in Frame.images do
		LayoutOrder += 1
		Elements[`Image-{i1}`] = ReactModule.createElement(CaptureTile, {
			LayoutOrder = LayoutOrder,
			image = image,
			onActivated = UseAttachmentPreviewModuleResult.getOpenImagePreview(image),
			onRetry = if Frame.onRetryImage == nil then nil else function()
				-- upvalues: Frame (copy), i1 (copy)
				Frame.onRetryImage(i1)
			end,
			onRemove = if Frame.onRemoveImage == nil then nil else function()
				-- upvalues: Frame (copy), i1 (copy)
				Frame.onRemoveImage(i1)
			end,
			testId = `{TestId}.Image.{i1}`
		})
	end
	return ReactModule.createElement(ReactModule.Fragment, nil, {
		Row = ReactModule.createElement(ScrollView, {
			tag = "size-full-0 auto-y",
			LayoutOrder = Frame.LayoutOrder,
			scroll = {
				AutomaticSize = Enum.AutomaticSize.Y,
				AutomaticCanvasSize = Enum.AutomaticSize.X,
				CanvasSize = UDim2.fromScale(0, 1),
				ScrollingDirection = Enum.ScrollingDirection.X,
				scrollBarVisibility = Visibility.None
			},
			selection = { Selectable = false },
			testId = TestId
		}, {
			Content = ReactModule.createElement(View, {
				tag = "row align-y-center gap-small auto-xy padding-x-large padding-top-large"
			}, Elements)
		}),
		Preview = UseAttachmentPreviewModuleResult.sheet
	})
end