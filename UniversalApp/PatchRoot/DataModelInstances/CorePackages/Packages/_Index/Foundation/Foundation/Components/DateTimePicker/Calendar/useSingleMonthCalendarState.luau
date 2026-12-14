local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local ReactModule = require(script:FindFirstAncestor("Foundation").Parent.React)
local DateTimeCalendarDayAppearanceUtilitiesModule = require(script.Parent.Parent.Utilities.DateTimeCalendarDayAppearanceUtilities)
local DateTimeCalendarViewUtilitiesModule = require(script.Parent.Parent.Utilities.DateTimeCalendarViewUtilities)
local DateTimeParsingUtilitiesModule = require(script.Parent.Parent.Utilities.DateTimeParsingUtilities)
local DateTimeRangeSelectionUtilitiesModule = require(script.Parent.Parent.Utilities.DateTimeRangeSelectionUtilities)
local DateTimeUtilitiesModule = require(script.Parent.Parent.DateTimeUtilities)
local list = {
	function()
		return nil
	end
}

return function(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), ReactModule (copy), DateTimeRangeSelectionUtilitiesModule (copy), DateTimeUtilitiesModule (copy), DateTimeCalendarViewUtilitiesModule (copy), list (copy), DateTimeCalendarDayAppearanceUtilitiesModule (copy), DateTimeParsingUtilitiesModule (copy)
	local AcceptsDateRange = nil
	local UseMemoResult = nil
	local SelectedDateTimes = nil
	local Callback = nil
	local CurrViewDate = nil
	local Callback1 = nil
	local UseStateResult3 = nil
	local UseStateResult2_2 = nil
	local CResult = ReactCompilerRuntimeModule.c(13)
	local IsIsDateRange = p1.isDateRange == true
	AcceptsDateRange = IsIsDateRange
	UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), DateTimeRangeSelectionUtilitiesModule (upval), AcceptsDateRange (ref)
		return if p1.selectedDates then DateTimeRangeSelectionUtilitiesModule.normalizeDates({
			acceptsDateRange = AcceptsDateRange,
			dates = p1.selectedDates
		}) else {}
	end, { p1.selectedDates, AcceptsDateRange })
	local UseStateResult, UseStateResult2 = ReactModule.useState(UseMemoResult)
	SelectedDateTimes = UseStateResult
	Callback = UseStateResult2
	ReactModule.useEffect(function()
		-- upvalues: Callback (ref), UseMemoResult (ref)
		Callback(UseMemoResult)
	end, { UseMemoResult })
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseMemoResult (ref)
		if not p1.selectedDates then
			p1.onSelectedDateChanged(UseMemoResult)
			
			return
		end
	end, {
		p1.selectedDates,
		UseMemoResult,
		p1.onSelectedDateChanged
	})
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: SelectedDateTimes (ref), DateTimeUtilitiesModule (upval)
		local List = {}
		
		for _, selectedDateTime in SelectedDateTimes do
			table.insert(List, DateTimeUtilitiesModule.toLocalTime(selectedDateTime))
		end
		return List
	end, { SelectedDateTimes })
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(DateTimeCalendarViewUtilitiesModule.toViewDate(DateTimeCalendarViewUtilitiesModule.resolveAnchorDate(p1.selectedDates, p1.referenceDate)))
	CurrViewDate = UseStateResult1
	Callback1 = UseStateResult2_1
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), Callback1 (ref), DateTimeCalendarViewUtilitiesModule (upval)
		if p1.viewAnchorDate then
			Callback1(DateTimeCalendarViewUtilitiesModule.toViewDate(p1.viewAnchorDate))
			
			return
		end
	end, { p1.viewAnchorDate })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: DateTimeUtilitiesModule (upval), CurrViewDate (ref), Callback1 (ref)
		local NextMonthInfo, NextMonthInfo2 = DateTimeUtilitiesModule.getNextMonthInfo(CurrViewDate.month, CurrViewDate.year)
		Callback1({ month = NextMonthInfo, year = NextMonthInfo2 })
	end, { CurrViewDate })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: DateTimeUtilitiesModule (upval), CurrViewDate (ref), Callback1 (ref)
		local PrevMonthInfo, PrevMonthInfo2 = DateTimeUtilitiesModule.getPrevMonthInfo(CurrViewDate.month, CurrViewDate.year)
		Callback1({ month = PrevMonthInfo, year = PrevMonthInfo2 })
	end, { CurrViewDate })
	local UseResult2 = ReactModule.useCallback(function(p2)
		-- upvalues: Callback1 (ref)
		Callback1(p2)
	end, {})
	UseStateResult3, UseStateResult2_2 = ReactModule.useState(list[1])
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: AcceptsDateRange (ref), SelectedDateTimes (ref), DateTimeCalendarDayAppearanceUtilitiesModule (upval), UseStateResult3 (ref)
		return if AcceptsDateRange then DateTimeCalendarDayAppearanceUtilitiesModule.resolveHighlightDates(SelectedDateTimes, UseStateResult3) else SelectedDateTimes
	end, { AcceptsDateRange, SelectedDateTimes, UseStateResult3 })
	local UseResult3 = ReactModule.useCallback(function(p2)
		-- upvalues: AcceptsDateRange (ref), UseStateResult2_2 (ref)
		if AcceptsDateRange then
			UseStateResult2_2(p2)
			
			return
		end
	end, { AcceptsDateRange })
	local UseResult4 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_2 (ref)
		UseStateResult2_2(nil)
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: AcceptsDateRange (ref), SelectedDateTimes (ref), UseStateResult2_2 (ref)
		if not AcceptsDateRange then return end
		if not SelectedDateTimes[1] or SelectedDateTimes[2] then
			UseStateResult2_2(nil)
		end
	end, { AcceptsDateRange, SelectedDateTimes })
	local UseResult5 = ReactModule.useCallback(function(p2, Month, Year)
		-- upvalues: SelectedDateTimes (ref), DateTimeUtilitiesModule (upval), p1 (copy), DateTimeCalendarViewUtilitiesModule (upval), Callback1 (ref), UseStateResult2_2 (ref), AcceptsDateRange (ref), DateTimeRangeSelectionUtilitiesModule (upval), Callback (ref)
		local Hour = 0
		local Minute = 0
		local SelectedDateTime = SelectedDateTimes[1]
		
		if SelectedDateTime then
			local LocalTime = DateTimeUtilitiesModule.toLocalTime(SelectedDateTime)
			Hour = LocalTime.Hour
			Minute = LocalTime.Minute
		end
		local _DateTime = DateTime.fromLocalTime(Year, Month, p2, Hour, Minute)
		
		if p1.showTimeList then
			_DateTime = DateTimeCalendarViewUtilitiesModule.roundUpToNearestHalfHour(_DateTime)
		end
		Callback1({ month = Month, year = Year })
		UseStateResult2_2(nil)
		local SelectRangeEndpointResult = if AcceptsDateRange then DateTimeRangeSelectionUtilitiesModule.selectRangeEndpoint(SelectedDateTimes, _DateTime) else { _DateTime }
		Callback(SelectRangeEndpointResult)
		p1.onSelectedDateChanged(SelectRangeEndpointResult)
	end, {
		AcceptsDateRange,
		p1.showTimeList,
		p1.onSelectedDateChanged,
		SelectedDateTimes
	})
	local UseResult6 = ReactModule.useCallback(function(p2)
		-- upvalues: DateTimeParsingUtilitiesModule (upval), Callback (ref), p1 (copy)
		local AdjustForDaylightSavingResult = DateTimeParsingUtilitiesModule.adjustForDaylightSaving(DateTime.fromUnixTimestamp(p2))
		Callback({ AdjustForDaylightSavingResult })
		p1.onSelectedDateChanged({ AdjustForDaylightSavingResult })
	end, { p1.onSelectedDateChanged })
	local CResultEntry = CResult[13]
	
	if CResult[1] ~= IsIsDateRange or CResult[2] ~= UseStateResult or CResult[3] ~= UseMemoResult1 or CResult[4] ~= UseStateResult1 or CResult[5] ~= UseResult or CResult[6] ~= UseResult1 or CResult[7] ~= UseResult2 or CResult[8] ~= UseMemoResult2 or CResult[9] ~= UseResult3 or CResult[10] ~= UseResult4 or CResult[11] ~= UseResult5 or CResult[12] ~= UseResult6 then
		CResultEntry = {
			currViewDate = CurrViewDate,
			handleDateActivated = UseResult5,
			highlightDates = UseMemoResult2,
			isDateRange = AcceptsDateRange,
			localSelectedDateTimes = UseMemoResult1,
			navigateToNextMonth = UseResult,
			navigateToPreviousMonth = UseResult1,
			onHoverEnter = UseResult3,
			onHoverLeave = UseResult4,
			onTimeListItemChanged = UseResult6,
			onViewDateChanged = UseResult2,
			selectedDateTimes = SelectedDateTimes
		}
		CResult[1] = IsIsDateRange
		CResult[2] = UseStateResult
		CResult[3] = UseMemoResult1
		CResult[4] = UseStateResult1
		CResult[5] = UseResult
		CResult[6] = UseResult1
		CResult[7] = UseResult2
		CResult[8] = UseMemoResult2
		CResult[9] = UseResult3
		CResult[10] = UseResult4
		CResult[11] = UseResult5
		CResult[12] = UseResult6
		CResult[13] = CResultEntry
	end
	return CResultEntry
end