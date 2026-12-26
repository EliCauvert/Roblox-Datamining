-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local CalendarGridDayLabelModule = require(script.Parent.CalendarGridDayLabel)
local DateTimeCalendarDayAppearanceUtilitiesModule = require(script.Parent.Parent.Utilities.DateTimeCalendarDayAppearanceUtilities)
local DateTimeUtilitiesModule = require(script.Parent.Parent.DateTimeUtilities)
local ViewModule = require(Foundation.Components.View)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)

return function(Frame)
	-- upvalues: UseTokensModule (copy), DateTimeUtilitiesModule (copy), DateTimeCalendarDayAppearanceUtilitiesModule (copy), ReactModule (copy), ViewModule (copy), CalendarGridDayLabelModule (copy)
	local UseTokensModuleResult = UseTokensModule()
	local _DateTime = DateTime.fromLocalTime(Frame.year, Frame.month, Frame.day)
	local SelectedDates = Frame.selectedDates or {}
	local LocalTimes = {}
	
	for _, SelectedDate in SelectedDates do
		table.insert(LocalTimes, DateTimeUtilitiesModule.toLocalTime(SelectedDate))
	end
	local ResolveHighlightDatesResult = DateTimeCalendarDayAppearanceUtilitiesModule.resolveHighlightDates(SelectedDates, Frame.hoveredDate)
	local IsDaySelectable = DateTimeCalendarDayAppearanceUtilitiesModule.isDaySelectable(_DateTime, Frame.selectableDateRange)
	local IsDaySelected = DateTimeCalendarDayAppearanceUtilitiesModule.isDaySelected(_DateTime, LocalTimes, true)
	local IsDayHighlighted = DateTimeCalendarDayAppearanceUtilitiesModule.isDayHighlighted(_DateTime, ResolveHighlightDatesResult, true)
	local RangeBand, RangeBand2, RangeBand3 = DateTimeCalendarDayAppearanceUtilitiesModule.getRangeBand(_DateTime, ResolveHighlightDatesResult, true, IsDaySelected)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Frame (copy), _DateTime (copy)
		return if Frame.onHoverEnter == nil then nil else function()
			-- upvalues: Frame (upval), _DateTime (upval)
			Frame.onHoverEnter(_DateTime)
		end
	end, { Frame.onHoverEnter, _DateTime })
	local NoIsDaySelected: boolean = IsDayHighlighted and not IsDaySelected
	local IsNotRangeBandMatch: boolean = RangeBand3 ~= nil and RangeBand3 ~= ""
	
	return ReactModule.createElement(ViewModule, {
		LayoutOrder = Frame.LayoutOrder,
		Size = UDim2.fromOffset(Frame.cellSize, Frame.cellSize)
	}, {
		RangeFill = if NoIsDaySelected then ReactModule.createElement(ViewModule, {
			ZIndex = 0,
			backgroundStyle = UseTokensModuleResult.Color.ActionStandard.Background,
			tag = { ["size-full"] = true, [RangeBand3] = IsNotRangeBandMatch }
		}) else nil,
		Day = ReactModule.createElement(CalendarGridDayLabelModule, {
			highlight = false,
			LayoutOrder = 1,
			bandPosition = if IsDaySelected then RangeBand else nil,
			bandRadiusTag = if IsDaySelected then RangeBand3 else nil,
			bandSize = if IsDaySelected then RangeBand2 else nil,
			emphasizeText = IsDaySelectable and not IsDaySelected,
			isSelectable = IsDaySelectable,
			isSelected = IsDaySelected,
			label = tostring(Frame.day),
			onActivated = function()
				-- upvalues: Frame (copy), _DateTime (copy)
				Frame.onDayActivated(_DateTime)
			end,
			onHoverEnter = UseMemoResult,
			testId = `{Frame.testId}--day-{Frame.year}-{Frame.month}-{Frame.day}`
		})
	})
end