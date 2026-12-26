-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.6ms ]]

local Graphing = script:FindFirstAncestor("Graphing")
local MathUtilModule = require(Graphing.Util.MathUtil)
local TypesModule = require(Graphing.Types)
local Module = {
	getUniformValues = function(Direction, X, X1, p1)
		if X1 < X then
			local Temp = X
			X = X1
			X1 = Temp
		end
		local Direction1: number = Direction.Unit
		local Offset = Direction.Offset or 0
		local List = {}
		
		for i = math.ceil((X - Offset) / Direction1 - Direction1 * 0.000000001), math.floor((X1 - Offset) / Direction1 + Direction1 * 0.000000001) do
			local NewOffset = Offset + i * Direction1
			
			if not p1[NewOffset] then
				table.insert(List, NewOffset)
			end
		end
		return List
	end,
	getLogarithmicValues = function(Direction, X, X1, p2)
		-- upvalues: MathUtilModule (copy)
		if X1 < X then
			local Temp = X
			X = X1
			X1 = Temp
		end
		local Base: number = Direction.Base
		local Subdivision = Direction.Subdivision or 0
		local Largest = math.max(Direction.MinExponent or -10, MathUtilModule.log(Base, X))
		local List = {}
		local A = 0
		
		for i = math.floor(Largest), math.ceil((math.max(Largest, MathUtilModule.log(Base, X1)))) do
			for i1 = math.pow(Base, i), math.pow(Base, i + 1), math.pow(Base, i + 1 - Subdivision) do
				if X1 < i1 then break end
				if not (i1 < X or i1 == A) then
					A = i1
					
					if not p2[i1] then
						table.insert(List, i1)
					end
				end
			end
		end
		return List
	end,
	getValuesValues = function(Direction, X, X1, p3)
		local List = {}
		
		for _, Value in Direction.Values do
			if X <= Value and Value <= X1 and not p3[Value] then
				table.insert(List, Value)
			end
		end
		return List
	end
}

function Module.getValues(AxisX, Direction, p4, List)
	-- upvalues: TypesModule (copy), Module (copy)
	local LogarithmicValues = {}
	local T = {}
	
	if List then
		for _, Value in List do
			T[Value] = true
		end
	end
	local ViewportRect = p4.getViewportRect()
	local X = if AxisX == TypesModule.AXIS_X then ViewportRect.Min.X else ViewportRect.Min.Y
	local X1 = if AxisX == TypesModule.AXIS_X then ViewportRect.Max.X else ViewportRect.Max.Y
	
	if Direction.Type == TypesModule.SCALE_UNIFORM then
		LogarithmicValues = Module.getUniformValues(Direction, X, X1, T)
		
		return LogarithmicValues
	elseif Direction.Type == TypesModule.SCALE_LOGARITHMIC then
		LogarithmicValues = Module.getLogarithmicValues(Direction, X, X1, T)
		
		return LogarithmicValues
	elseif Direction.Type == TypesModule.SCALE_VALUES then
		LogarithmicValues = Module.getValuesValues(Direction, X, X1, T)
		
		return LogarithmicValues
	else
		assert(false, `Axis schema {Direction.Type} not supported`)
		
		return LogarithmicValues
	end
end

function Module.trimRoundingError(p5)
	local _00 = string.format("%.10f", p5):gsub("^0*(.-)%.?0*$", "%1")
	
	if _00 == "" or _00:sub(1, 1) == "." then
		_00 = "0" .. _00
	end
	return _00
end

function Module.getAnchorPointForSide(SideBottom): Vector2?
	-- upvalues: TypesModule (copy)
	if SideBottom == TypesModule.SIDE_LEFT then
		return Vector2.new(1, 0.5)
	elseif SideBottom == TypesModule.SIDE_RIGHT then
		return Vector2.new(0, 0.5)
	elseif SideBottom == TypesModule.SIDE_TOP then
		return Vector2.new(0.5, 1)
	elseif SideBottom == TypesModule.SIDE_BOTTOM then
		return Vector2.new(0.5, 0)
	else
		assert(false, `Side {SideBottom} not supported`)
	end
end

function Module.getTextAlignmentsFromAnchorPoint(Vector)
	local Left = if Vector.X == 0 then Enum.TextXAlignment.Left elseif Vector.X == 1 then Enum.TextXAlignment.Right else Enum.TextXAlignment.Center
	
	if Vector.Y == 0 then
		return Left, Enum.TextYAlignment.Top
	elseif Vector.Y == 1 then
		return Left, Enum.TextYAlignment.Bottom
	else
		return Left, Enum.TextYAlignment.Center
	end
end

return Module