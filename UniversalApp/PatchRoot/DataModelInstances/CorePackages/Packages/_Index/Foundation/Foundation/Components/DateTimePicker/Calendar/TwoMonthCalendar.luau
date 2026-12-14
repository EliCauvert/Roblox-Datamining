local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local DateTimeCalendarViewUtilitiesModule = require(script.Parent.Parent.Utilities.DateTimeCalendarViewUtilities)
local DateTimeLayoutUtilitiesModule = require(script.Parent.Parent.Utilities.DateTimeLayoutUtilities)
local DateTimeUtilitiesModule = require(script.Parent.Parent.DateTimeUtilities)
local DividerModule = require(Foundation.Components.Divider)
local TwoMonthCalendarHeaderModule = require(script.Parent.TwoMonthCalendarHeader)
local TwoMonthCalendarPaneModule = require(script.Parent.TwoMonthCalendarPane)
local ViewModule = require(Foundation.Components.View)
local UseScaledValueModule = require(Foundation.Utility.useScaledValue)
local JsxResults = {
	function()
		return nil
	end,
	false
}

return function(Frame: Frame)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseScaledValueModule (copy), DateTimeLayoutUtilitiesModule (copy), ReactModule (copy), DateTimeCalendarViewUtilitiesModule (copy), JsxResults (copy), DateTimeUtilitiesModule (copy), TwoMonthCalendarHeaderModule (copy), DividerModule (copy), TwoMonthCalendarPaneModule (copy), ViewModule (copy)
	local Callback = nil
	local Callback1 = nil
	local UseRefResult = nil
	local CResult = ReactCompilerRuntimeModule.c(42)
	local UseScaledValueModuleResult: number = UseScaledValueModule(DateTimeLayoutUtilitiesModule.PANE_WIDTH)
	local UseScaledValueModuleResultRatio = UseScaledValueModuleResult / 7
	local UseStateResult, UseStateResult2 = ReactModule.useState(DateTimeCalendarViewUtilitiesModule.toViewDate(DateTimeCalendarViewUtilitiesModule.resolveAnchorDate(Frame.selectedDates, Frame.referenceDate)))
	Callback = UseStateResult2
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(JsxResults[1])
	Callback1 = UseStateResult2_1
	UseRefResult = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: Frame (copy), Callback (ref), DateTimeCalendarViewUtilitiesModule (upval)
		if Frame.viewAnchorDate then
			Callback(DateTimeCalendarViewUtilitiesModule.toViewDate(Frame.viewAnchorDate))
			
			return
		end
	end, { Frame.viewAnchorDate })
	ReactModule.useEffect(function()
		-- upvalues: Frame (copy), Callback (ref), DateTimeCalendarViewUtilitiesModule (upval)
		if Frame.viewAnchorDate or Frame.selectedDates and Frame.selectedDates[1] then return end
		if Frame.referenceDate then
			Callback(DateTimeCalendarViewUtilitiesModule.toViewDate(Frame.referenceDate))
		end
	end, {
		Frame.viewAnchorDate,
		Frame.referenceDate,
		Frame.selectedDates
	})
	ReactModule.useEffect(function()
		-- upvalues: Frame (copy), Callback1 (ref)
		local SelectedDates = Frame.selectedDates
		
		if not SelectedDates or not SelectedDates[1] or SelectedDates[2] then
			Callback1(nil)
		end
	end, { Frame.selectedDates })
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (ref), Callback1 (ref)
		local Current = UseRefResult.current
		
		if Current == nil then return end
		local MouseLeaveConnection = Current.MouseLeave:Connect(function()
			-- upvalues: Callback1 (upval)
			Callback1(nil)
		end)
		
		return function()
			-- upvalues: MouseLeaveConnection (copy)
			MouseLeaveConnection:Disconnect()
		end
	end, {})
	local CResultEntry: () -> () = CResult[3]
	
	if CResult[2] ~= true then
		CResultEntry = function()
			-- upvalues: Callback (ref), DateTimeUtilitiesModule (upval)
			Callback(function(p1)
				-- upvalues: DateTimeUtilitiesModule (upval)
				local PrevMonthInfo, PrevMonthInfo2 = DateTimeUtilitiesModule.getPrevMonthInfo(p1.month, p1.year)
				
				return { month = PrevMonthInfo, year = PrevMonthInfo2 }
			end)
		end
		
		CResult[2] = true
		CResult[3] = CResultEntry
	end
	local CResultEntry1: () -> () = CResult[5]
	
	if CResult[4] ~= true then
		CResultEntry1 = function()
			-- upvalues: Callback (ref), DateTimeUtilitiesModule (upval)
			Callback(function(p1)
				-- upvalues: DateTimeUtilitiesModule (upval)
				local NextMonthInfo, NextMonthInfo2 = DateTimeUtilitiesModule.getNextMonthInfo(p1.month, p1.year)
				
				return { month = NextMonthInfo, year = NextMonthInfo2 }
			end)
		end
		
		CResult[4] = true
		CResult[5] = CResultEntry1
	end
	local CResultEntry2: (any) -> () = CResult[7]
	
	if CResult[6] ~= true then
		CResultEntry2 = function(p1)
			-- upvalues: Callback1 (ref)
			Callback1(p1)
		end
		
		CResult[6] = true
		CResult[7] = CResultEntry2
	end
	local CResultEntry3: (any) -> () = CResult[9]
	
	if CResult[8] ~= Frame.onDayActivated then
		CResultEntry3 = function(p1)
			-- upvalues: Callback1 (ref), Frame (copy)
			Callback1(nil)
			Frame.onDayActivated(p1)
		end
		
		CResult[8] = Frame.onDayActivated
		CResult[9] = CResultEntry3
	end
	local NextMonthInfo, NextMonthInfo2 = DateTimeUtilitiesModule.getNextMonthInfo(UseStateResult.month, UseStateResult.year)
	local LayoutOrder = Frame.LayoutOrder
	local TestId = Frame.testId
	local TestId1 = Frame.testId
	local CResultEntry4 = CResult[14]
	
	if CResult[10] ~= Frame.testId or CResult[11] ~= UseStateResult or CResult[12] ~= NextMonthInfo or CResult[13] ~= NextMonthInfo2 then
		CResultEntry4 = ReactCompilerRuntimeModule.jsx(TwoMonthCalendarHeaderModule, {
			currViewDate = UseStateResult,
			onNextMonth = CResultEntry1,
			onPreviousMonth = CResultEntry,
			secondMonth = NextMonthInfo,
			secondYear = NextMonthInfo2,
			testId = TestId1
		})
		CResult[10] = Frame.testId
		CResult[11] = UseStateResult
		CResult[12] = NextMonthInfo
		CResult[13] = NextMonthInfo2
		CResult[14] = CResultEntry4
	end
	local JsxResult = JsxResults[2]
	
	if JsxResult == false then
		JsxResult = ReactCompilerRuntimeModule.jsx(DividerModule, { LayoutOrder = 2 })
		JsxResults[2] = JsxResult
	end
	local CResultEntry5 = CResult[16]
	
	if CResult[15] ~= true then
		CResultEntry5 = {
			LayoutOrder = 3,
			tag = "row align-y-top gap-large auto-xy padding-x-large padding-y-small",
			ref = UseRefResult
		}
		CResult[15] = true
		CResult[16] = CResultEntry5
	end
	local SelectableDateRange = Frame.selectableDateRange
	local SelectedDates = Frame.selectedDates
	local TestId2 = Frame.testId
	local IsNotCResultEntryMatch = CResult[1] ~= CResultEntry3
	local CResultEntry51 = CResult[25]
	
	if CResult[17] ~= Frame.selectableDateRange or CResult[18] ~= Frame.selectedDates or CResult[19] ~= Frame.testId or CResult[20] ~= UseScaledValueModuleResult or CResult[21] ~= UseScaledValueModuleResultRatio or CResult[22] ~= UseStateResult.month or CResult[23] ~= UseStateResult.year or CResult[24] ~= UseStateResult1 or IsNotCResultEntryMatch then
		CResultEntry51 = ReactCompilerRuntimeModule.jsx(TwoMonthCalendarPaneModule, {
			LayoutOrder = 1,
			cellSize = UseScaledValueModuleResultRatio,
			hoveredDate = UseStateResult1,
			month = UseStateResult.month,
			onDayActivated = CResultEntry3,
			onHoverEnter = CResultEntry2,
			paneWidth = UseScaledValueModuleResult,
			selectableDateRange = SelectableDateRange,
			selectedDates = SelectedDates,
			testId = TestId2,
			year = UseStateResult.year
		})
		local SelectedDates1 = Frame.selectedDates
		local TestId3 = Frame.testId
		local Month = UseStateResult.month
		local Year = UseStateResult.year
		CResult[17] = Frame.selectableDateRange
		CResult[18] = SelectedDates1
		CResult[19] = TestId3
		CResult[20] = UseScaledValueModuleResult
		CResult[21] = UseScaledValueModuleResultRatio
		CResult[22] = Month
		CResult[23] = Year
		CResult[24] = UseStateResult1
		CResult[25] = CResultEntry51
	end
	local SelectableDateRange1 = Frame.selectableDateRange
	local SelectedDates2 = Frame.selectedDates
	local TestId4 = Frame.testId
	local CResultEntry6 = CResult[34]
	
	if CResult[26] ~= Frame.selectableDateRange or CResult[27] ~= Frame.selectedDates or CResult[28] ~= Frame.testId or CResult[29] ~= UseScaledValueModuleResult or CResult[30] ~= UseScaledValueModuleResultRatio or CResult[31] ~= UseStateResult1 or IsNotCResultEntryMatch or CResult[32] ~= NextMonthInfo or CResult[33] ~= NextMonthInfo2 then
		CResultEntry6 = ReactCompilerRuntimeModule.jsx(TwoMonthCalendarPaneModule, {
			LayoutOrder = 2,
			cellSize = UseScaledValueModuleResultRatio,
			hoveredDate = UseStateResult1,
			month = NextMonthInfo,
			onDayActivated = CResultEntry3,
			onHoverEnter = CResultEntry2,
			paneWidth = UseScaledValueModuleResult,
			selectableDateRange = SelectableDateRange1,
			selectedDates = SelectedDates2,
			testId = TestId4,
			year = NextMonthInfo2
		})
		local SelectedDates3 = Frame.selectedDates
		local TestId5 = Frame.testId
		CResult[26] = Frame.selectableDateRange
		CResult[27] = SelectedDates3
		CResult[28] = TestId5
		CResult[29] = UseScaledValueModuleResult
		CResult[30] = UseScaledValueModuleResultRatio
		CResult[31] = UseStateResult1
		CResult[32] = NextMonthInfo
		CResult[33] = NextMonthInfo2
		CResult[34] = CResultEntry6
	end
	if IsNotCResultEntryMatch then
		CResult[1] = CResultEntry3
	end
	local CResultEntry7 = CResult[37]
	
	if CResult[35] ~= CResultEntry51 or CResult[36] ~= CResultEntry6 then
		CResultEntry7 = ReactModule.createElement(ViewModule, CResultEntry5, { FirstPane = CResultEntry51, SecondPane = CResultEntry6 })
		CResult[35] = CResultEntry51
		CResult[36] = CResultEntry6
		CResult[37] = CResultEntry7
	end
	local CResultEntry8 = CResult[42]
	
	if CResult[38] ~= Frame.LayoutOrder or CResult[39] ~= Frame.testId or CResult[40] ~= CResultEntry4 or CResult[41] ~= CResultEntry7 then
		CResultEntry8 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = "col size-full-0 auto-y",
			LayoutOrder = LayoutOrder,
			testId = TestId
		}, {
			Header = CResultEntry4,
			HeaderDivider = JsxResult,
			Panes = CResultEntry7
		})
		local TestId6 = Frame.testId
		CResult[38] = Frame.LayoutOrder
		CResult[39] = TestId6
		CResult[40] = CResultEntry4
		CResult[41] = CResultEntry7
		CResult[42] = CResultEntry8
	end
	return CResultEntry8
end