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

local function _(Amounts)
	local List = {}
	local Total = 0
	
	for _, amount in ipairs(Amounts) do
		table.insert(List, Total)
		Total += amount
	end
	return List
end

local function verticalLines(p1, YOffset)
	-- upvalues: LineWidth (copy), RoactModule (copy), LineColor (copy)
	local Frames = {}
	local _UDim2: UDim2 = if YOffset == nil then UDim2.new(0, LineWidth, 1, 0) else UDim2.fromOffset(LineWidth, YOffset)
	for i = 2, #p1 do
		Frames[string.format("VerticalLine_%d", i)] = RoactModule.createElement("Frame", {
			BorderSizePixel = 0,
			Size = _UDim2,
			Position = UDim2.fromScale(p1[i], 0),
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

return function(p2)
	-- upvalues: RoactModule (copy), verticalLines (copy), HeaderFrameHeight (copy), HeaderButtonModule (copy), CellPadding (copy), horizontalLine (copy), LineWidth (copy), InputDebugConstantsModule (copy), EntryFrameHeight (copy), CellLabelModule (copy)
	local Headers = p2.headers
	local CellWidths = p2.cellWidths
	local Rows = p2.rows
	local List = {}
	local Total = 0
	
	for _, cellWidth in ipairs(CellWidths) do
		table.insert(List, Total)
		Total += cellWidth
	end
	local config = {
		Layout = RoactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			SortOrder = Enum.SortOrder.LayoutOrder
		})
	}
	local VerticalLinesResult = verticalLines(List, HeaderFrameHeight)
	
	for i, header in ipairs(Headers) do
		VerticalLinesResult[header] = RoactModule.createElement(HeaderButtonModule, {
			text = header,
			size = UDim2.new(CellWidths[i], -CellPadding, 0, HeaderFrameHeight),
			pos = UDim2.new(List[i], CellPadding, 0, 0)
		})
	end
	VerticalLinesResult.upperHorizontalLine = horizontalLine(0, 0)
	VerticalLinesResult.lowerHorizontalLine = horizontalLine(1, -LineWidth)
	config.Header = RoactModule.createElement("Frame", {
		BackgroundTransparency = 0,
		BorderSizePixel = 0,
		LayoutOrder = 1,
		Size = UDim2.new(1, 0, 0, HeaderFrameHeight),
		BackgroundColor3 = InputDebugConstantsModule.TableHeaderColor
	}, VerticalLinesResult)
	
	if #Rows == 0 then
		config.Empty = RoactModule.createElement("Frame", {
			BackgroundTransparency = 0,
			BorderSizePixel = 0,
			LayoutOrder = 2,
			Size = UDim2.new(1, 0, 0, EntryFrameHeight),
			BackgroundColor3 = InputDebugConstantsModule.RowColor
		}, {
			Label = RoactModule.createElement(CellLabelModule, {
				text = p2.emptyText or "None",
				size = UDim2.new(1, -CellPadding, 1, 0),
				pos = UDim2.fromOffset(CellPadding, 0)
			})
		})
	else
		for i1, row in ipairs(Rows) do
			local VerticalLinesResult1 = verticalLines(List)
			
			for i2, Text in ipairs(row) do
				VerticalLinesResult1[string.format("Cell_%d", i2)] = RoactModule.createElement(CellLabelModule, {
					text = Text,
					size = UDim2.new(CellWidths[i2], -CellPadding, 0, EntryFrameHeight),
					pos = UDim2.new(List[i2], CellPadding, 0, 0),
					automaticSize = Enum.AutomaticSize.Y
				})
			end
			VerticalLinesResult1.lowerHorizontalLine = horizontalLine(1, -LineWidth)
			config[string.format("Row_%d", i1)] = RoactModule.createElement("Frame", {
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
		LayoutOrder = p2.layoutOrder
	}, config)
end