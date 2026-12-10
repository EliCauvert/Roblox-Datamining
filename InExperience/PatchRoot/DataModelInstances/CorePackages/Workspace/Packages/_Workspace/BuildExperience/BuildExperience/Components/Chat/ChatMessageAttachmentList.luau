local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local AttachmentIconModule = require(script.Parent.ChatAttachmentTile.AttachmentIcon)
local ChatAttachmentOverflowMenuModule = require(script.Parent.ChatAttachmentOverflowMenu)
local _ = require(BuildExperience.Chat.chatTypes)
local FFlagBuildChatAttachmentOverflowMenuModule = require(BuildExperience.Flags.FFlagBuildChatAttachmentOverflowMenu)
local FFlagBuildChatAttachmentTelemetryModule = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local FFlagBuildChatAttachmentOverflowPreviewModule = require(BuildExperience.Flags.FFlagBuildChatAttachmentOverflowPreview)
local FFlagBuildChatPreviewImagesModule = require(BuildExperience.Flags.FFlagBuildChatPreviewImages)
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local PastedTextAttachmentModule = require(BuildExperience.Chat.pastedTextAttachment)
local PickedTextFileAttachmentModule = require(BuildExperience.Chat.pickedTextFileAttachment)
local CollapseWhitespaceModule = require(script.Parent.ChatAttachmentTile.collapseWhitespace)
local GetChatImageContentModule = require(BuildExperience.Chat.getChatImageContent)
local UseAttachmentPreviewModule = require(script.Parent.useAttachmentPreview)
local Chip = FoundationModule.Chip
local Icon = FoundationModule.Icon
local Image = FoundationModule.Image
local View = FoundationModule.View
local ChipSize = FoundationModule.Enums.ChipSize
local ChipVariant = FoundationModule.Enums.ChipVariant
local IconName = FoundationModule.Enums.IconName
local IconSize = FoundationModule.Enums.IconSize
local UseTokensFunction = FoundationModule.Hooks.useTokens

local function ignoreItemPress() end

local function getHiddenImageNameStrings(CountImages)
	-- upvalues: LocalizationStringsModule (copy)
	local t = {}
	
	for i = 4, CountImages do
		t[`Image-{i}`] = {
			LocalizationStringsModule.CHAT_ATTACHMENT_IMAGE_NUMBER,
			number = i
		}
	end
	return t
end

local function _(p1)
	-- upvalues: PastedTextAttachmentModule (copy), CollapseWhitespaceModule (copy), PickedTextFileAttachmentModule (copy)
	local PastedText = PastedTextAttachmentModule.getPastedText(p1)
	
	return if PastedText == nil then if p1.type == "resource_link" then p1.name else PickedTextFileAttachmentModule.getFileName(p1) or p1.resource.uri else CollapseWhitespaceModule(PastedText)
end

local function Tile(Frame)
	-- upvalues: ReactModule (copy), View (copy)
	return ReactModule.createElement(View, {
		tag = "size-800-800 radius-medium bg-shift-200",
		LayoutOrder = Frame.LayoutOrder,
		testId = Frame.testId
	}, {
		Content = ReactModule.createElement(ReactModule.Fragment, nil, Frame.children),
		Press = if Frame.onActivated == nil then nil else ReactModule.createElement(View, {
			tag = "size-full radius-medium",
			ZIndex = 2,
			onActivated = Frame.onActivated,
			testId = `{Frame.testId}.Press`
		})
	})
end

