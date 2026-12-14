local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local Icon = require(Parent.BuilderIcons).Icon
local DateTimePickerCalendarContentModule = require(script.Parent.DateTimePickerCalendarContent)
local DateTimePickerPanelModule = require(script.Parent.DateTimePickerPanel)
local _ = require(script.Parent.DateTimePickerProps)
local UseDateTimePickerStateModule = require(script.Parent.useDateTimePickerState)
local DateTimePickerVariantModule = require(Foundation.Enums.DateTimePickerVariant)
local InputSizeModule = require(Foundation.Enums.InputSize)
local PopoverModule = require(Foundation.Components.Popover)
local PopoverAlignModule = require(Foundation.Enums.PopoverAlign)
local PopoverSideModule = require(Foundation.Enums.PopoverSide)
local TextInputModule = require(Foundation.Components.TextInput)
local TranslatorModule = require(Foundation.Utility.Localization.Translator)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local config = {
	testId = "--foundation-date-time-picker",
	variant = DateTimePickerVariantModule.Single
}

local function DateTimePickerBeta(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), DateTimePickerBeta (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), DateTimePickerVariantModule (copy), UseDateTimePickerStateModule (copy), Icon (copy), TranslatorModule (copy), InputSizeModule (copy), WithCommonPropsModule (copy), ReactModule (copy), TextInputModule (copy), PopoverModule (copy), PopoverSideModule (copy), DateTimePickerCalendarContentModule (copy), DateTimePickerPanelModule (copy), PopoverAlignModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(38, DateTimePickerBeta)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	local UseTokensModuleResult = UseTokensModule()
	local Variant = WithDefaultsModuleResult.variant or DateTimePickerVariantModule.Single
	local IsVariantMatch = Variant == DateTimePickerVariantModule.DualWithPresets
	local IsVariantMatch1 = Variant == DateTimePickerVariantModule.SingleWithTime
	local IsVariantMatch2: boolean = IsVariantMatch or IsVariantMatch1
	local UseDateTimePickerStateModuleResult = UseDateTimePickerStateModule(WithDefaultsModuleResult)
	local IsOpen = UseDateTimePickerStateModuleResult.isOpen
	local TestId = WithDefaultsModuleResult.testId
	local HasError = WithDefaultsModuleResult.hasError
	local Hint = WithDefaultsModuleResult.hint
	local ShowDateTimePicker = UseDateTimePickerStateModuleResult.showDateTimePicker
	local CgResultEntry = CgResult[2]
	
	if CgResult[1] ~= ShowDateTimePicker then
		CgResultEntry = { name = Icon.Calendar, onActivated = ShowDateTimePicker }
		CgResult[1] = ShowDateTimePicker
		CgResult[2] = CgResultEntry
	end
	local TestId1 = WithDefaultsModuleResult.testId
	local WithCommonPropsModuleResult = WithCommonPropsModule(WithDefaultsModuleResult, {
		key = "date-input",
		hasError = HasError,
		hint = Hint,
		iconTrailing = CgResultEntry,
		isDisabled = WithDefaultsModuleResult.isDisabled,
		isRequired = WithDefaultsModuleResult.isRequired,
		label = WithDefaultsModuleResult.label,
		onChanged = UseDateTimePickerStateModuleResult.updateInputText,
		onFocusGained = UseDateTimePickerStateModuleResult.onFocusGained,
		onFocusLost = UseDateTimePickerStateModuleResult.onFocusLost,
		placeholder = WithDefaultsModuleResult.placeholder or TranslatorModule.FormatByKey(TranslatorModule, "CommonUI.Controls.Label.SelectDate"),
		ref = UseDateTimePickerStateModuleResult.textInputRef,
		selectableDateRange = WithDefaultsModuleResult.selectableDateRange,
		size = InputSizeModule.Medium,
		testId = ("" .. tostring(TestId1)) .. "--text-input",
		text = UseDateTimePickerStateModuleResult.inputText,
		width = WithDefaultsModuleResult.width
	})
	local CgResultEntry1 = CgResult[4]
	
	if CgResult[3] ~= WithCommonPropsModuleResult then
		CgResultEntry1 = ReactModule.createElement(TextInputModule, WithCommonPropsModuleResult)
		CgResult[3] = WithCommonPropsModuleResult
		CgResult[4] = CgResultEntry1
	end
	local TextInputRef = UseDateTimePickerStateModuleResult.textInputRef
	local CgResultEntry11 = CgResult[6]
	
	if CgResult[5] ~= TextInputRef then
		CgResultEntry11 = ReactCompilerRuntimeModule.jsx(PopoverModule.Anchor, { anchorRef = TextInputRef })
		CgResult[5] = TextInputRef
		CgResult[6] = CgResultEntry11
	end
	local CloseDateTimePicker = UseDateTimePickerStateModuleResult.closeDateTimePicker
	local Selection = WithDefaultsModuleResult.selection
	local SelectionGroup = WithDefaultsModuleResult.selectionGroup
	local NewStandard = UseTokensModuleResult.Stroke.Standard + UseTokensModuleResult.Padding.Small
	local CgResultEntry2 = CgResult[8]
	
	if CgResult[7] ~= NewStandard then
		CgResultEntry2 = {
			offset = NewStandard,
			position = PopoverSideModule.Bottom
		}
		CgResult[7] = NewStandard
		CgResult[8] = CgResultEntry2
	end
	local IsOpen1 = UseDateTimePickerStateModuleResult.isOpen
	local IsOpen2 = nil
	
	if IsOpen1 then
		local IsApplyButtonDisabled = UseDateTimePickerStateModuleResult.isApplyButtonDisabled
		local IsResetButtonDisabled = UseDateTimePickerStateModuleResult.isResetButtonDisabled
		local OnApply = UseDateTimePickerStateModuleResult.onApply
		local OnCancel = UseDateTimePickerStateModuleResult.onCancel
		local OnReset = if IsVariantMatch2 then UseDateTimePickerStateModuleResult.onReset else nil
		local Dual = if IsVariantMatch then "dual" elseif IsVariantMatch1 then "singleWithTime" else nil
		local TestId2 = WithDefaultsModuleResult.testId
		local OnDayActivated = UseDateTimePickerStateModuleResult.onDayActivated
		local OnPresetSelected = UseDateTimePickerStateModuleResult.onPresetSelected
		local OnSelectedDatesChanged = UseDateTimePickerStateModuleResult.onSelectedDatesChanged
		local ReferenceDate = WithDefaultsModuleResult.referenceDate
		local SelectableDateRange = WithDefaultsModuleResult.selectableDateRange
		local SelectedDates = UseDateTimePickerStateModuleResult.selectedDates
		local TestId3 = WithDefaultsModuleResult.testId
		local ViewAnchorDate = UseDateTimePickerStateModuleResult.viewAnchorDate
		local _ = CgResult[25]
		local CgResultEntry3 = CgResult[26]
		
		if CgResult[9] ~= ReferenceDate or CgResult[10] ~= SelectableDateRange or CgResult[11] ~= TestId3 or CgResult[12] ~= Variant or CgResult[13] ~= IsVariantMatch2 or CgResult[14] ~= IsApplyButtonDisabled or CgResult[15] ~= IsResetButtonDisabled or CgResult[16] ~= OnApply or CgResult[17] ~= OnCancel or CgResult[18] ~= OnDayActivated or CgResult[19] ~= OnPresetSelected or CgResult[20] ~= OnSelectedDatesChanged or CgResult[21] ~= SelectedDates or CgResult[22] ~= ViewAnchorDate or CgResult[23] ~= OnReset or CgResult[24] ~= Dual then
			local JsxResult = ReactCompilerRuntimeModule.jsx(DateTimePickerCalendarContentModule, {
				onDayActivated = OnDayActivated,
				onPresetSelected = OnPresetSelected,
				onSelectedDatesChanged = OnSelectedDatesChanged,
				referenceDate = ReferenceDate,
				selectableDateRange = SelectableDateRange,
				selectedDates = SelectedDates,
				testId = TestId3,
				variant = Variant,
				viewAnchorDate = ViewAnchorDate
			})
			CgResultEntry3 = ReactCompilerRuntimeModule.jsx(DateTimePickerPanelModule, {
				isApplyButtonDisabled = IsApplyButtonDisabled,
				isResetButtonDisabled = IsResetButtonDisabled,
				isSectioned = IsVariantMatch2,
				onApply = OnApply,
				onCancel = OnCancel,
				onReset = OnReset,
				sectionedLayout = Dual,
				showReset = IsVariantMatch2,
				testId = TestId2
			}, JsxResult)
			CgResult[9] = ReferenceDate
			CgResult[10] = SelectableDateRange
			CgResult[11] = TestId3
			CgResult[12] = Variant
			CgResult[13] = IsVariantMatch2
			CgResult[14] = IsApplyButtonDisabled
			CgResult[15] = IsResetButtonDisabled
			CgResult[16] = OnApply
			CgResult[17] = OnCancel
			CgResult[18] = OnDayActivated
			CgResult[19] = OnPresetSelected
			CgResult[20] = OnSelectedDatesChanged
			CgResult[21] = SelectedDates
			CgResult[22] = ViewAnchorDate
			CgResult[23] = OnReset
			CgResult[24] = Dual
			CgResult[25] = JsxResult
			CgResult[26] = CgResultEntry3
		end
		IsOpen2 = CgResultEntry3
	else
		IsOpen2 = IsOpen1
	end
	local CgResultEntry4 = CgResult[32]
	
	if CgResult[27] ~= Selection or CgResult[28] ~= SelectionGroup or CgResult[29] ~= CloseDateTimePicker or CgResult[30] ~= CgResultEntry2 or CgResult[31] ~= IsOpen2 then
		CgResultEntry4 = ReactCompilerRuntimeModule.jsx(PopoverModule.Content, {
			hasArrow = false,
			align = PopoverAlignModule.Start,
			onPressedOutside = CloseDateTimePicker,
			selection = Selection,
			selectionGroup = SelectionGroup,
			side = CgResultEntry2
		}, IsOpen2)
		CgResult[27] = Selection
		CgResult[28] = SelectionGroup
		CgResult[29] = CloseDateTimePicker
		CgResult[30] = CgResultEntry2
		CgResult[31] = IsOpen2
		CgResult[32] = CgResultEntry4
	end
	local CgResultEntry5 = CgResult[38]
	
	if CgResult[33] ~= TestId1 or CgResult[34] ~= IsOpen1 or CgResult[35] ~= CgResultEntry1 or CgResult[36] ~= CgResultEntry11 or CgResult[37] ~= CgResultEntry4 then
		CgResultEntry5 = ReactCompilerRuntimeModule.jsx(PopoverModule.Root, { isOpen = IsOpen, testId = TestId }, {
			DateInput = CgResultEntry1,
			Anchor = CgResultEntry11,
			PopoverContent = CgResultEntry4
		})
		CgResult[33] = TestId1
		CgResult[34] = IsOpen1
		CgResult[35] = CgResultEntry1
		CgResult[36] = CgResultEntry11
		CgResult[37] = CgResultEntry4
		CgResult[38] = CgResultEntry5
	end
	return CgResultEntry5
end

return ReactModule.memo(DateTimePickerBeta)