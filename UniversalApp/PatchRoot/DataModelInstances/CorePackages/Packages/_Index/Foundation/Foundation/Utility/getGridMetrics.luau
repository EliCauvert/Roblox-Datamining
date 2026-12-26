-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local _ = require(Foundation.Enums.Breakpoint)
local DashModule = require(Parent.Dash)
local _ = require(Foundation.Providers.Responsive.ResponsiveContext)
local _ = require(Foundation.Components.Types)

local function getColumnMetrics(p1, p2, Value)
	local Column: number = p1.grid.columns[p2]
	local ClampedValue: number = Column
	
	if Value then
		if type(Value) == "table" then
			Value = Value[p1.breakpoint.shortNames[p2]] or Column
		end
		ClampedValue = math.clamp(Value, 0, Column)
	end
	return {
		colCount = ClampedValue,
		gutterCount = math.max(0, ClampedValue - 1)
	}
end

return function(p1, p2, p3, p4)
	-- upvalues: getColumnMetrics (copy), DashModule (copy)
	local ColumnMetrics = getColumnMetrics(p1, p2)
	local ColumnMetrics1 = if p4 then getColumnMetrics(p1, p2, p4) else ColumnMetrics
	local Grid = p1.grid
	local Gap = Grid.gaps[p2]
	local Gutter = Grid.gutters[p2]
	local Margin: number = Grid.margins[p2]
	local Largest = math.max(0, p3 - Margin * 2)
	local ScaledGutterCount = ColumnMetrics.gutterCount * Gutter
	local ScaledGutterCount1 = ColumnMetrics1.gutterCount * Gutter
	local Largest1 = math.max(0, (Largest - ScaledGutterCount) / ColumnMetrics.colCount)
	local FlooredLargest1: number = if ScaledGutterCount < Largest then math.floor(Largest1 * ColumnMetrics1.colCount + ScaledGutterCount1) else 0
	
	return DashModule.assign({
		full = DashModule.assign(ColumnMetrics, { margin = Margin }),
		margin = Margin,
		colWidth = Largest1,
		gapHeight = Gap,
		gutterWidth = Gutter,
		gridWidth = Largest,
		cellSize = UDim2.fromOffset(FlooredLargest1, 0),
		cellWidth = FlooredLargest1
	}, ColumnMetrics1)
end