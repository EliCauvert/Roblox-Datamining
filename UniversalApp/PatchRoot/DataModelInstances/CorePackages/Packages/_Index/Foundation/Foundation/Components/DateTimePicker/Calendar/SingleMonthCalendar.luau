local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local CalendarGrid = require(script.Parent.CalendarGrid).CalendarGrid
local CalendarHeaderModule = require(script.Parent.CalendarHeader)
local DateTimeCalendarConstantsModule = require(script.Parent.Parent.Utilities.DateTimeCalendarConstants)
local DateTimeCalendarViewUtilitiesModule = require(script.Parent.Parent.Utilities.DateTimeCalendarViewUtilities)
local DateTimeLayoutUtilitiesModule = require(script.Parent.Parent.Utilities.DateTimeLayoutUtilities)
local _ = require(script.Parent.Parent.DateTimeUtilities)
local TimeListModule = require(script.Parent.Parent.Time.TimeList)
local ViewModule = require(Foundation.Components.View)
local UseSingleMonthCalendarStateModule = require(script.Parent.useSingleMonthCalendarState)
local UseScaledValueModule = require(Foundation.Utility.useScaledValue)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local config = { testId = "--foundation-calendar" }

local function CalendarPane(Frame: Frame)
	-- upvalues: ReactCompilerRuntimeModule (copy), CalendarPane (copy), CalendarHeaderModule (copy), CalendarGrid (copy), ViewModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(25, CalendarPane)
	local CgResultEntry = CgResult[5]
	
	if CgResult[4] ~= Frame.showTimeList then
		CgResultEntry = {
			["col gap-small padding-large"] = Frame.showTimeList == true,
			["col auto-y"] = Frame.showTimeList ~= true
		}
		CgResult[4] = Frame.showTimeList
		CgResult[5] = CgResultEntry
	end
	local IsNotCgResultEntryMatch = CgResult[1] ~= Frame.selectableDateRange
	local IsNotCgResultEntryMatch1 = CgResult[2] ~= Frame.state.currViewDate
	local IsNotCgResultEntryMatch2 = CgResult[3] ~= Frame.testId
	local CgResultEntry1 = CgResult[9]
	
	if IsNotCgResultEntryMatch or IsNotCgResultEntryMatch1 or CgResult[6] ~= Frame.state.navigateToNextMonth or CgResult[7] ~= Frame.state.navigateToPreviousMonth or CgResult[8] ~= Frame.state.onViewDateChanged or IsNotCgResultEntryMatch2 then
		CgResultEntry1 = ReactCompilerRuntimeModule.jsx(CalendarHeaderModule, {
			LayoutOrder = 1,
			onNextMonth = Frame.state.navigateToNextMonth,
			onPreviousMonth = Frame.state.navigateToPreviousMonth,
			onViewDateChanged = Frame.state.onViewDateChanged,
			selectableDateRange = Frame.selectableDateRange,
			testId = Frame.testId,
			viewDate = Frame.state.currViewDate
		})
		local NavigateToPreviousMonth = Frame.state.navigateToPreviousMonth
		local OnViewDateChanged = Frame.state.onViewDateChanged
		CgResult[6] = Frame.state.navigateToNextMonth
		CgResult[7] = NavigateToPreviousMonth
		CgResult[8] = OnViewDateChanged
		CgResult[9] = CgResultEntry1
	end
	local CgResultEntry2 = CgResult[18]
	
	if CgResult[10] ~= Frame.gridSize or CgResult[11] ~= Frame.scaledCalendarWidth or IsNotCgResultEntryMatch or IsNotCgResultEntryMatch1 or CgResult[12] ~= Frame.state.handleDateActivated or CgResult[13] ~= Frame.state.highlightDates or CgResult[14] ~= Frame.state.isDateRange or CgResult[15] ~= Frame.state.localSelectedDateTimes or CgResult[16] ~= Frame.state.onHoverEnter or CgResult[17] ~= Frame.state.onHoverLeave or IsNotCgResultEntryMatch2 then
		CgResultEntry2 = ReactCompilerRuntimeModule.jsx(CalendarGrid, {
			LayoutOrder = 2,
			currViewDate = Frame.state.currViewDate,
			handleDateActivated = Frame.state.handleDateActivated,
			highlightDates = Frame.state.highlightDates,
			isDateRange = Frame.state.isDateRange,
			localSelectedDateTimes = Frame.state.localSelectedDateTimes,
			onHoverEnter = Frame.state.onHoverEnter,
			onHoverLeave = Frame.state.onHoverLeave,
			scaledCalendarWidth = Frame.scaledCalendarWidth,
			selectableDateRange = Frame.selectableDateRange,
			Size = Frame.gridSize,
			testId = Frame.testId
		})
		local ScaledCalendarWidth = Frame.scaledCalendarWidth
		local HandleDateActivated = Frame.state.handleDateActivated
		local HighlightDates = Frame.state.highlightDates
		local IsDateRange = Frame.state.isDateRange
		local LocalSelectedDateTimes = Frame.state.localSelectedDateTimes
		local OnHoverEnter = Frame.state.onHoverEnter
		local OnHoverLeave = Frame.state.onHoverLeave
		CgResult[10] = Frame.gridSize
		CgResult[11] = ScaledCalendarWidth
		CgResult[12] = HandleDateActivated
		CgResult[13] = HighlightDates
		CgResult[14] = IsDateRange
		CgResult[15] = LocalSelectedDateTimes
		CgResult[16] = OnHoverEnter
		CgResult[17] = OnHoverLeave
		CgResult[18] = CgResultEntry2
	end
	if IsNotCgResultEntryMatch then
		CgResult[1] = Frame.selectableDateRange
	end
	if IsNotCgResultEntryMatch1 then
		CgResult[2] = Frame.state.currViewDate
	end
	if IsNotCgResultEntryMatch2 then
		CgResult[3] = Frame.testId
	end
	local JsxResult = CgResult[25]
	
	if CgResult[19] ~= Frame.LayoutOrder or CgResult[20] ~= Frame.Size or (CgResult[21] ~= Frame.rootTestId or CgResult[22] ~= CgResultEntry or CgResult[23] ~= CgResultEntry1 or CgResult[24] ~= CgResultEntry2) then
		JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, {
			LayoutOrder = Frame.LayoutOrder,
			Size = Frame.Size,
			tag = CgResultEntry,
			testId = Frame.rootTestId
		}, {
			CalendarHeader = CgResultEntry1,
			WeekAndDates = CgResultEntry2
		})
		local Size = Frame.Size
		local RootTestId = Frame.rootTestId
		CgResult[19] = Frame.LayoutOrder
		CgResult[20] = Size
		CgResult[21] = RootTestId
		CgResult[22] = CgResultEntry
		CgResult[23] = CgResultEntry1
		CgResult[24] = CgResultEntry2
		CgResult[25] = JsxResult
	end
	return JsxResult
