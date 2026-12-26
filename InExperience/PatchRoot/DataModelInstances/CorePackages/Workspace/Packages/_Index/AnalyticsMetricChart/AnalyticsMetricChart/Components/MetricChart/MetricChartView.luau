-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 9.3ms ]]

local Parent = script:FindFirstAncestor("AnalyticsMetricChart").Parent
local FoundationModule = require(Parent.Foundation)
local GraphingModule = require(Parent.Graphing)
local ReactModule = require(Parent.React)
local StyleModule = require(Parent.Style)
local Canvas = GraphingModule.Canvas
local Curve = GraphingModule.Curve
local GridLine = GraphingModule.GridLine
local InputDetector = GraphingModule.InputDetector
local Point = GraphingModule.Point
local Icon = FoundationModule.Icon
local Text = FoundationModule.Text
local View = FoundationModule.View
local IconName = FoundationModule.Enums.IconName
local IconSize = FoundationModule.Enums.IconSize
local IconVariant = FoundationModule.Enums.IconVariant
local PlotHeight: number = require(script.Parent.chartLayout).PLOT_HEIGHT
local PlotHeightDelta = PlotHeight - 28
local YOffset = PlotHeightDelta + -1

local function renderTooltip(Position, Tooltip, Colors, TestId, Name, OnAbsoluteSizeChanged)
	-- upvalues: ReactModule (copy), View (copy), Text (copy), Icon (copy), IconSize (copy)
	return ReactModule.createElement(View, {
		ZIndex = 30,
		tag = "row align-y-center gap-large anchor-top-center auto-x padding-x-xsmall radius-small",
		Size = UDim2.fromOffset(0, 30),
		Position = Position,
		backgroundStyle = Colors.tooltipBackground,
		onAbsoluteSizeChanged = OnAbsoluteSizeChanged,
		testId = `{TestId}.Tooltip`
	}, {
		Date = ReactModule.createElement(Text, {
			LayoutOrder = 1,
			tag = "auto-xy text-caption-medium content-inverse-default",
			Text = Tooltip.date,
			testId = `{TestId}.TooltipDate`
		}),
		ValueGroup = ReactModule.createElement(View, {
			LayoutOrder = 2,
			tag = "row align-y-center gap-xsmall auto-xy"
		}, {
			Icon = if Name == nil then nil else ReactModule.createElement(Icon, {
				LayoutOrder = 1,
				name = Name,
				size = IconSize.XSmall,
				style = Colors.tooltipContent,
				testId = `{TestId}.TooltipIcon`
			}),
			Value = ReactModule.createElement(Text, {
				LayoutOrder = 2,
				tag = "auto-xy text-caption-medium content-inverse-emphasis",
				Text = Tooltip.valueText,
				testId = `{TestId}.TooltipValue`
			})
		})
	})
end

local function renderTitleBlock(p1, p2)
	-- upvalues: ReactModule (copy), Text (copy)
	return ReactModule.createElement(Text, {
		LayoutOrder = 1,
		tag = "size-full-0 auto-y text-title-medium text-align-x-left text-truncate-end content-default",
		Text = p1.title,
		testId = `{p2}.Title`
	})
end

local function renderSummary(p1, p2)
	-- upvalues: ReactModule (copy), Text (copy)
	return ReactModule.createElement(Text, {
		LayoutOrder = 2,
		tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
		Text = p1.summary,
		testId = `{p2}.Summary`
	})
end

