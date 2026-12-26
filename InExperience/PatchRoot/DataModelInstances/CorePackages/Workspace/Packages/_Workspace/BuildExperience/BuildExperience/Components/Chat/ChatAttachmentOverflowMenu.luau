-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local _ = require(BuildExperience.Chat.chatTypes)
local UseChatAttachmentMenuViewModelModule = require(script.Parent.useChatAttachmentMenuViewModel)
local Chip = FoundationModule.Chip
local Menu = FoundationModule.Menu
local ChipSize = FoundationModule.Enums.ChipSize
local ChipVariant = FoundationModule.Enums.ChipVariant
local InputSize = FoundationModule.Enums.InputSize
local PopoverAlign = FoundationModule.Enums.PopoverAlign
local PopoverSide = FoundationModule.Enums.PopoverSide
local UseScaledValueFunction = FoundationModule.Hooks.useScaledValue
local BuildChatAttachmentOverflowMenuWidth = game:DefineFastInt("BuildChatAttachmentOverflowMenuWidth", 197)

return function(Frame)
	-- upvalues: UseChatAttachmentMenuViewModelModule (copy), ReactModule (copy), UseScaledValueFunction (copy), BuildChatAttachmentOverflowMenuWidth (copy), Chip (copy), ChipSize (copy), ChipVariant (copy), Menu (copy), PopoverAlign (copy), PopoverSide (copy), InputSize (copy)
	local UseChatAttachmentMenuViewModelModuleResult = UseChatAttachmentMenuViewModelModule({
		isDisabled = false,
		items = Frame.items,
		testId = Frame.testId
	})
	local UseRefResult = ReactModule.useRef(nil)
	local UseScaledValueResult = UseScaledValueFunction(BuildChatAttachmentOverflowMenuWidth)
	
	return ReactModule.createElement(ReactModule.Fragment, nil, {
		Chip = ReactModule.createElement(Chip, {
			ref = UseRefResult,
			LayoutOrder = Frame.LayoutOrder,
			onActivated = UseChatAttachmentMenuViewModelModuleResult.onToggle,
			size = ChipSize.Medium,
			text = Frame.text,
			variant = ChipVariant.Standard,
			testId = Frame.testId
		}),
		Menu = ReactModule.createElement(Menu, {
			ref = UseChatAttachmentMenuViewModelModuleResult.focusRootRef,
			align = PopoverAlign.End,
			anchorRef = UseRefResult,
			isOpen = UseChatAttachmentMenuViewModelModuleResult.isOpen,
			items = UseChatAttachmentMenuViewModelModuleResult.items,
			onPressedOutside = UseChatAttachmentMenuViewModelModuleResult.onClose,
			side = PopoverSide.Bottom,
			size = InputSize.Medium,
			width = UDim.new(0, UseScaledValueResult),
			testId = `{Frame.testId}.Menu`
		})
	})
end