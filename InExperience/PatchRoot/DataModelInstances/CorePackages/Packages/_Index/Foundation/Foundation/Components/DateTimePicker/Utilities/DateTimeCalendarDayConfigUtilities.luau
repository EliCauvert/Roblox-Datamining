-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local DateTimeCalendarConstantsModule = require(script.Parent.DateTimeCalendarConstants)
local _ = require(script.Parent.DateTimeCalendarViewUtilities)
local DateTimePickerCalendarDayKeyPrefixModule = require(script:FindFirstAncestor("Foundation").Enums.DateTimePickerCalendarDayKeyPrefix)
local DateTimeUtilitiesModule = require(script.Parent.Parent.DateTimeUtilities)
local DaysPerWeek = DateTimeCalendarConstantsModule.DAYS_PER_WEEK
local NumElementsInDatesGrid = DateTimeCalendarConstantsModule.NUM_ELEMENTS_IN_DATES_GRID
local NumNonDayElements = DateTimeCalendarConstantsModule.NUM_NON_DAY_ELEMENTS
local NumWeekdayHeaders = DateTimeCalendarConstantsModule.NUM_WEEKDAY_HEADERS

local function countLeadingPadDays(Month, Year) --[[ Line: 49 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: DateTimeUtilitiesModule (copy), DaysPerWeek (copy)
	local FirstDayOfWeek = DateTimeUtilitiesModule.getFirstDayOfWeek(Month, Year)
	
	return if FirstDayOfWeek == 0 then DaysPerWeek else FirstDayOfWeek
end

local function countTrailingEmptyDays(p1, p2): number
	-- upvalues: DaysPerWeek (copy)
	return (DaysPerWeek - (p1 + p2) % DaysPerWeek) % DaysPerWeek
end

return {
	buildCalendarDayConfigs = function(p1)
		-- upvalues: NumWeekdayHeaders (copy), DateTimeUtilitiesModule (copy), DaysPerWeek (copy), DateTimePickerCalendarDayKeyPrefixModule (copy), NumNonDayElements (copy), NumElementsInDatesGrid (copy), countLeadingPadDays (copy)
		local List = {}
		local NewNumWeekdayHeaders = NumWeekdayHeaders + 1
		local PrevMonthInfo, PrevMonthInfo2 = DateTimeUtilitiesModule.getPrevMonthInfo(p1.month, p1.year)
		local DaysInMonth = DateTimeUtilitiesModule.getDaysInMonth(PrevMonthInfo, PrevMonthInfo2)
		local CountLeadingPadDaysResult = countLeadingPadDays(p1.month, p1.year)
		for i = 1, CountLeadingPadDaysResult do
			table.insert(List, {
				day = DaysInMonth - CountLeadingPadDaysResult + i,
				keyPrefix = DateTimePickerCalendarDayKeyPrefixModule.PrevMonth,
				LayoutOrder = NewNumWeekdayHeaders,
				month = PrevMonthInfo,
				year = PrevMonthInfo2
			})
			NewNumWeekdayHeaders += 1
		end
		for i = 1, DateTimeUtilitiesModule.getDaysInMonth(p1.month, p1.year) do
			table.insert(List, {
				applyEmphasis = true,
				day = i,
				keyPrefix = DateTimePickerCalendarDayKeyPrefixModule.CurrentMonth,
				LayoutOrder = NewNumWeekdayHeaders,
				month = p1.month,
				year = p1.year
			})
			NewNumWeekdayHeaders += 1
		end
		local LastDayOfWeek: number = DateTimeUtilitiesModule.getLastDayOfWeek(p1.month, p1.year)
		local NextMonthInfo, NextMonthInfo2 = DateTimeUtilitiesModule.getNextMonthInfo(p1.month, p1.year)
		local DaysPerWeekDelta = DaysPerWeek - (LastDayOfWeek + 1)
		local NewNumNonDayElements = NumNonDayElements + #List
		
		if DaysPerWeekDelta + NewNumNonDayElements < NumElementsInDatesGrid then
			DaysPerWeekDelta += NumElementsInDatesGrid - NewNumNonDayElements - DaysPerWeekDelta
		end
		for i = 1, DaysPerWeekDelta do
			table.insert(List, {
				day = i,
				keyPrefix = DateTimePickerCalendarDayKeyPrefixModule.NextMonth,
				LayoutOrder = NewNumWeekdayHeaders,
				month = NextMonthInfo,
				year = NextMonthInfo2
			})
			NewNumWeekdayHeaders += 1
		end
		return List
	end,
	buildTwoMonthPaneCellConfigs = function(Month, Year)
		-- upvalues: NumWeekdayHeaders (copy), DateTimeUtilitiesModule (copy), DaysPerWeek (copy)
		local List = {}
		local NewNumWeekdayHeaders = NumWeekdayHeaders + 1
		local FirstDayOfWeek = DateTimeUtilitiesModule.getFirstDayOfWeek(Month, Year)
		
		for i = 1, FirstDayOfWeek do
			table.insert(List, { key = `lead-{i}`, LayoutOrder = NewNumWeekdayHeaders })
			NewNumWeekdayHeaders += 1
		end
		local DaysInMonth = DateTimeUtilitiesModule.getDaysInMonth(Month, Year)
		
		for i = 1, DaysInMonth do
			table.insert(List, {
				day = i,
				key = `day-{i}`,
				LayoutOrder = NewNumWeekdayHeaders,
				month = Month,
				year = Year
			})
			NewNumWeekdayHeaders += 1
		end
		for i = 1, (DaysPerWeek - (FirstDayOfWeek + DaysInMonth) % DaysPerWeek) % DaysPerWeek do
			table.insert(List, { key = `trail-{i}`, LayoutOrder = NewNumWeekdayHeaders })
			NewNumWeekdayHeaders += 1
		end
		return List
	end
}