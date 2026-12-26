-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.3ms ]]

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
	local T = {}
	
	for i = 4, CountImages do
		T[`Image-{i}`] = {
			LocalizationStringsModule.CHAT_ATTACHMENT_IMAGE_NUMBER,
			number = i
		}
	end
	return T
end

local function getItemText(ResourceAttachment) --[[ Line: 63 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: PastedTextAttachmentModule (copy), CollapseWhitespaceModule (copy), PickedTextFileAttachmentModule (copy)
	local PastedText = PastedTextAttachmentModule.getPastedText(ResourceAttachment)
	
	return if PastedText == nil then if ResourceAttachment.type == "resource_link" then ResourceAttachment.name else PickedTextFileAttachmentModule.getFileName(ResourceAttachment) or ResourceAttachment.resource.uri else CollapseWhitespaceModule(PastedText)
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
	-- upvalues: UseTokensFunction (copy), UseAttachmentPreviewModule (copy), FFlagBuildChatAttachmentTelemetryModule (copy), FFlagBuildChatAttachmentOverflowMenuModule (copy), UseLocalizationFunction (copy), getHiddenImageNameStrings (copy), ReactModule (copy), Tile (copy), FFlagBuildChatPreviewImagesModule (copy), Image (copy), GetChatImageContentModule (copy), View (copy), Icon (copy), AttachmentIconModule (copy), IconSize (copy), IconName (copy), ignoreItemPress (copy), PastedTextAttachmentModule (copy), CollapseWhitespaceModule (copy), PickedTextFileAttachmentModule (copy), FFlagBuildChatAttachmentOverflowPreviewModule (copy), ChatAttachmentOverflowMenuModule (copy), Chip (copy), ChipSize (copy), ChipVariant (copy), getItemText (copy)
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
	for i = 1, math.min(#Frame.resourceAttachments, 3 - #Frame.images) do
		local ResourceAttachment = Frame.resourceAttachments[i]
		local AttachmentName: string = `{TestId}.Attachment.{i}`
		Elements[`Attachment-{i}`] = ReactModule.createElement(Tile, {
			LayoutOrder = #Frame.images + i,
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
	local A = #Frame.images + #Frame.resourceAttachments - 3
	
	if FFlagBuildChatAttachmentOverflowMenuModule and A > 0 then
		local Items = {}
		
		for i = 4, #Frame.images do
			table.insert(Items, {
				id = `Image-{i}`,
				text = UseLocalizationResult[`Image-{i}`],
				icon = IconName.Image,
				onActivated = FFlagBuildChatPreviewImagesModule and UseAttachmentPreviewModuleResult.getOpenImagePreview(Frame.images[i]) or ignoreItemPress
			})
		end
		for i = math.max(3 - #Frame.images, 0) + 1, #Frame.resourceAttachments do
			local ResourceAttachment = Frame.resourceAttachments[i]
			table.insert(Items, {
				id = `Attachment-{i}`,
				text = getItemText(ResourceAttachment),
				icon = AttachmentIconModule.fromResourceAttachment(ResourceAttachment),
				onActivated = FFlagBuildChatAttachmentOverflowPreviewModule and UseAttachmentPreviewModuleResult.getOpenPreview(ResourceAttachment) or ignoreItemPress
			})
		end
		Elements.Overflow = ReactModule.createElement(ChatAttachmentOverflowMenuModule, {
			LayoutOrder = 4,
			items = Items,
			text = `+{math.min(A, 999)}`,
			testId = `{TestId}.Overflow`
		})
	elseif A > 0 then
		Elements.Overflow = ReactModule.createElement(Chip, {
			LayoutOrder = 4,
			onActivated = nil,
			Selectable = false,
			size = ChipSize.Medium,
			text = `+{math.min(A, 999)}`,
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