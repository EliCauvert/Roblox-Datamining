local BuildUI = script:FindFirstAncestor("BuildUI")
local Parent = BuildUI.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local _ = require(BuildUI.ChatCore)
local ChatDensityContextModule = require(script.Parent.ChatDensityContext)
local ChatHostModule = require(BuildUI.ChatHost)
local ChatImagePreviewListModule = require(script.Parent.ChatImagePreviewList)
local ChatResourceAttachmentListModule = require(script.Parent.ChatResourceAttachmentList)
local _ = require(BuildUI.ChatCore.chatTypes)
local EscapeRichTextModule = require(script.Parent.escapeRichText)
local UseAttachmentPreviewModule = require(script.Parent.useAttachmentPreview)
local UseReactiveValueModule = require(script.Parent.useReactiveValue)
local Menu = FoundationModule.Menu
local Text = FoundationModule.Text
local View = FoundationModule.View
local IconName = FoundationModule.Enums.IconName
local InputSize = FoundationModule.Enums.InputSize
local PopoverAlign = FoundationModule.Enums.PopoverAlign
local PopoverSide = FoundationModule.Enums.PopoverSide
local UseTokensFunction = FoundationModule.Hooks.useTokens
local StateLayer = {
	affordance = FoundationModule.Enums.StateLayerAffordance.None
}

local function CopyableBubble(Frame)
	-- upvalues: UseTokensFunction (copy), ChatDensityContextModule (copy), ReactModule (copy), EscapeRichTextModule (copy), ChatHostModule (copy), IconName (copy), Menu (copy), PopoverAlign (copy), PopoverSide (copy), InputSize (copy), Text (copy), StateLayer (copy)
	local UseTokensResult = UseTokensFunction()
	local UseChatTypographyTagsResult = ChatDensityContextModule.useChatTypographyTags()
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local CopyLabel = Frame.copyLabel or ChatHostModule.Translator:FormatByKey(ChatHostModule.ChatStringKeys.CHAT_COPY_TEXT)
	local OnCopyTextFunction = Frame.onCopyText
	local OnSecondaryActivatedFunction = Frame.onSecondaryActivated
	
	return ReactModule.createElement(Menu, {
		LayoutOrder = Frame.LayoutOrder,
		align = PopoverAlign.End,
		isOpen = UseStateResult,
		items = ReactModule.useMemo(function()
			-- upvalues: IconName (upval), CopyLabel (copy)
			return {
				{
					id = "copy-text",
					icon = IconName.TwoStackedSquares,
					text = CopyLabel
				}
			}
		end, { CopyLabel }),
		onActivated = ReactModule.useCallback(function(p1)
			-- upvalues: OnCopyTextFunction (copy), Frame (copy), ChatHostModule (upval), UseStateResult2 (copy)
			if p1 == "copy-text" then
				if OnCopyTextFunction == nil then
					ChatHostModule.copyToClipboard(Frame.messageText, { context = "Build-UserMessage" })
				else
					OnCopyTextFunction(Frame.messageText)
				end
			end
			UseStateResult2(false)
		end, { Frame.messageText, OnCopyTextFunction }),
		onPressedOutside = ReactModule.useCallback(function()
			-- upvalues: UseStateResult2 (copy)
			UseStateResult2(false)
		end, {}),
		side = PopoverSide.Bottom,
		size = InputSize.Medium
	}, {
		Bubble = ReactModule.createElement(Text, {
			LayoutOrder = 1,
			RichText = true,
			cornerRadius = UDim.new(0, UseTokensResult.Size.Size_500),
			onSecondaryActivated = ReactModule.useCallback(function()
				-- upvalues: OnSecondaryActivatedFunction (copy), UseStateResult2 (copy)
				if OnSecondaryActivatedFunction ~= nil then
					OnSecondaryActivatedFunction()
				end
				UseStateResult2(true)
			end, { OnSecondaryActivatedFunction }),
			stateLayer = StateLayer,
			Text = ReactModule.useMemo(function()
				-- upvalues: EscapeRichTextModule (upval), Frame (copy)
				return EscapeRichTextModule(Frame.messageText)
			end, { Frame.messageText }),
			tag = `auto-xy padding-medium {UseChatTypographyTagsResult.body} text-wrap text-align-x-left bg-shift-200 content-emphasis`,
			testId = Frame.bubbleTestId or "ChatUI.UserMessage.Bubble"
		})
	})
