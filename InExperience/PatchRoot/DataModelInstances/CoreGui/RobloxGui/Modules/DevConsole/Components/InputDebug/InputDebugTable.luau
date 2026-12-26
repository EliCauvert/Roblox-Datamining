-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.7ms ]]

local CorePackages = game:GetService("CorePackages")
local _ = require(CorePackages.Packages.React)
local RoactModule = require(CorePackages.Packages.Roact)
local Parent = script.Parent.Parent
local CellLabelModule = require(Parent.CellLabel)
local HeaderButtonModule = require(Parent.HeaderButton)
local InputDebugConstantsModule = require(script.Parent.InputDebugConstants)
local LineWidth = require(script.Parent.Parent.Parent.Constants).GeneralFormatting.LineWidth
local LineColor = InputDebugConstantsModule.LineColor
local CellPadding = InputDebugConstantsModule.CellPadding
local HeaderFrameHeight = InputDebugConstantsModule.HeaderFrameHeight
local EntryFrameHeight = InputDebugConstantsModule.EntryFrameHeight

local function columnOffsets(List)
	local Totals = {}
	local Total = 0
	
	for _, Value in ipairs(List) do
		table.insert(Totals, Total)
		Total += Value
	end
	return Totals
end

local function verticalLines(Totals, YOffset)
	-- upvalues: LineWidth (copy), RoactModule (copy), LineColor (copy)
	local Frames = {}
	local _UDim2: UDim2 = if YOffset == nil then UDim2.new(0, LineWidth, 1, 0) else UDim2.fromOffset(LineWidth, YOffset)
	for i = 2, #Totals do
		Frames[string.format("VerticalLine_%d", i)] = RoactModule.createElement("Frame", {
			BorderSizePixel = 0,
			Size = _UDim2,
			Position = UDim2.fromScale(Totals[i], 0),
			BackgroundColor3 = LineColor
		})
	end
	return Frames
end

local function horizontalLine(YScale, YOffset)
	-- upvalues: RoactModule (copy), LineWidth (copy), LineColor (copy)
	return RoactModule.createElement("Frame", {
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, LineWidth),
		Position = UDim2.new(0, 0, YScale, YOffset),
		BackgroundColor3 = LineColor
	})
end

return function(p1)
	-- upvalues: RoactModule (copy), verticalLines (copy), HeaderFrameHeight (copy), HeaderButtonModule (copy), CellPadding (copy), horizontalLine (copy), LineWidth (copy), InputDebugConstantsModule (copy), EntryFrameHeight (copy), CellLabelModule (copy)
	local Headers = p1.headers
	local CellWidths = p1.cellWidths
	local Rows = p1.rows
	local Totals = {}
	local Total = 0
	
	for _, CellWidth in ipairs(CellWidths) do
		table.insert(Totals, Total)
		Total += CellWidth
	end
	local Data = {
		Layout = RoactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			SortOrder = Enum.SortOrder.LayoutOrder
		})
	}
	local VerticalLinesResult = verticalLines(Totals, HeaderFrameHeight)
	
	for i, Header in ipairs(Headers) do
		VerticalLinesResult[Header] = RoactModule.createElement(HeaderButtonModule, {
			text = Header,
			size = UDim2.new(CellWidths[i], -CellPadding, 0, HeaderFrameHeight),
			pos = UDim2.new(Totals[i], CellPadding, 0, 0)
		})
	end
	VerticalLinesResult.upperHorizontalLine = horizontalLine(0, 0)
	VerticalLinesResult.lowerHorizontalLine = horizontalLine(1, -LineWidth)
	Data.Header = RoactModule.createElement("Frame", {
		BackgroundTransparency = 0,
		BorderSizePixel = 0,
		LayoutOrder = 1,
		Size = UDim2.new(1, 0, 0, HeaderFrameHeight),
		BackgroundColor3 = InputDebugConstantsModule.TableHeaderColor
	}, VerticalLinesResult)
	
	if #Rows == 0 then
		Data.Empty = RoactModule.createElement("Frame", {
			BackgroundTransparency = 0,
			BorderSizePixel = 0,
			LayoutOrder = 2,
			Size = UDim2.new(1, 0, 0, EntryFrameHeight),
			BackgroundColor3 = InputDebugConstantsModule.RowColor
		}, {
			Label = RoactModule.createElement(CellLabelModule, {
				text = p1.emptyText or "None",
				size = UDim2.new(1, -CellPadding, 1, 0),
				pos = UDim2.fromOffset(CellPadding, 0)
			})
		})
	else
		for i1, Row in ipairs(Rows) do
			local VerticalLinesResult1 = verticalLines(Totals)
			
			for i2, Text in ipairs(Row) do
				VerticalLinesResult1[string.format("Cell_%d", i2)] = RoactModule.createElement(CellLabelModule, {
					text = Text,
					size = UDim2.new(CellWidths[i2], -CellPadding, 0, EntryFrameHeight),
					pos = UDim2.new(Totals[i2], CellPadding, 0, 0),
					automaticSize = Enum.AutomaticSize.Y
				})
			end
			VerticalLinesResult1.lowerHorizontalLine = horizontalLine(1, -LineWidth)
			Data[string.format("Row_%d", i1)] = RoactModule.createElement("Frame", {
				BackgroundTransparency = 0,
				BorderSizePixel = 0,
				Size = UDim2.fromScale(1, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundColor3 = if i1 % 2 == 0 then InputDebugConstantsModule.AltRowColor else InputDebugConstantsModule.RowColor,
				LayoutOrder = i1 + 1
			}, VerticalLinesResult1)
		end
	end
	return RoactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = p1.layoutOrder
	}, Data)
end