local function renderValueRow(p1, TestId)
	-- upvalues: ReactModule (copy), View (copy), Icon (copy), IconSize (copy), Text (copy), IconName (copy), IconVariant (copy)
	local Colors = p1.colors
	
	return ReactModule.createElement(View, {
		LayoutOrder = 1,
		tag = "row align-y-center gap-small size-full-0 auto-y"
	}, {
		Stat = ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = "row align-y-center gap-xsmall auto-xy"
		}, {
			Icon = if p1.icon == nil then nil else ReactModule.createElement(Icon, {
				LayoutOrder = 1,
				name = p1.icon,
				size = IconSize.Medium,
				style = Colors.emphasis,
				testId = `{TestId}.Icon`
			}),
			Value = ReactModule.createElement(Text, {
				LayoutOrder = 2,
				tag = "auto-xy text-heading-large content-emphasis",
				Text = p1.valueText,
				testId = `{TestId}.Value`
			})
		}),
		Delta = if p1.deltaText == nil then nil else ReactModule.createElement(View, {
			LayoutOrder = 2,
			tag = {
				["row align-y-center gap-xxsmall auto-xy padding-y-xxsmall padding-left-xsmall padding-right-small radius-small"] = true,
				["bg-shift-200"] = not p1.isDeltaPositive
			},
			backgroundStyle = if p1.isDeltaPositive then Colors.positiveBackground else nil,
			testId = `{TestId}.Delta`
		}, {
			Arrow = ReactModule.createElement(Icon, {
				LayoutOrder = 1,
				name = if p1.isDeltaPositive then IconName.ArrowWideShortUp else IconName.ArrowWideShortDown,
				size = IconSize.XSmall,
				variant = IconVariant.Filled,
				style = if p1.isDeltaPositive then Colors.positive else Colors.muted
			}),
			Value = ReactModule.createElement(Text, {
				LayoutOrder = 2,
				tag = "auto-xy text-caption-medium content-default",
				Text = p1.deltaText
			})
		})
	})
end

local function measureGutter(YTicks, LabelFontSize, LabelFont): number
	-- upvalues: StyleModule (copy)
	local Value = 0
	
	for _, YTick in YTicks do
		Value = math.max(Value, StyleModule.GetTextSize(YTick.label, LabelFontSize, LabelFont, Vector2.new(1000, 100), { addTemporaryPadding = false }).X)
	end
	return (math.max(60, math.ceil(Value) + 2 + 12))
end

local function renderYAxisLabels(p1)
	-- upvalues: PlotHeight (copy), ReactModule (copy), Text (copy)
	local AxisLabel = p1.colors.axisLabel
	local PlotHeightDelta = PlotHeight - 12 - 28
	local Largest = math.max(p1.maxY - p1.minY, 0.000001)
	local Elements = {}
	
	for _, YTick in p1.yTicks do
		Elements[`YLabel_{YTick.position}`] = ReactModule.createElement(Text, {
			tag = "anchor-center-left auto-xy text-body-small",
			ZIndex = 4,
			Position = UDim2.new(0, 2, 0, 12 + (p1.maxY - YTick.position) / Largest * PlotHeightDelta),
			Text = YTick.label,
			textStyle = AxisLabel,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Center
		})
	end
	return Elements
end

local function selectXAxisTicks(XAxisLabels, p2: number, p3, p4)
	-- upvalues: StyleModule (copy)
	local CountXAxisLabels = #XAxisLabels
	
	if CountXAxisLabels <= 2 or p2 <= 0 then
		return {}
	end
	local Largest = 0
	
	for _, XAxisLabel in XAxisLabels do
		Largest = math.max(Largest, StyleModule.GetTextSize(XAxisLabel, p3, p4, Vector2.new(1000, 100), { addTemporaryPadding = false }).X)
	end
	if p2 < Largest then
		return {}
	end
	local NewLargest = Largest + 24
	local A = p2 / (CountXAxisLabels - 1)
	local ClampedValues = nil
	local IsIMatch = nil
	
	for i = math.min(3, CountXAxisLabels - 2), 1, -1 do
		ClampedValues = {}
		local T = {}
		
		for i1 = 1, i do
			local ClampedValue = math.clamp(math.round(CountXAxisLabels * i1 / (i + 1)), 1, CountXAxisLabels - 2)
			
			if not T[ClampedValue] then
				T[ClampedValue] = true
				table.insert(ClampedValues, ClampedValue)
			end
		end
		IsIMatch = #ClampedValues == i
		for i2 = 2, #ClampedValues do
			if not ((ClampedValues[i2] - ClampedValues[i2 - 1]) * A < NewLargest) then
				continue
			end
			IsIMatch = false
			break
		end
		if not IsIMatch then
			continue
		end
		local List = {}
		
		for _, ClampedValue in ClampedValues do
			table.insert(List, {
				position = ClampedValue,
				label = XAxisLabels[ClampedValue + 1]
			})
		end
		return List
	end
	return {}
