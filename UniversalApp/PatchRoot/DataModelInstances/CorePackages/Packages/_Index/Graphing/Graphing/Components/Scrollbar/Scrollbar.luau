-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 9.7ms ]]

local Graphing = script:FindFirstAncestor("Graphing")
local ReactModule = require(Graphing.Parent.React)
local CanvasContextModule = require(Graphing.CanvasContext)
local ScrollbarButtonModule = require(Graphing.Components.ScrollbarButton)
local StyleUtilModule = require(Graphing.Util.StyleUtil)
local TypesModule = require(Graphing.Types)
local UseViewportBindingFunction = require(Graphing.Util.useViewportBinding).useViewportBinding

local function getDim(Min, Axis) --[[ Line: 43 | Recovered 12 calls inlined by the compiler ]]
	-- upvalues: TypesModule (copy)
	return if Axis == TypesModule.AXIS_X then Min.X else Min.Y
end

local function makeUDim2(XScale, XOffset, Axis): UDim2 --[[ Line: 47 | Recovered 8 calls inlined by the compiler ]]
	-- upvalues: TypesModule (copy)
	return if Axis == TypesModule.AXIS_X then UDim2.new(XScale, XOffset) else UDim2.new(XOffset, XScale)
end

function Scrollbar(p1)
	-- upvalues: StyleUtilModule (copy), ReactModule (copy), CanvasContextModule (copy), UseViewportBindingFunction (copy), TypesModule (copy), ScrollbarButtonModule (copy), makeUDim2 (copy), getDim (copy)
	local Distance = p1.Distance or StyleUtilModule.SCROLLBAR_DISTANCE
	local Size = p1.Size or StyleUtilModule.SCROLLBAR_SIZE
	local ScrollButtonSize = p1.ScrollButtonSize or StyleUtilModule.SCROLLBAR_SCROLL_BUTTON_SIZE
	local ZoomButtonSize = p1.ZoomButtonSize or StyleUtilModule.SCROLLBAR_ZOOM_BUTTON_SIZE
	local UseContextResult = ReactModule.useContext(CanvasContextModule)
	local UseViewportBindingResult = UseViewportBindingFunction(function(p2)
		-- upvalues: p1 (copy), TypesModule (upval), getDim (upval), makeUDim2 (upval)
		local PlotToGraphX = if p1.Axis == TypesModule.AXIS_X then p2.plotToGraphX else p2.plotToGraphY
		local ViewportRect = p2.getViewportRect()
		local Min = ViewportRect.Min
		local Scale = PlotToGraphX(getDim(Min, p1.Axis))
		local Max = ViewportRect.Max
		local PlotToGraphXResult = PlotToGraphX(getDim(Max, p1.Axis))
		local _UDim = UDim.new(Scale, 0)
		local _UDim1 = UDim.new(0, 0)
		local MakeUDimResult: UDim2 = makeUDim2(_UDim, _UDim1, p1.Axis)
		local _UDim2 = UDim.new(PlotToGraphXResult - Scale)
		local _UDim21 = UDim.new(1, 0)
		
		return {
			position = MakeUDimResult,
			size = makeUDim2(_UDim2, _UDim21, p1.Axis)
		}
	end, { p1.Axis })
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: p1 (copy), TypesModule (upval), UseContextResult (copy), getDim (upval)
		if p1.OnViewChanged then
			local PlotToGraphX = if p1.Axis == TypesModule.AXIS_X then UseContextResult.plotToGraphX else UseContextResult.plotToGraphY
			local GraphToPlotX = if p1.Axis == TypesModule.AXIS_X then UseContextResult.graphToPlotX else UseContextResult.graphToPlotY
			local ViewportRect = UseContextResult.getViewportRect()
			local Min = ViewportRect.Min
			local PlotToGraphXResult = PlotToGraphX(getDim(Min, p1.Axis))
			local Max = ViewportRect.Max
			local PlotToGraphXResult1 = PlotToGraphX(getDim(Max, p1.Axis))
			local PlotToGraphXResult2 = if p1.ExpandedBounds then PlotToGraphX(p1.ExpandedBounds.Min) else 0
			local PlotToGraphXResult3 = if p1.ExpandedBounds then PlotToGraphX(p1.ExpandedBounds.Max) else 1
			local NewPlotToGraphXResult = PlotToGraphXResult + p2
			local NewPlotToGraphXResult1 = PlotToGraphXResult1 + p2
			local A = 0
			local Smallest = math.min(NewPlotToGraphXResult, NewPlotToGraphXResult1)
			local Largest = math.max(NewPlotToGraphXResult, NewPlotToGraphXResult1)
			
			if Smallest < PlotToGraphXResult2 then
				A = PlotToGraphXResult2 - Smallest
			elseif PlotToGraphXResult3 < Largest then
				A = PlotToGraphXResult3 - Largest
			end
			local NewNewPlotToGraphXResult = NewPlotToGraphXResult1 + A
			local GraphToPlotXResult = GraphToPlotX(NewPlotToGraphXResult + A)
			p1.OnViewChanged(GraphToPlotXResult, (GraphToPlotX(NewNewPlotToGraphXResult)))
		end
	end, { p1.OnViewChanged, p1.Axis, p1.ExpandedBounds })
	local UseResult1 = ReactModule.useCallback(function(p2)
		-- upvalues: p1 (copy), TypesModule (upval), UseContextResult (copy), UseResult (copy), getDim (upval)
		local PlotToGraphX = if p1.Axis == TypesModule.AXIS_X then UseContextResult.plotToGraphX else UseContextResult.plotToGraphY
		local Min = UseContextResult.getViewportRect().Min
		local PlotToGraphXResult = PlotToGraphX(getDim(Min, p1.Axis))
		local PlotToViewResult = UseContextResult.plotToView(p2)
		UseResult(getDim(PlotToViewResult, p1.Axis) - PlotToGraphXResult)
	end, { UseResult, p1.Axis })
	local UseResult2 = ReactModule.useCallback(function(p2)
		-- upvalues: p1 (copy), UseContextResult (copy), TypesModule (upval), getDim (upval)
		if p1.OnViewChanged then
			local GraphToPlotResult = UseContextResult.graphToPlot((UseContextResult.plotToView(p2)))
			local Min = UseContextResult.getGraphRect().Min
			local Dim = getDim(Min, p1.Axis)
			local Max = UseContextResult.getViewportRect().Max
			local Dim1 = getDim(Max, p1.Axis)
			p1.OnViewChanged(math.max(math.min(getDim(GraphToPlotResult, p1.Axis), Dim1 - p1.MinZoom), Dim), Dim1)
		end
	end, { p1.OnViewChanged, p1.Axis, p1.MinZoom })
	local UseResult3 = ReactModule.useCallback(function(p2)
		-- upvalues: p1 (copy), UseContextResult (copy), TypesModule (upval), getDim (upval)
		if p1.OnViewChanged then
			local GraphToPlotResult = UseContextResult.graphToPlot((UseContextResult.plotToView(p2)))
			local Max = UseContextResult.getGraphRect().Max
			local Dim = getDim(Max, p1.Axis)
			local Min = UseContextResult.getViewportRect().Min
			local Dim1 = getDim(Min, p1.Axis)
			p1.OnViewChanged(Dim1, (math.min(math.max(getDim(GraphToPlotResult, p1.Axis), Dim1 + p1.MinZoom), Dim)))
		end
	end, { p1.OnViewChanged, p1.Axis, p1.MinZoom })
	local UseResult4 = ReactModule.useCallback(function()
		-- upvalues: UseResult (copy)
		UseResult(-0.04)
	end, { UseResult })
	local UseResult5 = ReactModule.useCallback(function()
		-- upvalues: UseResult (copy)
		UseResult(0.04)
	end, { UseResult })
	local _UDim = UDim.new(0, -ScrollButtonSize - ZoomButtonSize)
	local NewDistance = UDim.new(1, 0) + Distance
	local MakeUDimResult: UDim2 = makeUDim2(_UDim, NewDistance, p1.Axis)
	local _UDim1 = UDim.new(1, 0)
	local MakeUDimResult1: UDim2 = makeUDim2(_UDim1, Size, p1.Axis)
	local _UDim2 = UDim.new(0, (ScrollButtonSize + ZoomButtonSize) * 2)
	local _UDim11 = UDim.new(0, 0)
	local MakeUDimResult2: UDim2 = makeUDim2(_UDim2, _UDim11, p1.Axis)
	local _UDim3 = UDim.new(0, ScrollButtonSize)
	local _UDim21 = UDim.new(1, 0)
	local MakeUDimResult3: UDim2 = makeUDim2(_UDim3, _UDim21, p1.Axis)
	local _UDim4 = UDim.new(0, ZoomButtonSize)
	local _UDim31 = UDim.new(1, 0)
	local MakeUDimResult4: UDim2 = makeUDim2(_UDim4, _UDim31, p1.Axis)
	local Rotation: number = if p1.Axis == TypesModule.AXIS_X then 0 else 90
	local CreateElementFunction = ReactModule.createElement
	local Map = {
		Position = MakeUDimResult,
		Size = MakeUDimResult1 + MakeUDimResult2,
		BorderSizePixel = p1.OutlineThickness or StyleUtilModule.SCROLLBAR_OUTLINE_THICKNESS,
		BorderColor3 = p1.OutlineColor3 or StyleUtilModule.SCROLLBAR_OUTLINE_COLOR3,
		BackgroundColor3 = p1.Color3 or StyleUtilModule.SCROLLBAR_COLOR3,
		ZIndex = p1.ZIndex,
		[ReactModule.Tag] = "ScrollbarFrame"
	}
	local CreateElementFunction1 = ReactModule.createElement
	local _Vector2: Vector2 = if p1.Axis == TypesModule.AXIS_X then Vector2.new(1, 0) else Vector2.new(0, 1)
	local _UDim5 = UDim.new(1, 0)
	local _UDim41 = UDim.new(0, 0)
	
	return CreateElementFunction("Frame", Map, {
		MinScrollButton = ReactModule.createElement(ScrollbarButtonModule, {
			Position = UDim2.fromScale(0, 0),
			Rotation = Rotation,
			Size = MakeUDimResult3,
			Image = StyleUtilModule.SCROLLBAR_LEFT_SCROLL_BUTTON_IMAGE,
			OnClick = UseResult4
		}),
		MaxScrollButton = CreateElementFunction1(ScrollbarButtonModule, {
			AnchorPoint = _Vector2,
			Position = makeUDim2(_UDim5, _UDim41, p1.Axis),
			Rotation = Rotation,
			Size = MakeUDimResult3,
			Image = StyleUtilModule.SCROLLBAR_RIGHT_SCROLL_BUTTON_IMAGE,
			OnClick = UseResult5
		}),
		Inner = ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromScale(1, 1) - MakeUDimResult2
		}, {
			Body = ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Position = UseViewportBindingResult:map(function(p2)
					return p2.position
				end),
				Size = UseViewportBindingResult:map(function(p2)
					return p2.size
				end)
			}, {
				MainButton = ReactModule.createElement(ScrollbarButtonModule, {
					AnchorPoint = if p1.Axis == TypesModule.AXIS_X then Vector2.new(0, 0) else Vector2.new(0, 1),
					Position = if p1.Axis == TypesModule.AXIS_X then UDim2.fromScale(0, 0) else UDim2.fromScale(0, 1),
					Size = UDim2.fromScale(1, 1),
					OnMoved = UseResult1
				}),
				LeftButton = ReactModule.createElement(ScrollbarButtonModule, {
					AnchorPoint = if p1.Axis == TypesModule.AXIS_X then Vector2.new(1, 0) else Vector2.new(0, 0),
					Position = if p1.Axis == TypesModule.AXIS_X then UDim2.fromScale(0, 0) else UDim2.fromScale(0, 1),
					Rotation = Rotation,
					Size = MakeUDimResult4,
					Image = StyleUtilModule.SCROLLBAR_LEFT_ZOOM_BUTTON_IMAGE,
					OnMoved = UseResult2
				}),
				RightButton = ReactModule.createElement(ScrollbarButtonModule, {
					AnchorPoint = if p1.Axis == TypesModule.AXIS_X then Vector2.new(0, 0) else Vector2.new(0, 1),
					Position = if p1.Axis == TypesModule.AXIS_X then UDim2.fromScale(1, 0) else UDim2.fromScale(0, 0),
					Rotation = Rotation,
					Size = MakeUDimResult4,
					Image = StyleUtilModule.SCROLLBAR_RIGHT_ZOOM_BUTTON_IMAGE,
					OnMoved = UseResult3
				})
			})
		})
	})
end

return Scrollbar