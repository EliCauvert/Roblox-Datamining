-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.7ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local UserInputService = game:GetService("UserInputService")
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local ResponsiveModule = require(Parent.Responsive)
local FFlagBuildExperienceModelPickerModule = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildExperienceModelPickerChipHashModule = require(BuildExperience.Flags.FFlagBuildExperienceModelPickerChipHash)
local CreatorAgentChatModule = if FFlagBuildExperienceModelPickerModule then require(Parent.DataHydration.CreatorAgentChat) else nil
local IsEnabled = FFlagBuildExperienceModelPickerModule and CreatorAgentChatModule.experimentOverride.isEnabled()
local SignalsModule = if IsEnabled then require(Parent.Signals) else nil
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local UseClosableFocusRootModule = require(BuildExperience.utils.useClosableFocusRoot)
local _ = require(script.Parent.ModelPickerTypes)
local _ = require(script.Parent.ModelPickerView)

return function(Frame)
	-- upvalues: IsEnabled (copy), LocalizationModule (copy), LocalizationStringsModule (copy), ReactModule (copy), FFlagBuildExperienceModelPickerModule (copy), SignalsModule (copy), CreatorAgentChatModule (copy), UserInputService (copy), UseClosableFocusRootModule (copy), FocusNavigationUtilsModule (copy), ResponsiveModule (copy), FFlagBuildExperienceModelPickerChipHashModule (copy)
	local InternalTesting = if IsEnabled then Frame.internalTesting else nil
	local UseLocalizationResult = LocalizationModule.Hooks.useLocalization({
		title = LocalizationStringsModule.MODEL_PICKER_TITLE,
		unavailable = LocalizationStringsModule.MODEL_PICKER_UNAVAILABLE,
		defaultLabel = LocalizationStringsModule.MODEL_PICKER_DEFAULT_LABEL,
		defaultDescription = LocalizationStringsModule.MODEL_PICKER_DEFAULT_DESCRIPTION,
		advancedLabel = LocalizationStringsModule.MODEL_PICKER_ADVANCED_LABEL,
		advancedDescription = LocalizationStringsModule.MODEL_PICKER_ADVANCED_DESCRIPTION,
		internalLabel = if InternalTesting then LocalizationStringsModule.MODEL_PICKER_INTERNAL_LABEL else nil,
		internalDescription = if InternalTesting then LocalizationStringsModule.MODEL_PICKER_INTERNAL_DESCRIPTION else nil,
		internalSpecLabel = if InternalTesting then LocalizationStringsModule.MODEL_PICKER_INTERNAL_SPEC_LABEL else nil,
		internalSpecPlaceholder = if InternalTesting then LocalizationStringsModule.MODEL_PICKER_INTERNAL_SPEC_PLACEHOLDER else nil,
		internalSpecHint = if InternalTesting then LocalizationStringsModule.MODEL_PICKER_INTERNAL_SPEC_HINT else nil
	})
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local IsSelected = InternalTesting ~= nil and InternalTesting.isSelected
	local IsDisabled = FFlagBuildExperienceModelPickerModule and Frame.isDisabled
	local NoIsDisabled: boolean = UseStateResult == "picker" and not IsDisabled
	local NoIsDisabled1: boolean = UseStateResult == "spec" and (IsSelected and not IsDisabled)
	
	if IsEnabled then
		ReactModule.useEffect(function()
			-- upvalues: NoIsDisabled (copy), SignalsModule (upval), CreatorAgentChatModule (upval)
			if NoIsDisabled then
				return SignalsModule.createEffect(function(p1)
					-- upvalues: CreatorAgentChatModule (upval)
					CreatorAgentChatModule.PreviewSpecs.getPreviewSpecsStore(false).getAndFetchPreviewSpecs(p1)
				end)
			else
				return nil
			end
		end, { NoIsDisabled })
	end
	if FFlagBuildExperienceModelPickerModule then
		ReactModule.useEffect(function()
			-- upvalues: UseStateResult (copy), Frame (copy), IsSelected (copy), UseStateResult2 (copy)
			if UseStateResult ~= nil and (Frame.isDisabled or UseStateResult == "spec" and not IsSelected) then
				UseStateResult2(nil)
			end
		end, { UseStateResult, IsSelected, Frame.isDisabled })
	end
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: NoIsDisabled (copy), Frame (copy), InternalTesting (copy)
		if NoIsDisabled and not Frame.isDisabled and InternalTesting then
			InternalTesting.onSelect()
		end
	end, { NoIsDisabled, Frame.isDisabled, InternalTesting })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: NoIsDisabled (copy), IsSelected (copy), Frame (copy), InternalTesting (copy), UseStateResult2 (copy)
		if NoIsDisabled and IsSelected and not Frame.isDisabled and InternalTesting then
			UseStateResult2("spec")
		end
	end, {
		NoIsDisabled,
		IsSelected,
		Frame.isDisabled,
		InternalTesting
	})
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: NoIsDisabled (copy), IsSelected (copy), Frame (copy), InternalTesting (copy)
		if NoIsDisabled and IsSelected and not Frame.isDisabled and InternalTesting and InternalTesting.previewHash ~= nil and InternalTesting.previewHash ~= "" then
			InternalTesting.onSaveSpec(nil, InternalTesting.previewSpecName)
		end
	end, {
		NoIsDisabled,
		IsSelected,
		Frame.isDisabled,
		InternalTesting
	})
	local UseResult3 = ReactModule.useCallback(function(p1, p2)
		-- upvalues: NoIsDisabled1 (copy), Frame (copy), InternalTesting (copy)
		if NoIsDisabled1 and not Frame.isDisabled and InternalTesting then
			InternalTesting.onSaveSpec(p1, p2)
		end
	end, { NoIsDisabled1, Frame.isDisabled, InternalTesting })
	local UseResult4 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2("picker")
	end, {})
	local UseResult5 = ReactModule.useCallback(function()
		-- upvalues: Frame (copy), FFlagBuildExperienceModelPickerModule (upval), UserInputService (upval), UseStateResult2 (copy)
		if not Frame.isDisabled then
			if FFlagBuildExperienceModelPickerModule then
				local FocusedTextBox = UserInputService:GetFocusedTextBox()
				
				if FocusedTextBox then
					FocusedTextBox:ReleaseFocus()
				end
			end
			UseStateResult2("picker")
		end
	end, { Frame.isDisabled })
	local UseResult6 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(nil)
	end, {})
	local UseResult7 = ReactModule.useCallback(function(Id)
		-- upvalues: NoIsDisabled (copy), Frame (copy), UseStateResult2 (copy)
		if not NoIsDisabled or Frame.isDisabled then return end
		for _, Option in Frame.data.options do
			if Option.id == Id and Option.isAvailable then
				UseStateResult2(nil)
				Frame.onSelect(Id)
				break
			end
		end
	end, {
		NoIsDisabled,
		Frame.isDisabled,
		Frame.data,
		Frame.onSelect
	})
	local UseClosableFocusRootModuleResult = UseClosableFocusRootModule({
		surfaceIdentifier = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum.PopUp,
		isOpen = NoIsDisabled or NoIsDisabled1,
		onClose = if NoIsDisabled1 then UseResult4 else UseResult6
	})
	local UsePreferredInputResult = ResponsiveModule.usePreferredInput()
	local Options = {}
	
	for _, Option in Frame.data.options do
		local DefaultLabel = UseLocalizationResult.unavailable
		local DefaultDescription = nil
		
		if Option.model == "Default" then
			DefaultLabel = UseLocalizationResult.defaultLabel
			DefaultDescription = UseLocalizationResult.defaultDescription
		elseif Option.model == "Advanced" then
			DefaultLabel = UseLocalizationResult.advancedLabel
			DefaultDescription = UseLocalizationResult.advancedDescription
		end
		table.insert(Options, {
			id = Option.id,
			model = Option.model,
			isAvailable = Option.isAvailable,
			label = DefaultLabel,
			description = DefaultDescription
		})
	end
	local InternalLabel = UseLocalizationResult.title
	
	if Frame.selectedId ~= nil then
		InternalLabel = UseLocalizationResult.unavailable
		
		for _, Option1 in Options do
			if Option1.id == Frame.selectedId then
				InternalLabel = Option1.label
				break
			end
		end
	end
	if FFlagBuildExperienceModelPickerChipHashModule and IsSelected and InternalTesting then
		InternalLabel = if InternalTesting.previewHash == "" then UseLocalizationResult.internalLabel else InternalTesting.previewHash or UseLocalizationResult.internalLabel
	elseif IsSelected then
		InternalLabel = UseLocalizationResult.internalLabel
	end
	return {
		internalTesting = if InternalTesting then {
			isSelected = IsSelected,
			previewHash = InternalTesting.previewHash,
			previewSpecName = InternalTesting.previewSpecName,
			onSelect = UseResult,
			onSaveSpec = UseResult3,
			onOpenSpec = UseResult1,
			onClearSpec = UseResult2,
			label = UseLocalizationResult.internalLabel,
			description = UseLocalizationResult.internalDescription,
			specLabel = UseLocalizationResult.internalSpecLabel,
			placeholder = UseLocalizationResult.internalSpecPlaceholder,
			hint = UseLocalizationResult.internalSpecHint
		} else nil,
		isSpecOpen = NoIsDisabled1,
		onCloseSpec = UseResult4,
		data = { options = Options },
		selectedId = Frame.selectedId,
		isDisabled = Frame.isDisabled,
		LayoutOrder = Frame.LayoutOrder,
		label = InternalLabel,
		title = UseLocalizationResult.title,
		unavailableText = UseLocalizationResult.unavailable,
		isOpen = NoIsDisabled,
		onOpen = UseResult5,
		onClose = UseResult6,
		onSelect = UseResult7,
		focusRootRef = UseClosableFocusRootModuleResult,
		hasCloseAffordance = UsePreferredInputResult ~= ResponsiveModule.Input.Directional
	}
end