-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.8ms ]]

local Graphing = script:FindFirstAncestor("Graphing")
local Parent = Graphing.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local CanvasContextModule = require(Graphing.CanvasContext)
local StyleUtilModule = require(Graphing.Util.StyleUtil)
local _ = require(Graphing.Types)
local UseViewportVisibilityFunction = require(Graphing.Util.useViewportBinding).useViewportVisibility
local MaxControlPoints = nil

local function getMaxPointsPerPath() --[[ Line: 41 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: MaxControlPoints (ref)
	if not MaxControlPoints then
		local Path2D = Instance.new("Path2D")
		MaxControlPoints = Path2D:GetMaxControlPoints()
		Path2D:Destroy()
	end
	assert(MaxControlPoints, "MAX_POINTS_PER_PATH was nil")
	
	return MaxControlPoints
end

local function curvePointsToControlPoints(UseContextResult, Points)
	local Path2DControlPoints = {}
	
	for _, Point in Points do
		local PlotToViewResult = UseContextResult.plotToView(Point.Position)
		local LeftTangent = if Point.LeftTangent then Point.LeftTangent else Vector2.new(0, 0)
		local RightTangent = if Point.RightTangent then Point.RightTangent else Vector2.new(0, 0)
		local PlotToViewResultDelta = UseContextResult.plotToView(Point.Position + LeftTangent) - PlotToViewResult
		local PlotToViewResultDelta1 = UseContextResult.plotToView(Point.Position + RightTangent) - PlotToViewResult
		table.insert(Path2DControlPoints, Path2DControlPoint.new(UDim2.fromScale(PlotToViewResult.X, PlotToViewResult.Y), UDim2.fromScale(PlotToViewResultDelta.X, PlotToViewResultDelta.Y), UDim2.fromScale(PlotToViewResultDelta1.X, PlotToViewResultDelta1.Y)))
	end
	return Path2DControlPoints
end

local function applyControlPoints(GetResult, p1, p2: number)
	local Total = 1
	
	for _, Child in GetResult:GetChildren() do
		local List = {}
		local CountP3 = #p1
		
		for i = Total, Total + p2 - 1 do
			if CountP3 < i then break end
			table.insert(List, p1[i])
		end
		Child:SetControlPoints(List)
		Total += p2 - 1
	end
end

function Curve(p3)
	-- upvalues: ReactModule (copy), CanvasContextModule (copy), MaxControlPoints (ref), SignalsModule (copy), curvePointsToControlPoints (copy), applyControlPoints (copy), UseViewportVisibilityFunction (copy), StyleUtilModule (copy), getMaxPointsPerPath (copy)
	local UseContextResult = ReactModule.useContext(CanvasContextModule)
	local MaxPointsPerPath: number = getMaxPointsPerPath()
	local UseRefResult = ReactModule.useRef(nil)
	
	if UseRefResult.current == nil then
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		UseRefResult.current = { get = Signal, set = Signal2 }
	end
	local Current = UseRefResult.current
	local PointCount = p3.PointCount or (p3.Points and #p3.Points or 0)
	ReactModule.useLayoutEffect(function()
		-- upvalues: p3 (copy), SignalsModule (upval), UseContextResult (copy), curvePointsToControlPoints (upval), Current (copy), applyControlPoints (upval), MaxPointsPerPath (copy)
		local Computed = nil
		
		if p3.ObservePoints then
			local ObservePointsFunction = p3.ObservePoints
			Computed = SignalsModule.createComputed(function(p4)
				-- upvalues: UseContextResult (upval), curvePointsToControlPoints (upval), ObservePointsFunction (copy)
				UseContextResult.viewportRectGetter(p4)
				
				return (curvePointsToControlPoints(UseContextResult, ObservePointsFunction(p4)))
			end)
		else
			local Points = p3.Points or {}
			Computed = SignalsModule.createComputed(function(p4)
				-- upvalues: UseContextResult (upval), curvePointsToControlPoints (upval), Points (copy)
				UseContextResult.viewportRectGetter(p4)
				
				return (curvePointsToControlPoints(UseContextResult, Points))
			end)
		end
		return SignalsModule.createEffect(function(p4)
			-- upvalues: Computed (ref), p3 (upval), Current (upval), applyControlPoints (upval), MaxPointsPerPath (upval)
			local ComputedResult = Computed(p4)
			local ObserveThicknessResult = if p3.ObserveThickness then p3.ObserveThickness(p4) else nil
			local GetResult = Current.get(p4)
			
			if GetResult then
				applyControlPoints(GetResult, ComputedResult, MaxPointsPerPath)
				
				if ObserveThicknessResult then
					for _, Child in GetResult:GetChildren() do
						Child.Thickness = ObserveThicknessResult
					end
				end
			end
		end)
	end, {
		UseContextResult,
		p3.ObservePoints,
		p3.Points,
		p3.ObserveThickness
	})
	
	if not UseViewportVisibilityFunction(function(p4)
		-- upvalues: p3 (copy)
		local Points = p3.Points
		
		if not Points or #Points == 0 then
			return true
		end
		local BestX = math.huge
		local BestY = math.huge
		local BestX1 = -math.huge
		local BestY1 = -math.huge
		
		for _, Point in Points do
			local NewPositions = { Point.Position }
			
			if Point.LeftTangent then
				table.insert(NewPositions, Point.Position + Point.LeftTangent)
			end
			if Point.RightTangent then
				table.insert(NewPositions, Point.Position + Point.RightTangent)
			end
			for _, NewPosition in NewPositions do
				if NewPosition.X < BestX then
					BestX = NewPosition.X
				end
				if NewPosition.Y < BestY then
					BestY = NewPosition.Y
				end
				if BestX1 < NewPosition.X then
					BestX1 = NewPosition.X
				end
				if BestY1 < NewPosition.Y then
					BestY1 = NewPosition.Y
				end
			end
		end
		return p4.isRectInViewport(Rect.new(BestX, BestY, BestX1, BestY1))
	end, { p3.Points }) then
		return nil
	end
	local Tag = p3.Tag or ""
	local ClipContents = p3.ClipContents ~= nil and p3.ClipContents
	local Path2Ds = {}
	local Count = 1
	
	for _ = 2, PointCount, MaxPointsPerPath - 1 do
		Path2Ds[tostring(Count)] = ReactModule.createElement("Path2D", {
			Color3 = p3.Color3 or StyleUtilModule.CURVE_COLOR3,
			Thickness = p3.Thickness or StyleUtilModule.CURVE_THICKNESS,
			ZIndex = p3.ZIndex,
			[ReactModule.Tag] = Tag
		})
		Count += 1
	end
	return ReactModule.createElement(if ClipContents then "CanvasGroup" else "Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ref = Current.set,
		Size = UDim2.fromScale(1, 1),
		ZIndex = p3.ZIndex
	}, Path2Ds)
end

return Curve