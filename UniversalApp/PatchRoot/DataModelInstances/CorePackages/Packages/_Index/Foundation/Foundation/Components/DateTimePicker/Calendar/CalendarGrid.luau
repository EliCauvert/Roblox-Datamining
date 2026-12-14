local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local CalendarGridDayLabelModule = require(script.Parent.CalendarGridDayLabel)
local _ = require(script.Parent.Parent.Utilities.DateTimeCalendarViewUtilities)
local DateTimeUtilitiesModule = require(script.Parent.Parent.DateTimeUtilities)
local TextModule = require(Foundation.Components.Text)
local ViewModule = require(Foundation.Components.View)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local BuildCalendarDayConfigsFunction = require(script.Parent.Parent.Utilities.DateTimeCalendarDayConfigUtilities).buildCalendarDayConfigs
local DAYSPERWEEK = require(script.Parent.Parent.Utilities.DateTimeCalendarConstants).DAYS_PER_WEEK
local GetDayCellAppearanceFunction = require(script.Parent.Parent.Utilities.DateTimeCalendarDayAppearanceUtilities).getDayCellAppearance
local MemoResult = ReactModule.memo(function(Frame)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseTokensModule (copy), ReactModule (copy), ViewModule (copy), CalendarGridDayLabelModule (copy)
	local CResult = ReactCompilerRuntimeModule.c(18)
	local UseTokensModuleResult = UseTokensModule()
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Frame (copy)
		return if Frame.onHoverEnter == nil then nil else function()
			-- upvalues: Frame (upval)
			Frame.onHoverEnter(DateTime.fromLocalTime(Frame.year, Frame.month, Frame.day))
		end
	end, { Frame.onHoverEnter, Frame.year, Frame.month, Frame.day })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: Frame (copy)
		Frame.handleDateActivated(Frame.day, Frame.month, Frame.year)
	end, {
		Frame.handleDateActivated,
		Frame.day,
		Frame.month,
		Frame.year
	})
	local IsNotBandRadiusTagMatch: boolean = Frame.bandRadiusTag ~= nil and Frame.bandRadiusTag ~= ""
	local LayoutOrder = Frame.LayoutOrder
	local RangeFill = nil
	
	if Frame.isHighlighted and not Frame.isSelected then
		local Background = UseTokensModuleResult.Color.ActionStandard.Background
		local CResultEntry = CResult[4]
		
		if CResult[1] ~= Frame.bandRadiusTag or CResult[2] ~= Background or CResult[3] ~= IsNotBandRadiusTagMatch then
			CResultEntry = ReactCompilerRuntimeModule.jsx(ViewModule, {
				ZIndex = 0,
				backgroundStyle = Background,
				tag = {
					["size-full"] = true,
					[Frame.bandRadiusTag] = IsNotBandRadiusTagMatch
				}
			})
			CResult[1] = Frame.bandRadiusTag
			CResult[2] = Background
			CResult[3] = IsNotBandRadiusTagMatch
			CResult[4] = CResultEntry
		end
		RangeFill = CResultEntry
	else
		RangeFill = nil
	end
	return ReactCompilerRuntimeModule.jsx(ViewModule, { tag = "size-full", LayoutOrder = LayoutOrder }, {
		RangeFill = RangeFill,
		Day = ReactCompilerRuntimeModule.jsx(CalendarGridDayLabelModule, {
			highlight = false,
			LayoutOrder = 1,
			bandPosition = if Frame.isSelected then Frame.bandPosition else nil,
			bandRadiusTag = if Frame.isSelected then Frame.bandRadiusTag else nil,
			bandSize = if Frame.isSelected then Frame.bandSize else nil,
			emphasizeText = if Frame.applyEmphasis then Frame.isSelectable and not Frame.isSelected else nil,
			isSelectable = Frame.isSelectable,
			isSelected = Frame.isSelected,
			onActivated = UseResult,
			onHoverEnter = UseMemoResult,
			testId = Frame.testId,
			label = table.pack((tostring(Frame.day)))[1]
		})
	})
end)

