local UserInputService = game:GetService("UserInputService")
local BuildUI = script:FindFirstAncestor("BuildUI")
local Parent = BuildUI.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local _ = require(BuildUI.CASDataHydration)
local _ = require(BuildUI.ChatCore)
local ChatDensityContextModule = require(script.Parent.ChatDensityContext)
local ChatHostModule = require(BuildUI.ChatHost)
local Chip = FoundationModule.Chip
local Sheet = FoundationModule.Sheet
local Text = FoundationModule.Text
local View = FoundationModule.View
local ChipSize = FoundationModule.Enums.ChipSize
local ChipVariant = FoundationModule.Enums.ChipVariant
local CursorType = FoundationModule.Enums.CursorType
local IconName = FoundationModule.Enums.IconName
local ChatStringKeys = ChatHostModule.ChatStringKeys

local function OptionRow(Frame)
	-- upvalues: ChatDensityContextModule (copy), ReactModule (copy), View (copy), CursorType (copy), Text (copy)
	local UseChatTypographyTagsResult = ChatDensityContextModule.useChatTypographyTags()
	
	return ReactModule.createElement(View, {
		LayoutOrder = Frame.LayoutOrder,
		onActivated = Frame.onActivated,
		isDisabled = Frame.isDisabled,
		selection = { Selectable = not Frame.isDisabled },
		cursor = CursorType.RoundedRectNoInset,
		GroupTransparency = if Frame.isDisabled then 0.5 else 0,
		tag = {
			["col gap-xxsmall size-full-0 auto-y padding-medium stroke-standard radius-medium"] = true,
			["stroke-system-contrast"] = Frame.isSelected,
			["stroke-emphasis"] = not Frame.isSelected
		},
		testId = Frame.testId
	}, {
		Label = ReactModule.createElement(Text, {
			LayoutOrder = 1,
			Text = Frame.label,
			tag = `size-full-0 auto-y {UseChatTypographyTagsResult.title} text-wrap text-align-x-left content-emphasis`
		}),
		Description = if Frame.description == nil then nil else ReactModule.createElement(Text, {
			LayoutOrder = 2,
			Text = Frame.description,
			tag = `size-full-0 auto-y {UseChatTypographyTagsResult.body} text-wrap text-align-x-left content-default`
		})
	})
end

return function(Frame)
	-- upvalues: ChatDensityContextModule (copy), ReactModule (copy), ChatHostModule (copy), ChatStringKeys (copy), UserInputService (copy), OptionRow (copy), View (copy), Chip (copy), IconName (copy), ChipSize (copy), ChipVariant (copy), Sheet (copy), Text (copy)
	local UseChatTypographyTagsResult = ChatDensityContextModule.useChatTypographyTags()
	local TestId = Frame.testId or "ChatUI.ModelPicker"
	local Config = Frame.config
	local IsIsDisabled: boolean = Frame.isDisabled == true or Config.isDisabled == true
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local NoIsIsDisabled: boolean = UseStateResult and not IsIsDisabled
	ReactModule.useEffect(function()
		-- upvalues: IsIsDisabled (copy), UseStateResult (copy), UseStateResult2 (copy)
		if IsIsDisabled and UseStateResult then
			UseStateResult2(false)
		end
	end, { IsIsDisabled, UseStateResult })
	local FormatByKeyResult = ChatHostModule.Translator:FormatByKey(ChatStringKeys.MODEL_PICKER_TITLE)
	local FormatByKeyResult1 = ChatHostModule.Translator:FormatByKey(ChatStringKeys.MODEL_PICKER_UNAVAILABLE)
	local FormatByKeyResult2 = ChatHostModule.Translator:FormatByKey(ChatStringKeys.MODEL_PICKER_DEFAULT_LABEL)
	local FormatByKeyResult3 = ChatHostModule.Translator:FormatByKey(ChatStringKeys.MODEL_PICKER_DEFAULT_DESCRIPTION)
	local FormatByKeyResult4 = ChatHostModule.Translator:FormatByKey(ChatStringKeys.MODEL_PICKER_ADVANCED_LABEL)
	local FormatByKeyResult5 = ChatHostModule.Translator:FormatByKey(ChatStringKeys.MODEL_PICKER_ADVANCED_DESCRIPTION)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: IsIsDisabled (copy), UserInputService (upval), UseStateResult2 (copy)
		if IsIsDisabled then return end
		local FocusedTextBox = UserInputService:GetFocusedTextBox()
		
		if FocusedTextBox ~= nil then
			FocusedTextBox:ReleaseFocus()
		end
		UseStateResult2(true)
	end, { IsIsDisabled })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(false)
	end, {})
	local UseResult2 = ReactModule.useCallback(function(p1)
		-- upvalues: IsIsDisabled (copy), UseStateResult2 (copy), Config (copy)
		if not IsIsDisabled then
			UseStateResult2(false)
			Config.onSelect(p1)
			
			return
		end
	end, { IsIsDisabled, Config.onSelect })
	local Text1 = FormatByKeyResult
	
	for _, option in Config.options do
		if option.id == Config.selectedId then
			Text1 = if option.model == "Default" then FormatByKeyResult2 else FormatByKeyResult4
			break
		end
	end
	local Element = nil
	
	if NoIsIsDisabled then
		local Elements = {}
		
		for LayoutOrder, option1 in Config.options do
			Elements[option1.id] = ReactModule.createElement(OptionRow, {
				LayoutOrder = LayoutOrder,
				label = if option1.model == "Default" then FormatByKeyResult2 else FormatByKeyResult4,
				description = if option1.isAvailable then if option1.model == "Default" then FormatByKeyResult3 else FormatByKeyResult5 else FormatByKeyResult1,
				isDisabled = IsIsDisabled or not option1.isAvailable,
				isSelected = Config.selectedId == option1.id,
				onActivated = function()
					-- upvalues: option1 (copy), UseResult2 (copy)
					if option1.isAvailable then
						UseResult2(option1.id)
					end
				end,
				testId = `{TestId}.Option.{option1.id}`
			})
		end
		Element = ReactModule.createElement(View, {
			tag = "col items-stretch gap-medium size-full-0 auto-y padding-y-xsmall",
			testId = `{TestId}.Options`
		}, Elements)
	end
	return ReactModule.createElement(ReactModule.Fragment, nil, {
		Chip = ReactModule.createElement(View, {
			tag = "auto-xy stroke-standard stroke-default radius-circle",
			LayoutOrder = Frame.LayoutOrder
		}, {
			Control = ReactModule.createElement(Chip, {
				text = Text1,
				trailing = IconName.ChevronLargeDown,
				size = ChipSize.Medium,
				variant = ChipVariant.Utility,
				isDisabled = IsIsDisabled,
				onActivated = UseResult,
				testId = `{TestId}.Chip`
			})
		}),
		Sheet = if NoIsIsDisabled then ReactModule.createElement(Sheet.Root, {
			isOpen = true,
			preferCenterSheet = true,
			onClose = UseResult1,
			testId = `{TestId}.Sheet`
		}, {
			Header = ReactModule.createElement(Sheet.Header, { hasCloseAffordance = true }, {
				Title = ReactModule.createElement(Text, {
					Text = FormatByKeyResult,
					tag = `shrink auto-xy {UseChatTypographyTagsResult.heading} text-wrap text-align-x-left content-emphasis`
				})
			}),
			Content = ReactModule.createElement(Sheet.Content, nil, { Body = Element })
		}) else nil
	})
end