return ReactModule.memo(function(Frame)
	-- upvalues: UseTokensFunction (copy), UseAttachmentPreviewModule (copy), FFlagBuildChatAttachmentTelemetryModule (copy), FFlagBuildChatAttachmentOverflowMenuModule (copy), UseLocalizationFunction (copy), getHiddenImageNameStrings (copy), ReactModule (copy), Tile (copy), FFlagBuildChatPreviewImagesModule (copy), Image (copy), GetChatImageContentModule (copy), View (copy), Icon (copy), AttachmentIconModule (copy), IconSize (copy), IconName (copy), ignoreItemPress (copy), PastedTextAttachmentModule (copy), CollapseWhitespaceModule (copy), PickedTextFileAttachmentModule (copy), FFlagBuildChatAttachmentOverflowPreviewModule (copy), ChatAttachmentOverflowMenuModule (copy), Chip (copy), ChipSize (copy), ChipVariant (copy)
	local TestId = Frame.testId or "ChatMessageAttachmentList"
	local UseTokensResult = UseTokensFunction()
	local UseAttachmentPreviewModuleResult = UseAttachmentPreviewModule(TestId, if FFlagBuildChatAttachmentTelemetryModule then "History" else nil)
	local UseLocalizationResult = if FFlagBuildChatAttachmentOverflowMenuModule then UseLocalizationFunction((getHiddenImageNameStrings(#Frame.images))) else nil
	local Elements = {}
	
	for i = 1, math.min(#Frame.images, 3) do
		local Image1 = Frame.images[i]
		local ImageName: string = `{TestId}.Image.{i}`
		Elements[`Image-{i}`] = ReactModule.createElement(Tile, {
			LayoutOrder = i,
			onActivated = if FFlagBuildChatPreviewImagesModule then UseAttachmentPreviewModuleResult.getOpenImagePreview(Image1) else nil,
			testId = ImageName
		}, {
			Image = ReactModule.createElement(Image, {
				tag = "size-full radius-medium",
				ImageContent = GetChatImageContentModule(Image1),
				ScaleType = Enum.ScaleType.Crop,
				testId = `{ImageName}.Image`
			})
		})
	end
	for i1 = 1, math.min(#Frame.resourceAttachments, 3 - #Frame.images) do
		local ResourceAttachment = Frame.resourceAttachments[i1]
		local AttachmentName: string = `{TestId}.Attachment.{i1}`
		Elements[`Attachment-{i1}`] = ReactModule.createElement(Tile, {
			LayoutOrder = #Frame.images + i1,
			onActivated = UseAttachmentPreviewModuleResult.getOpenPreview(ResourceAttachment),
			testId = AttachmentName
		}, {
			Center = ReactModule.createElement(View, { tag = "row align-x-center align-y-center size-full" }, {
				Icon = ReactModule.createElement(Icon, {
					name = AttachmentIconModule.fromResourceAttachment(ResourceAttachment),
					size = IconSize.Small,
					style = UseTokensResult.Color.Content.Emphasis,
					testId = `{AttachmentName}.Icon`
				})
			})
		})
	end
	local v1 = #Frame.images + #Frame.resourceAttachments - 3
	
	if FFlagBuildChatAttachmentOverflowMenuModule and v1 > 0 then
		local List = {}
		
		for i2 = 4, #Frame.images do
			table.insert(List, {
				id = `Image-{i2}`,
				text = UseLocalizationResult[`Image-{i2}`],
				icon = IconName.Image,
				onActivated = FFlagBuildChatPreviewImagesModule and UseAttachmentPreviewModuleResult.getOpenImagePreview(Frame.images[i2]) or ignoreItemPress
			})
		end
		for i3 = math.max(3 - #Frame.images, 0) + 1, #Frame.resourceAttachments do
			local ResourceAttachment = Frame.resourceAttachments[i3]
			local PastedText = PastedTextAttachmentModule.getPastedText(ResourceAttachment)
			table.insert(List, {
				id = `Attachment-{i3}`,
				text = if PastedText == nil then if ResourceAttachment.type == "resource_link" then ResourceAttachment.name else PickedTextFileAttachmentModule.getFileName(ResourceAttachment) or ResourceAttachment.resource.uri else CollapseWhitespaceModule(PastedText),
				icon = AttachmentIconModule.fromResourceAttachment(ResourceAttachment),
				onActivated = FFlagBuildChatAttachmentOverflowPreviewModule and UseAttachmentPreviewModuleResult.getOpenPreview(ResourceAttachment) or ignoreItemPress
			})
		end
		Elements.Overflow = ReactModule.createElement(ChatAttachmentOverflowMenuModule, {
			LayoutOrder = 4,
			items = List,
			text = `+{math.min(v1, 999)}`,
			testId = `{TestId}.Overflow`
		})
	elseif v1 > 0 then
		Elements.Overflow = ReactModule.createElement(Chip, {
			LayoutOrder = 4,
			onActivated = nil,
			Selectable = false,
			size = ChipSize.Medium,
			text = `+{math.min(v1, 999)}`,
			variant = ChipVariant.Standard,
			testId = `{TestId}.Overflow`
		})
	end
	Elements.AttachmentPreview = UseAttachmentPreviewModuleResult.sheet
	
	return ReactModule.createElement(View, {
		tag = "row wrap align-x-right align-y-center gap-xsmall size-full-0 auto-y",
		LayoutOrder = Frame.LayoutOrder,
		testId = TestId
	}, Elements)
end)