return {
	CalendarGrid = function(Frame)
		-- upvalues: ReactCompilerRuntimeModule (copy), UseTokensModule (copy), ReactModule (copy), BuildCalendarDayConfigsFunction (copy), GetDayCellAppearanceFunction (copy), DAYSPERWEEK (copy), DateTimeUtilitiesModule (copy), TextModule (copy), MemoResult (copy), ViewModule (copy)
		local UseRefResult = nil
		local UseMemoResult = nil
		local CResult = ReactCompilerRuntimeModule.c(3)
		local None = UseTokensModule().Padding.None
		UseRefResult = ReactModule.useRef(nil)
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult (ref), Frame (copy)
			local Current = UseRefResult.current
			local OnHoverLeave = Frame.onHoverLeave
			
			if Current == nil or OnHoverLeave == nil then return end
			local MouseLeaveConnection = Current.MouseLeave:Connect(OnHoverLeave)
			
			return function()
				-- upvalues: MouseLeaveConnection (copy)
				MouseLeaveConnection:Disconnect()
			end
		end, { Frame.onHoverLeave })
		UseMemoResult = ReactModule.useMemo(function()
			-- upvalues: BuildCalendarDayConfigsFunction (upval), Frame (copy)
			return BuildCalendarDayConfigsFunction(Frame.currViewDate)
		end, { Frame.currViewDate })
		local UseMemoResult1 = ReactModule.useMemo(function()
			-- upvalues: UseMemoResult (ref), GetDayCellAppearanceFunction (upval), Frame (copy)
			local t = {}
			
			for _, value in UseMemoResult do
				t[`{value.keyPrefix}-{value.day}`] = GetDayCellAppearanceFunction(DateTime.fromLocalTime(value.year, value.month, value.day), Frame.localSelectedDateTimes, Frame.highlightDates, Frame.isDateRange, Frame.selectableDateRange)
			end
			return t
		end, {
			UseMemoResult,
			Frame.highlightDates,
			Frame.isDateRange,
			Frame.localSelectedDateTimes,
			Frame.selectableDateRange
		})
		local _UDim2 = UDim2.fromOffset(None, None)
		local _UDim2_1 = UDim2.fromOffset(Frame.scaledCalendarWidth / DAYSPERWEEK, Frame.scaledCalendarWidth / DAYSPERWEEK)
		local CResultEntry = CResult[3]
		
		if CResult[1] ~= _UDim2 or CResult[2] ~= _UDim2_1 then
			CResultEntry = ReactCompilerRuntimeModule.jsx("UIGridLayout", {
				key = "layout",
				CellPadding = _UDim2,
				CellSize = _UDim2_1,
				FillDirection = Enum.FillDirection.Horizontal,
				FillDirectionMaxCells = DAYSPERWEEK,
				HorizontalAlignment = Enum.HorizontalAlignment.Left,
				SortOrder = Enum.SortOrder.LayoutOrder,
				VerticalAlignment = Enum.VerticalAlignment.Center
			})
			CResult[1] = _UDim2
			CResult[2] = _UDim2_1
			CResult[3] = CResultEntry
		end
		local JsxResults = { CResultEntry }
		local LayoutOrder = 1
		
		for _, weekday in DateTimeUtilitiesModule.weekdays do
			table.insert(JsxResults, ReactCompilerRuntimeModule.jsx(TextModule, {
				tag = "text-body-small text-align-x-center text-align-y-center",
				key = weekday,
				LayoutOrder = LayoutOrder,
				Text = weekday
			}))
			LayoutOrder += 1
		end
		for _, Frame1 in UseMemoResult do
			local Text = (("" .. tostring(Frame1.keyPrefix)) .. "-") .. tostring(Frame1.day)
			local UseMemoResultEntry = UseMemoResult1[Text]
			table.insert(JsxResults, ReactCompilerRuntimeModule.jsx(MemoResult, {
				key = Text,
				applyEmphasis = Frame1.applyEmphasis,
				bandPosition = UseMemoResultEntry.bandPosition,
				bandRadiusTag = UseMemoResultEntry.bandRadiusTag,
				bandSize = UseMemoResultEntry.bandSize,
				day = Frame1.day,
				handleDateActivated = Frame.handleDateActivated,
				isHighlighted = UseMemoResultEntry.isHighlighted,
				isSelectable = UseMemoResultEntry.isSelectable,
				isSelected = UseMemoResultEntry.isSelected,
				LayoutOrder = Frame1.LayoutOrder,
				month = Frame1.month,
				onHoverEnter = Frame.onHoverEnter,
				testId = (((("" .. tostring(Frame.testId)) .. "--") .. tostring(Frame1.keyPrefix)) .. "-calendar-day-") .. tostring(Frame1.day),
				year = Frame1.year
			}))
		end
		return ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = "size-full-0 auto-y",
			LayoutOrder = Frame.LayoutOrder,
			ref = UseRefResult,
			Size = Frame.Size,
			testId = ("" .. tostring(Frame.testId)) .. "--weekAndDates"
		}, JsxResults)
	end
}