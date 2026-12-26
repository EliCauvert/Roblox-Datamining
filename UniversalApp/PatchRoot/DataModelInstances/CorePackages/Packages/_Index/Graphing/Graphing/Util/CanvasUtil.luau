-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.1ms ]]

local Graphing = script:FindFirstAncestor("Graphing")
local SignalsModule = require(Graphing.Parent.Signals)
local MathUtilModule = require(Graphing.Util.MathUtil)
local TypesModule = require(Graphing.Types)
local Signal = SignalsModule.createSignal(Rect.new(0, 0, 1, 1))
local Config = { current = nil }
local Module = {
	DEFAULT_XSCALING = {
		Type = TypesModule.SCALING_LINEAR,
		Direction = TypesModule.DIRECTION_FORWARD
	},
	DEFAULT_YSCALING = {
		Type = TypesModule.SCALING_LINEAR,
		Direction = TypesModule.DIRECTION_REVERSED
	}
}

function Module.createFunctions(p1, p2, p3, p4, p5, p6)
	-- upvalues: Module (copy), TypesModule (copy), MathUtilModule (copy), Signal (copy)
	local p7 = p4 or Module.DEFAULT_XSCALING
	local p8 = p5 or Module.DEFAULT_YSCALING
	assert(p7, "xAxisScaling was nil")
	assert(p8, "yAxisScaling was nil")
	local p9 = p6 or 0.0001
	assert(p9, "defaultEpsilon was nil")
	
	local function scaled(X, p10)
		-- upvalues: TypesModule (upval), MathUtilModule (upval)
		if p10.Type == TypesModule.SCALING_LINEAR then
			return X
		elseif p10.Type == TypesModule.SCALING_POWER then
			return MathUtilModule.signedPow(X, p10.Power)
		elseif p10.Type == TypesModule.SCALING_LOGARITHMIC then
			return MathUtilModule.log(p10.Base, X)
		else
			assert(false, `Scaling type {p10} not supported`)
			
			return X
		end
	end
	
	local function unscaled(LerpResult: number, p10)
		-- upvalues: TypesModule (upval), MathUtilModule (upval)
		if p10.Type == TypesModule.SCALING_LINEAR then
			return LerpResult
		elseif p10.Type == TypesModule.SCALING_POWER then
			return MathUtilModule.signedPow(LerpResult, 1 / p10.Power)
		elseif p10.Type == TypesModule.SCALING_LOGARITHMIC then
			return (math.pow(p10.Base, LerpResult))
		else
			assert(false, `Scaling type {p10} not supported`)
			
			return LerpResult
		end
	end
	
	local _Rect = Rect.new(scaled(p1.Min.X, p7), scaled(p1.Min.Y, p8), scaled(p1.Max.X, p7), scaled(p1.Max.Y, p8))
	local _Rect1 = Rect.new(scaled(p2.Min.X, p7), scaled(p2.Min.Y, p8), scaled(p2.Max.X, p7), scaled(p2.Max.Y, p8))
	
	local function graphToPlotY(Y: number)
		-- upvalues: p8 (ref), TypesModule (upval), unscaled (copy), MathUtilModule (upval), _Rect (copy)
		if p8.Direction ~= TypesModule.DIRECTION_FORWARD then
			Y = 1 - Y
		end
		return unscaled(MathUtilModule.lerp(_Rect.Min.Y, _Rect.Max.Y, Y), p8)
	end
	
	local function plotToView(Vector)
		-- upvalues: MathUtilModule (upval), _Rect1 (copy), scaled (copy), p7 (ref), TypesModule (upval), p8 (ref)
		local NewFunction = Vector2.new
		local InverseLerpResult = MathUtilModule.inverseLerp(_Rect1.Min.X, _Rect1.Max.X, scaled(Vector.X, p7))
		
		if p7.Direction == TypesModule.DIRECTION_REVERSED then
			InverseLerpResult = 1 - InverseLerpResult
		end
		local InverseLerpResult1 = MathUtilModule.inverseLerp(_Rect1.Min.Y, _Rect1.Max.Y, scaled(Vector.Y, p8))
		
		if p8.Direction ~= TypesModule.DIRECTION_FORWARD then
			InverseLerpResult1 = 1 - InverseLerpResult1
		end
		return NewFunction(InverseLerpResult, InverseLerpResult1)
	end
	
	local function viewToPlotY(Y: number)
		-- upvalues: p8 (ref), TypesModule (upval), unscaled (copy), MathUtilModule (upval), _Rect1 (copy)
		if p8.Direction ~= TypesModule.DIRECTION_FORWARD then
			Y = 1 - Y
		end
		return unscaled(MathUtilModule.lerp(_Rect1.Min.Y, _Rect1.Max.Y, Y), p8)
	end
	
	local function viewToPlot(Vector)
		-- upvalues: p7 (ref), TypesModule (upval), MathUtilModule (upval), _Rect1 (copy), viewToPlotY (copy)
		local NewFunction = Vector2.new
		local X = Vector.X
		
		if p7.Direction == TypesModule.DIRECTION_REVERSED then
			X = 1 - X
		end
		local LerpResult: number = MathUtilModule.lerp(_Rect1.Min.X, _Rect1.Max.X, X)
		local p = p7
		local Powered = nil
		
		if p.Type == TypesModule.SCALING_LINEAR then
			Powered = LerpResult
		elseif p.Type == TypesModule.SCALING_POWER then
			Powered = MathUtilModule.signedPow(LerpResult, 1 / p.Power)
		elseif p.Type == TypesModule.SCALING_LOGARITHMIC then
			Powered = math.pow(p.Base, LerpResult)
		else
			assert(false, `Scaling type {p} not supported`)
			Powered = LerpResult
		end
		return NewFunction(Powered, viewToPlotY(Vector.Y))
	end
	
	local function absToView(Vector)
		-- upvalues: p3 (copy), p2 (copy), MathUtilModule (upval)
		local Current = p3.current
		
		if Current then
			local AbsolutePosition = Current.AbsolutePosition
			local AbsoluteSize = Current.AbsoluteSize
			
			return Vector2.new(MathUtilModule.inverseLerp(AbsolutePosition.X, AbsolutePosition.X + AbsoluteSize.X, Vector.X), (MathUtilModule.inverseLerp(AbsolutePosition.Y, AbsolutePosition.Y + AbsoluteSize.Y, Vector.Y)))
		else
			return p2.Min
		end
	end
	
	local function viewToAbs(Vector)
		-- upvalues: p3 (copy), p2 (copy), MathUtilModule (upval)
		local Current = p3.current
		
		if Current then
			local AbsolutePosition = Current.AbsolutePosition
			local AbsoluteSize = Current.AbsoluteSize
			
			return Vector2.new(MathUtilModule.lerp(AbsolutePosition.X, AbsolutePosition.X + AbsoluteSize.X, Vector.X), (MathUtilModule.lerp(AbsolutePosition.X, AbsolutePosition.X + AbsoluteSize.X, Vector.Y)))
		else
			return p2.Min
		end
	end
	
	local function mouseToView(Vector)
		-- upvalues: absToView (copy)
		return absToView(Vector2.new(Vector.X, Vector.Y))
	end
	
	return {
		getViewport = function()
			-- upvalues: p3 (copy)
			return p3.current
		end,
		getGraphRect = function()
			-- upvalues: p1 (copy)
			return p1
		end,
		getViewportRect = function()
			-- upvalues: p2 (copy)
			return p2
		end,
		getXAxisScaling = function()
			-- upvalues: p7 (ref)
			return p7
		end,
		getYAxisScaling = function()
			-- upvalues: p8 (ref)
			return p8
		end,
		plotToGraph = function(Vector)
			-- upvalues: MathUtilModule (upval), _Rect (copy), scaled (copy), p7 (ref), TypesModule (upval), p8 (ref)
			local NewFunction = Vector2.new
			local InverseLerpResult = MathUtilModule.inverseLerp(_Rect.Min.X, _Rect.Max.X, scaled(Vector.X, p7))
			
			if p7.Direction == TypesModule.DIRECTION_REVERSED then
				InverseLerpResult = 1 - InverseLerpResult
			end
			local InverseLerpResult1 = MathUtilModule.inverseLerp(_Rect.Min.Y, _Rect.Max.Y, scaled(Vector.Y, p8))
			
			if p8.Direction ~= TypesModule.DIRECTION_FORWARD then
				InverseLerpResult1 = 1 - InverseLerpResult1
			end
			return NewFunction(InverseLerpResult, InverseLerpResult1)
		end,
		plotToGraphX = function(p10)
			-- upvalues: MathUtilModule (upval), _Rect (copy), scaled (copy), p7 (ref), TypesModule (upval)
			local InverseLerpResult = MathUtilModule.inverseLerp(_Rect.Min.X, _Rect.Max.X, scaled(p10, p7))
			
			if p7.Direction == TypesModule.DIRECTION_REVERSED then
				InverseLerpResult = 1 - InverseLerpResult
			end
			return InverseLerpResult
		end,
		plotToGraphY = function(p10)
			-- upvalues: MathUtilModule (upval), _Rect (copy), scaled (copy), p8 (ref), TypesModule (upval)
			local InverseLerpResult = MathUtilModule.inverseLerp(_Rect.Min.Y, _Rect.Max.Y, scaled(p10, p8))
			
			if p8.Direction ~= TypesModule.DIRECTION_FORWARD then
				InverseLerpResult = 1 - InverseLerpResult
			end
			return InverseLerpResult
		end,
		graphToPlot = function(Vector)
			-- upvalues: p7 (ref), TypesModule (upval), MathUtilModule (upval), _Rect (copy), graphToPlotY (copy)
			local NewFunction = Vector2.new
			local X = Vector.X
			
			if p7.Direction == TypesModule.DIRECTION_REVERSED then
				X = 1 - X
			end
			local LerpResult: number = MathUtilModule.lerp(_Rect.Min.X, _Rect.Max.X, X)
			local p = p7
			local Powered = nil
			
			if p.Type == TypesModule.SCALING_LINEAR then
				Powered = LerpResult
			elseif p.Type == TypesModule.SCALING_POWER then
				Powered = MathUtilModule.signedPow(LerpResult, 1 / p.Power)
			elseif p.Type == TypesModule.SCALING_LOGARITHMIC then
				Powered = math.pow(p.Base, LerpResult)
			else
				assert(false, `Scaling type {p} not supported`)
				Powered = LerpResult
			end
			return NewFunction(Powered, graphToPlotY(Vector.Y))
		end,
		graphToPlotX = function(A: number)
			-- upvalues: p7 (ref), TypesModule (upval), unscaled (copy), MathUtilModule (upval), _Rect (copy)
			if p7.Direction == TypesModule.DIRECTION_REVERSED then
				A = 1 - A
			end
			return unscaled(MathUtilModule.lerp(_Rect.Min.X, _Rect.Max.X, A), p7)
		end,
		graphToPlotY = graphToPlotY,
		plotToView = plotToView,
		plotToViewX = function(p10)
			-- upvalues: MathUtilModule (upval), _Rect1 (copy), scaled (copy), p7 (ref), TypesModule (upval)
			local InverseLerpResult = MathUtilModule.inverseLerp(_Rect1.Min.X, _Rect1.Max.X, scaled(p10, p7))
			
			if p7.Direction == TypesModule.DIRECTION_REVERSED then
				InverseLerpResult = 1 - InverseLerpResult
			end
			return InverseLerpResult
		end,
		plotToViewY = function(p10)
			-- upvalues: MathUtilModule (upval), _Rect1 (copy), scaled (copy), p8 (ref), TypesModule (upval)
			local InverseLerpResult = MathUtilModule.inverseLerp(_Rect1.Min.Y, _Rect1.Max.Y, scaled(p10, p8))
			
			if p8.Direction ~= TypesModule.DIRECTION_FORWARD then
				InverseLerpResult = 1 - InverseLerpResult
			end
			return InverseLerpResult
		end,
		viewToPlot = viewToPlot,
		viewToPlotX = function(A: number)
			-- upvalues: p7 (ref), TypesModule (upval), unscaled (copy), MathUtilModule (upval), _Rect1 (copy)
			if p7.Direction == TypesModule.DIRECTION_REVERSED then
				A = 1 - A
			end
			return unscaled(MathUtilModule.lerp(_Rect1.Min.X, _Rect1.Max.X, A), p7)
		end,
		viewToPlotY = viewToPlotY,
		absToView = absToView,
		viewToAbs = viewToAbs,
		absToPlot = function(p10)
			-- upvalues: viewToPlot (copy), absToView (copy)
			return viewToPlot(absToView(p10))
		end,
		plotToAbs = function(p10)
			-- upvalues: viewToAbs (copy), plotToView (copy)
			return viewToAbs(plotToView(p10))
		end,
		mouseToView = mouseToView,
		mouseToPlot = function(p10)
			-- upvalues: viewToPlot (copy), mouseToView (copy)
			return viewToPlot(mouseToView(p10))
		end,
		isPointInViewport = function(Vector, p10): boolean
			-- upvalues: p9 (ref), p2 (copy)
			local X = Vector.X
			local p11 = p10 or p9
			local IsXBelow: boolean = p2.Min.X - p11 <= X and X <= p2.Max.X + p11
			
			if IsXBelow then
				local Y = Vector.Y
				local p12 = p10 or p9
				IsXBelow = p2.Min.Y - p12 <= Y and Y <= p2.Max.Y + p12
			end
			return IsXBelow
		end,
		isPointInViewportX = function(p10, p11): boolean
			-- upvalues: p9 (ref), p2 (copy)
			local p12 = p11 or p9
			
			return p2.Min.X - p12 <= p10 and p10 <= p2.Max.X + p12
		end,
		isPointInViewportY = function(p10, p11): boolean
			-- upvalues: p9 (ref), p2 (copy)
			local p12 = p11 or p9
			
			return p2.Min.Y - p12 <= p10 and p10 <= p2.Max.Y + p12
		end,
		isRectInViewport = function(p10, p11): boolean
			-- upvalues: p9 (ref), p2 (copy)
			local p12 = p11 or p9
			
			return p10.Min.X <= p2.Max.X + p12 and (p2.Min.X - p12 <= p10.Max.X and p10.Min.Y <= p2.Max.Y + p12) and p2.Min.Y - p12 <= p10.Max.Y
		end,
		viewportRectGetter = Signal
	}
end

function Module.createStableContext(p1, p2, p3, p4, p5, p6)
	-- upvalues: SignalsModule (copy), Module (copy)
	local p7 = p2 or Rect.new(0, 0, 1, 1)
	local p8 = p3 or p7
	local Signal, Signal2 = SignalsModule.createSignal(p8)
	local Functions = Module.createFunctions(p7, p8, p1, p4, p5, p6)
	Functions.viewportRectGetter = Signal
	
	return Functions, function(p9, p10, p11, p12, p13)
		-- upvalues: Module (upval), p1 (copy), Functions (copy), Signal2 (copy)
		for i, Value in Module.createFunctions(p9, p10, p1, p11, p12, p13) do
			if i ~= "viewportRectGetter" then
				Functions[i] = Value
			end
		end
		Signal2(p10)
	end
end

function Module.createDefaultFunctions()
	-- upvalues: Module (copy), Config (copy)
	return Module.createFunctions(Rect.new(0, 0, 1, 1), Rect.new(0, 0, 1, 1), Config)
end

return Module