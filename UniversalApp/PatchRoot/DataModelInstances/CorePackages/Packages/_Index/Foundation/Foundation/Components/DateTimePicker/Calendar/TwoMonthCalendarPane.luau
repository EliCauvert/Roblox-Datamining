local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local DateTimeUtilitiesModule = require(script.Parent.Parent.DateTimeUtilities)
local RangeCalendarDayCellModule = require(script.Parent.RangeCalendarDayCell)
local TextModule = require(Foundation.Components.Text)
local ViewModule = require(Foundation.Components.View)
local DAYSPERWEEK = require(script.Parent.Parent.Utilities.DateTimeCalendarConstants).DAYS_PER_WEEK
local BuildTwoMonthPaneCellConfigsFunction = require(script.Parent.Parent.Utilities.DateTimeCalendarDayConfigUtilities).buildTwoMonthPaneCellConfigs

local function EmptyCell(Frame: Frame)
	-- upvalues: ReactCompilerRuntimeModule (copy), EmptyCell (copy), ViewModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(3, EmptyCell)
	local _UDim2 = UDim2.fromOffset(Frame.cellSize, Frame.cellSize)
	local CgResultEntry = CgResult[3]
	
	if CgResult[1] ~= Frame.LayoutOrder or CgResult[2] ~= _UDim2 then
		CgResultEntry = ReactCompilerRuntimeModule.jsx(ViewModule, { LayoutOrder = Frame.LayoutOrder, Size = _UDim2 })
		CgResult[1] = Frame.LayoutOrder
		CgResult[2] = _UDim2
		CgResult[3] = CgResultEntry
	end
	return CgResultEntry
end

ReactCompilerRuntimeModule.am(EmptyCell, { "LayoutOrder", "cellSize" })

return function(Frame: Frame)
	-- upvalues: ReactCompilerRuntimeModule (copy), BuildTwoMonthPaneCellConfigsFunction (copy), ReactModule (copy), DAYSPERWEEK (copy), DateTimeUtilitiesModule (copy), TextModule (copy), EmptyCell (copy), RangeCalendarDayCellModule (copy), ViewModule (copy)
	local CResult = ReactCompilerRuntimeModule.c(2)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: BuildTwoMonthPaneCellConfigsFunction (upval), Frame (copy)
		return BuildTwoMonthPaneCellConfigsFunction(Frame.month, Frame.year)
	end, { Frame.month, Frame.year })
	local _UDim2 = UDim2.fromOffset(Frame.cellSize, Frame.cellSize)
	local CResultEntry = CResult[2]
	
	if CResult[1] ~= _UDim2 then
		CResultEntry = ReactCompilerRuntimeModule.jsx("UIGridLayout", {
			key = "layout",
			CellPadding = UDim2.fromOffset(0, 0),
			CellSize = _UDim2,
			FillDirection = Enum.FillDirection.Horizontal,
			FillDirectionMaxCells = DAYSPERWEEK,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			SortOrder = Enum.SortOrder.LayoutOrder,
			VerticalAlignment = Enum.VerticalAlignment.Center
		})
		CResult[1] = _UDim2
		CResult[2] = CResultEntry
	end
	local JsxResults = { CResultEntry }
	local LayoutOrder = 1
	
	for _, weekday in DateTimeUtilitiesModule.weekdays do
		table.insert(JsxResults, ReactCompilerRuntimeModule.jsx(TextModule, {
			tag = "text-body-small text-align-x-center text-align-y-center",
			key = "weekday-" .. tostring(weekday),
			LayoutOrder = LayoutOrder,
			Text = weekday
		}))
		LayoutOrder += 1
	end
	for _, Frame1 in UseMemoResult do
		if Frame1.day == nil then
			table.insert(JsxResults, ReactCompilerRuntimeModule.jsx(EmptyCell, {
				key = Frame1.key,
				cellSize = Frame.cellSize,
				LayoutOrder = Frame1.LayoutOrder
			}))
		else
			table.insert(JsxResults, ReactCompilerRuntimeModule.jsx(RangeCalendarDayCellModule, {
				key = Frame1.key,
				cellSize = Frame.cellSize,
				day = Frame1.day,
				hoveredDate = Frame.hoveredDate,
				LayoutOrder = Frame1.LayoutOrder,
				month = Frame1.month,
				onDayActivated = Frame.onDayActivated,
				onHoverEnter = Frame.onHoverEnter,
				selectableDateRange = Frame.selectableDateRange,
				selectedDates = Frame.selectedDates,
				testId = Frame.testId,
				year = Frame1.year
			}))
		end
	end
	return ReactCompilerRuntimeModule.jsx(ViewModule, {
		tag = "auto-y",
		LayoutOrder = Frame.LayoutOrder,
		Size = UDim2.fromOffset(Frame.paneWidth, 0),
		testId = (("" .. tostring(Frame.testId)) .. "--pane-") .. tostring(Frame.LayoutOrder)
	}, JsxResults)
end