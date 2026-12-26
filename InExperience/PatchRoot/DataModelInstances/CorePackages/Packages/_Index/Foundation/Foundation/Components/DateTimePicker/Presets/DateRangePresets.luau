-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local DateTimeEqualityUtilitiesModule = require(script.Parent.Parent.Utilities.DateTimeEqualityUtilities)
local DateTimePickerDateRangePresetModule = require(Foundation.Enums.DateTimePickerDateRangePreset)
local DateTimePresetRangesUtilitiesModule = require(script.Parent.Parent.Utilities.DateTimePresetRangesUtilities)
local _ = require(script.Parent.Parent.DateTimeUtilities)
local ChipGroupModule = require(Foundation.Components.ChipGroup)
local ChipSizeModule = require(Foundation.Enums.ChipSize)
local TranslatorModule = require(Foundation.Utility.Localization.Translator)
local List = {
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

return function(Frame)
	-- upvalues: ReactModule (copy), List (copy), buildPresetChip (copy), ChipGroupModule (copy), ChipSizeModule (copy)
	return ReactModule.createElement(ChipGroupModule, {
		chips = ReactModule.useMemo(function()
			-- upvalues: List (upval), buildPresetChip (upval), Frame (copy)
			local List1 = {}
			
			for i = 1, #List do
				local PresetChip = buildPresetChip(List[i], Frame.selectedDates, Frame.referenceDate, Frame.selectableDateRange, Frame.onPresetSelected)
				
				if PresetChip then
					table.insert(List1, PresetChip)
				end
			end
			return List1
		end, {
			Frame.selectedDates,
			Frame.referenceDate,
			Frame.onPresetSelected,
			Frame.selectableDateRange
		}),
		LayoutOrder = Frame.LayoutOrder,
		size = ChipSizeModule.Small,
		testId = Frame.testId
	})
end