end

return ReactModule.memo(function(Frame)
	-- upvalues: UseReactiveValueModule (copy), UseAttachmentPreviewModule (copy), ReactModule (copy), ChatImagePreviewListModule (copy), ChatResourceAttachmentListModule (copy), CopyableBubble (copy), View (copy)
	local UseReactiveValueModuleResult = UseReactiveValueModule(Frame.message.text)
	local Images = Frame.message.images or {}
	local ResourceAttachments = Frame.message.resourceAttachments or {}
	local ChatUIUserMessage = UseAttachmentPreviewModule("ChatUI.UserMessage")
	local UseResult = ReactModule.useCallback(function(p1)
		-- upvalues: ResourceAttachments (copy), ChatUIUserMessage (copy)
		local ResourceAttachment = ResourceAttachments[p1]
		
		if ResourceAttachment ~= nil then
			local OpenPreview: () -> () = ChatUIUserMessage.getOpenPreview(ResourceAttachment)
			
			if OpenPreview ~= nil then
				OpenPreview()
			end
		end
	end, { ResourceAttachments, ChatUIUserMessage.getOpenPreview })
	local UseResult1 = ReactModule.useCallback(function(p1)
		-- upvalues: Images (copy), ChatUIUserMessage (copy)
		local Image = Images[p1]
		
		if Image ~= nil then
			local OpenImagePreview: () -> () = ChatUIUserMessage.getOpenImagePreview(Image)
			
			if OpenImagePreview ~= nil then
				OpenImagePreview()
			end
		end
	end, { Images, ChatUIUserMessage.getOpenImagePreview })
	local t = {}
	
	if Frame.renderAttachments == nil then
		if #Images > 0 then
			t.Images = ReactModule.createElement(ChatImagePreviewListModule, {
				LayoutOrder = 1,
				alignRight = true,
				testId = "ChatUI.UserMessage.Images",
				itemTestIdPrefix = "ChatUI.UserMessage.Image",
				images = Images,
				onActivate = UseResult1
			})
		end
		if #ResourceAttachments > 0 then
			t.Attachments = ReactModule.createElement(ChatResourceAttachmentListModule, {
				LayoutOrder = 2,
				alignRight = true,
				testId = "ChatUI.UserMessage.ResourceAttachments",
				itemTestIdPrefix = "ChatUI.UserMessage.Attachment",
				attachments = ResourceAttachments,
				onActivateAttachment = UseResult
			})
		end
	else
		t.Attachments = Frame.renderAttachments()
	end
	if UseReactiveValueModuleResult ~= "" then
		t.Bubble = ReactModule.createElement(CopyableBubble, {
			LayoutOrder = 3,
			messageText = UseReactiveValueModuleResult,
			copyLabel = Frame.copyLabel,
			onCopyText = Frame.onCopyText,
			onSecondaryActivated = Frame.onSecondaryActivated,
			bubbleTestId = Frame.bubbleTestId
		})
	end
	t.PreviewSheet = ChatUIUserMessage.sheet
	
	return ReactModule.createElement(View, {
		tag = "row gap-small size-full-0 auto-y",
		testId = "ChatUI.UserMessage",
		LayoutOrder = Frame.LayoutOrder
	}, {
		Spacer = ReactModule.createElement(View, { LayoutOrder = 1, tag = "fill" }),
		Message = ReactModule.createElement(View, {
			LayoutOrder = 2,
			Size = UDim2.fromScale(0.78, 0),
			tag = Frame.gapTag or "col align-x-right gap-xsmall auto-y"
		}, t)
	})
end)