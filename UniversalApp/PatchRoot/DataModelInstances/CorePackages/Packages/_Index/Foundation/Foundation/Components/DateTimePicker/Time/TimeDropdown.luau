local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local _ = require(Foundation.Parent.React)
local DateTimeUtilitiesModule = require(Foundation.Components.DateTimePicker.DateTimeUtilities)
local DropdownModule = require(Foundation.Components.Dropdown)
local InputSizeModule = require(Foundation.Enums.InputSize)
local LocalizationService = require(Foundation.Utility.Wrappers).Services.LocalizationService
local TranslatorModule = require(Foundation.Utility.Localization.Translator)
local UseScaledValueModule = require(Foundation.Utility.useScaledValue)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local config = {
	testId = "--foundation-time-dropdown",
	dateTime = DateTime.fromLocalTime(2000, 1, 1, 0, 0, 0)
}

local function TimeSelector(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), TimeSelector (copy), WithDefaultsModule (copy), config (copy), DateTimeUtilitiesModule (copy), UseScaledValueModule (copy), LocalizationService (copy), TranslatorModule (copy), DropdownModule (copy), InputSizeModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(9, TimeSelector)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	local RoundDownToNearestMinuteResult = DateTimeUtilitiesModule.roundDownToNearestMinute(WithDefaultsModuleResult.dateTime)
	local LocalTime = RoundDownToNearestMinuteResult.ToLocalTime(RoundDownToNearestMinuteResult)
	local UseScaledValueModuleResult = UseScaledValueModule(200)
	local List = {}
	local IsNotMinuteMatch = LocalTime.Minute % 30 ~= 0
	for i = 0, 47 do
		local _DateTime = DateTime.fromLocalTime(LocalTime.Year, LocalTime.Month, LocalTime.Day, math.floor(i / 2), i % 2 * 30, LocalTime.Second)
		
		if IsNotMinuteMatch and RoundDownToNearestMinuteResult.UnixTimestamp < _DateTime.UnixTimestamp then
			table.insert(List, {
				icon = nil,
				isChecked = true,
				isDisabled = true,
				id = RoundDownToNearestMinuteResult.UnixTimestamp,
				text = RoundDownToNearestMinuteResult:FormatLocalTime("LT", LocalizationService.RobloxLocaleId)
			})
			IsNotMinuteMatch = false
		end
		table.insert(List, {
			icon = nil,
			id = _DateTime.UnixTimestamp,
			isChecked = _DateTime.UnixTimestamp == RoundDownToNearestMinuteResult.UnixTimestamp,
			isDisabled = _DateTime.UnixTimestamp == RoundDownToNearestMinuteResult.UnixTimestamp,
			text = _DateTime:FormatLocalTime("LT", LocalizationService.RobloxLocaleId)
		})
	end
	local LayoutOrder = WithDefaultsModuleResult.LayoutOrder
	local OnItemChanged = WithDefaultsModuleResult.onItemChanged
	local CommonUIControlsLabelSelectTheTime = TranslatorModule.FormatByKey(TranslatorModule, "CommonUI.Controls.Label.SelectTheTime")
	local TestId = WithDefaultsModuleResult.testId
	local Width = WithDefaultsModuleResult.width
	local UnixTimestamp = RoundDownToNearestMinuteResult.UnixTimestamp
	local UnixTimestamp1 = RoundDownToNearestMinuteResult.UnixTimestamp
	local CgResultEntry = CgResult[9]
	
	if CgResult[1] ~= LayoutOrder or CgResult[2] ~= OnItemChanged or CgResult[3] ~= TestId or CgResult[4] ~= Width or CgResult[5] ~= UnixTimestamp1 or CgResult[6] ~= UseScaledValueModuleResult or CgResult[7] ~= List or CgResult[8] ~= CommonUIControlsLabelSelectTheTime then
		CgResultEntry = ReactCompilerRuntimeModule.jsx(DropdownModule.Root, {
			label = "",
			items = List,
			LayoutOrder = LayoutOrder,
			maxHeight = UseScaledValueModuleResult,
			onItemChanged = OnItemChanged,
			placeholder = CommonUIControlsLabelSelectTheTime,
			size = InputSizeModule.Medium,
			testId = TestId,
			width = Width,
			value = UnixTimestamp
		})
		CgResult[1] = LayoutOrder
		CgResult[2] = OnItemChanged
		CgResult[3] = TestId
		CgResult[4] = Width
		CgResult[5] = UnixTimestamp1
		CgResult[6] = UseScaledValueModuleResult
		CgResult[7] = List
		CgResult[8] = CommonUIControlsLabelSelectTheTime
		CgResult[9] = CgResultEntry
	end
	return CgResultEntry
end

return TimeSelector