end

local function renderXAxisLabels(p5, Offset, p6, LabelFontSize, LabelFont)
	-- upvalues: selectXAxisTicks (copy), ReactModule (copy), Text (copy), PlotHeightDelta (copy)
	local AxisLabel = p5.colors.axisLabel
	local Largest = math.max(p5.maxX - p5.minX, 0.000001)
	local Elements = {}
	
	for _, Value in selectXAxisTicks(p5.xAxisLabels, p6, LabelFontSize, LabelFont) do
		Elements[`XLabel_{Value.position}`] = ReactModule.createElement(Text, {
			tag = "anchor-top-center auto-xy text-body-small",
			ZIndex = 4,
			Position = UDim2.new(0, Offset + (Value.position - p5.minX) / Largest * p6, 0, PlotHeightDelta + 4),
			Text = Value.label,
			textStyle = AxisLabel,
			TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Top
		})
	end
	return Elements
end

return function(p7)
	-- upvalues: ReactModule (copy), renderValueRow (copy), measureGutter (copy), Curve (copy), InputDetector (copy), GridLine (copy), renderYAxisLabels (copy), renderXAxisLabels (copy), Point (copy), YOffset (copy), renderTooltip (copy), Canvas (copy), View (copy), PlotHeight (copy), Text (copy)
	local TestId = p7.testId or "MetricChartView"
	local Colors = p7.colors
	local LabelFont = p7.labelFont
	local LabelFontSize = p7.labelFontSize
	local UseStateResult, UseStateResult2 = ReactModule.useState(0)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	local Data = {
		ValueRow = if p7.hideHeader then nil else renderValueRow(p7, TestId)
	}
	
	if p7.hasData then
		local MeasureGutterResult: number = measureGutter(p7.yTicks, LabelFontSize, LabelFont)
		local Points = {}
		
		for i, Point1 in p7.points do
			Points[i] = { Position = Point1 }
		end
		local Data1 = {
			Curve = ReactModule.createElement(Curve, {
				Thickness = 3,
				ZIndex = 3,
				Points = Points,
				Color3 = Colors.line.Color3,
				Tag = `data-testid={TestId}.Curve`
			}),
			Input = ReactModule.createElement(InputDetector, {
				TreatMouseAsAnchor = true,
				ZIndex = 20,
				OnHoverStart = p7.onHoverStart,
				OnHoverMoved = p7.onHoverMoved,
				OnHoverEnded = p7.onHoverEnded,
				OnPress = p7.onPress,
				OnDragStart = p7.onDragStart,
				OnDragMoved = p7.onDragMoved,
				OnDragEnded = p7.onDragEnded
			})
		}
		
		for _, YTick in p7.yTicks do
			Data1[`Grid_{YTick.position}`] = ReactModule.createElement(GridLine, {
				Orientation = "Horizontal",
				Thickness = 1,
				ZIndex = 1,
				Position = YTick.position,
				Color3 = Colors.grid.Color3,
				Transparency = Colors.grid.Transparency
			})
		end
		local RenderYAxisLabelsResult = renderYAxisLabels(p7)
		
		for i1, Value in renderXAxisLabels(p7, MeasureGutterResult, UseStateResult - MeasureGutterResult - 8, LabelFontSize, LabelFont) do
			RenderYAxisLabelsResult[i1] = Value
		end
		local ChildrenUnclipped = {}
		local Tooltip = nil
		local InspectedIndex: number = p7.inspectedIndex
		
		if InspectedIndex ~= nil and InspectedIndex >= 1 and InspectedIndex <= #p7.points then
			local Point2 = p7.points[InspectedIndex]
			ChildrenUnclipped.InspectionLine = ReactModule.createElement(GridLine, {
				Orientation = "Vertical",
				Transparency = 0,
				Thickness = 2,
				ZIndex = 5,
				Position = Point2.X,
				Color3 = Colors.emphasis.Color3
			})
			ChildrenUnclipped.InspectionPoint = ReactModule.createElement(Point, {
				OutlineThickness = 2,
				Size = 7,
				ZIndex = 6,
				Position = Point2,
				Color3 = Colors.line.Color3,
				OutlineColor3 = Colors.surface.Color3,
				Tag = `data-testid={TestId}.InspectionPoint`
			})
			
			if p7.tooltip ~= nil then
				local XRatio = (Point2.X - p7.minX) / math.max(p7.maxX - p7.minX, 0.000001)
				local UseStateResultDelta = UseStateResult - 8
				Tooltip = renderTooltip(UseBindingResult:map(function(A: number): UDim2
					-- upvalues: MeasureGutterResult (copy), XRatio (copy), UseStateResultDelta (copy), YOffset (upval)
					local NewMeasureGutterResult = MeasureGutterResult + XRatio * (UseStateResultDelta - MeasureGutterResult)
					local B = A / 2
					local NewMeasureGutterResult1 = MeasureGutterResult + B
					local UseStateResultDeltaDelta = UseStateResultDelta - B
					
					return UDim2.new(0, if NewMeasureGutterResult1 <= UseStateResultDeltaDelta then math.clamp(NewMeasureGutterResult, NewMeasureGutterResult1, UseStateResultDeltaDelta) else (MeasureGutterResult + UseStateResultDelta) / 2, 0, YOffset)
				end), p7.tooltip, Colors, TestId, p7.icon, function(Frame)
					-- upvalues: UseBindingResult2 (copy)
					UseBindingResult2(Frame.AbsoluteSize.X)
				end)
			end
		end
		RenderYAxisLabelsResult[`Canvas_{p7.plotKey}`] = ReactModule.createElement(Canvas, {
			CanvasBackgroundTransparency = 1,
			ViewportBackgroundTransparency = 1,
			GraphRect = Rect.new(p7.minX, p7.minY, p7.maxX, p7.maxY),
			ViewportPaddingLeft = UDim.new(0, MeasureGutterResult),
			ViewportPaddingRight = UDim.new(0, 8),
			ViewportPaddingTop = UDim.new(0, 12),
			ViewportPaddingBottom = UDim.new(0, 28),
			childrenUnclipped = ChildrenUnclipped
		}, Data1)
		RenderYAxisLabelsResult.Tooltip = Tooltip
		Data.Chart = ReactModule.createElement(View, {
			LayoutOrder = 2,
			tag = "clip",
			Size = UDim2.new(1, 0, 0, PlotHeight),
			testId = `{TestId}.Chart`,
			onAbsoluteSizeChanged = function(Frame)
				-- upvalues: UseStateResult2 (copy)
				UseStateResult2(Frame.AbsoluteSize.X)
			end
		}, RenderYAxisLabelsResult)
	end
	return ReactModule.createElement(View, {
		tag = "col gap-xsmall size-full-0 auto-y",
		LayoutOrder = p7.layoutOrder,
		testId = TestId
	}, {
		Header = if p7.hideHeader then nil else ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = "col gap-xxsmall size-full-0 auto-y"
		}, {
			Title = ReactModule.createElement(Text, {
				LayoutOrder = 1,
				tag = "size-full-0 auto-y text-title-medium text-align-x-left text-truncate-end content-default",
				Text = p7.title,
				testId = `{TestId}.Title`
			}),
			Summary = if p7.summary == nil then nil else ReactModule.createElement(Text, {
				LayoutOrder = 2,
				tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
				Text = p7.summary,
				testId = `{TestId}.Summary`
			})
		}),
		Slot = ReactModule.createElement(View, {
			LayoutOrder = 2,
			tag = "col gap-large size-full-0 auto-y"
		}, Data)
	})
end