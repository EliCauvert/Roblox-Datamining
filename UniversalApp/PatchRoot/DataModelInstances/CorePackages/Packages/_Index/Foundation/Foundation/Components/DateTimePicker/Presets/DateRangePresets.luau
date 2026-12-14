local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local DateTimeEqualityUtilitiesModule = require(script.Parent.Parent.Utilities.DateTimeEqualityUtilities)
local DateTimePickerDateRangePresetModule = require(Foundation.Enums.DateTimePickerDateRangePreset)
local DateTimePresetRangesUtilitiesModule = require(script.Parent.Parent.Utilities.DateTimePresetRangesUtilities)
local _ = require(script.Parent.Parent.DateTimeUtilities)
local ChipGroupModule = require(Foundation.Components.ChipGroup)
local ChipSizeModule = require(Foundation.Enums.ChipSize)
local TranslatorModule = require(Foundation.Utility.Localization.Translator)
local list = {
	DateTimePickerDateRangePresetModule.Today,
	DateTimePickerDateRangePresetModule.ThisWeek,
	DateTimePickerDateRangePresetModule.LastWeek,
	DateTimePickerDateRangePresetModule.ThisMonth,
	DateTimePickerDateRangePresetModule.ThisYear,
	DateTimePickerDateRangePresetModule.LastYear
}

local function buildPresetChip(p1, SelectedDates, ReferenceDate, SelectableDateRange, Callback)
	-- upvalues: DateTimePresetRangesUtilitiesModule (copy), DateTimeEqualityUtilitiesModule (copy), TranslatorModule (copy)
	local ResolvePresetRangeResult = DateTimePresetRangesUtilitiesModule.resolvePresetRange(p1, ReferenceDate)
	
	return if SelectableDateRange and not DateTimeEqualityUtilitiesModule.isRangeWithinSelectableRange(ResolvePresetRangeResult, SelectableDateRange) then nil else {
		text = TranslatorModule:FormatByKey(`CommonUI.Controls.Label.{p1}`),
		isChecked = DateTimeEqualityUtilitiesModule.areDatesSameDayAsRange(SelectedDates, ResolvePresetRangeResult),
		onActivated = function()
			-- upvalues: Callback (copy), ResolvePresetRangeResult (copy)
			Callback(ResolvePresetRangeResult)
		end
	}
end

local function DateRangePresets(Frame: Frame)
	-- upvalues: ReactCompilerRuntimeModule (copy), list (copy), buildPresetChip (copy), ReactModule (copy), ChipGroupModule (copy), ChipSizeModule (copy)
	local CResult = ReactCompilerRuntimeModule.c(4)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: list (upval), buildPresetChip (upval), Frame (copy)
		local List = {}
		
		for i = 1, #list do
			local PresetChip = buildPresetChip(list[i], Frame.selectedDates, Frame.referenceDate, Frame.selectableDateRange, Frame.onPresetSelected)
			
			if PresetChip then
				table.insert(List, PresetChip)
			end
		end
		return List
	end, {
		Frame.selectedDates,
		Frame.referenceDate,
		Frame.onPresetSelected,
		Frame.selectableDateRange
	})
	local LayoutOrder = Frame.LayoutOrder
	local TestId = Frame.testId
	local CResultEntry = CResult[4]
	
	if CResult[1] ~= Frame.LayoutOrder or CResult[2] ~= Frame.testId or CResult[3] ~= UseMemoResult then
		CResultEntry = ReactCompilerRuntimeModule.jsx(ChipGroupModule, {
			chips = UseMemoResult,
			LayoutOrder = LayoutOrder,
			size = ChipSizeModule.Small,
			testId = TestId
		})
		local TestId1 = Frame.testId
		CResult[1] = Frame.LayoutOrder
		CResult[2] = TestId1
		CResult[3] = UseMemoResult
		CResult[4] = CResultEntry
	end
	return CResultEntry
end

ReactCompilerRuntimeModule.am(DateRangePresets, {
	"LayoutOrder", "onPresetSelected", "referenceDate", "selectableDateRange",
	"selectedDates", "testId"
})

return DateRangePresets