end

ReactCompilerRuntimeModule.am(CalendarPane, {
	"LayoutOrder", "Size", "gridSize", "rootTestId", "scaledCalendarWidth",
	"selectableDateRange", "showTimeList", "state", "testId"
})

local function SingleMonthCalendar(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), SingleMonthCalendar (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), UseScaledValueModule (copy), DateTimeLayoutUtilitiesModule (copy), UseSingleMonthCalendarStateModule (copy), DateTimeCalendarConstantsModule (copy), CalendarPane (copy), ViewModule (copy), DateTimeCalendarViewUtilitiesModule (copy), ReactModule (copy), TimeListModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(2, SingleMonthCalendar)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	local UseTokensModuleResult = UseTokensModule()
	local UseScaledValueModuleResult = UseScaledValueModule(DateTimeLayoutUtilitiesModule.CALENDAR_WIDTH)
	local UseScaledValueModuleResult1 = UseScaledValueModule(DateTimeLayoutUtilitiesModule.TIME_LIST_WIDTH)
	local UseSingleMonthCalendarStateModuleResult = UseSingleMonthCalendarStateModule({
		isDateRange = WithDefaultsModuleResult.isDateRange,
		onSelectedDateChanged = WithDefaultsModuleResult.onSelectedDateChanged,
		referenceDate = WithDefaultsModuleResult.referenceDate,
		selectableDateRange = WithDefaultsModuleResult.selectableDateRange,
		selectedDates = WithDefaultsModuleResult.selectedDates,
		showTimeList = WithDefaultsModuleResult.showTimeList,
		viewAnchorDate = WithDefaultsModuleResult.viewAnchorDate
	})
	
	if not WithDefaultsModuleResult.showTimeList then
		return ReactCompilerRuntimeModule.jsx(CalendarPane, {
			LayoutOrder = WithDefaultsModuleResult.LayoutOrder,
			rootTestId = WithDefaultsModuleResult.testId,
			scaledCalendarWidth = UseScaledValueModuleResult,
			selectableDateRange = WithDefaultsModuleResult.selectableDateRange,
			Size = UDim2.fromOffset(UseScaledValueModuleResult, 0),
			state = UseSingleMonthCalendarStateModuleResult,
			testId = WithDefaultsModuleResult.testId
		})
	end
	local SingleWithTimeLayout = DateTimeLayoutUtilitiesModule.computeSingleWithTimeLayout(UseScaledValueModuleResult, UseScaledValueModuleResult1, UseTokensModuleResult, DateTimeCalendarConstantsModule.NUM_CALENDAR_GRID_ROWS)
	local config1 = {
		tag = "row align-y-top auto-xy",
		LayoutOrder = WithDefaultsModuleResult.LayoutOrder,
		testId = WithDefaultsModuleResult.testId
	}
	local JsxResult = ReactCompilerRuntimeModule.jsx(CalendarPane, {
		LayoutOrder = 1,
		showTimeList = true,
		gridSize = UDim2.fromOffset(UseScaledValueModuleResult, SingleWithTimeLayout.gridHeight),
		scaledCalendarWidth = UseScaledValueModuleResult,
		selectableDateRange = WithDefaultsModuleResult.selectableDateRange,
		Size = UDim2.fromOffset(SingleWithTimeLayout.calendarColumnWidth, SingleWithTimeLayout.bodyHeight),
		state = UseSingleMonthCalendarStateModuleResult,
		testId = WithDefaultsModuleResult.testId
	})
	local JsxResult1 = ReactCompilerRuntimeModule.jsx(ViewModule, {
		LayoutOrder = 2,
		backgroundStyle = UseTokensModuleResult.Color.Stroke.Default,
		Size = UDim2.fromOffset(UseTokensModuleResult.Stroke.Standard, SingleWithTimeLayout.bodyHeight)
	})
	local _UDim2 = UDim2.fromOffset(SingleWithTimeLayout.timeListColumnWidth, SingleWithTimeLayout.bodyHeight)
	local CgResultEntry = CgResult[2]
	
	if CgResult[1] ~= _UDim2 then
		CgResultEntry = {
			LayoutOrder = 3,
			tag = "col padding-large",
			Size = _UDim2
		}
		CgResult[1] = _UDim2
		CgResult[2] = CgResultEntry
	end
	return ReactCompilerRuntimeModule.jsx(ViewModule, config1, {
		CalendarPane = JsxResult,
		Divider = JsxResult1,
		TimeListColumn = ReactModule.createElement(ViewModule, CgResultEntry, {
			TimeList = ReactCompilerRuntimeModule.jsx(TimeListModule, {
				dateTime = UseSingleMonthCalendarStateModuleResult.selectedDateTimes[1],
				dayAnchor = DateTimeCalendarViewUtilitiesModule.resolveAnchorDate(UseSingleMonthCalendarStateModuleResult.selectedDateTimes, WithDefaultsModuleResult.viewAnchorDate or WithDefaultsModuleResult.referenceDate),
				height = SingleWithTimeLayout.timeListHeight,
				LayoutOrder = 1,
				onItemChanged = UseSingleMonthCalendarStateModuleResult.onTimeListItemChanged,
				testId = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--time-list",
				width = UDim.new(0, UseScaledValueModuleResult1)
			})
		})
	})
end

return SingleMonthCalendar