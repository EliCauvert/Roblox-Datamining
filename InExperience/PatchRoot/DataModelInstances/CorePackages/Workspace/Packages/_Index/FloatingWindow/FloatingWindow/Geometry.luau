-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.2ms ]]

local CornerModule = require(script.Parent.Corner)

local function clampAxis(Value: number, MinValue: number, MaxValue: number): number --[[ Line: 34 | Recovered 2 calls inlined by the compiler ]]
	return if MaxValue <= MinValue then (MinValue + MaxValue) / 2 else math.clamp(Value, MinValue, MaxValue)
end

local Module = {
	hasPositiveSize = function(Vector): boolean
		return Vector.X > 0 and Vector.Y > 0
	end,
	resolveCenter = function(Vector, Vector1): Vector2
		return Vector2.new(Vector.X.Scale * Vector1.X + Vector.X.Offset, Vector.Y.Scale * Vector1.Y + Vector.Y.Offset)
	end,
	centerLimits = function(Vector, A: number)
		local Vector1 = A / 2
		
		return {
			left = Vector1.X,
			right = Vector.X - Vector1.X,
			top = Vector1.Y,
			bottom = Vector.Y - Vector1.Y
		}
	end,
	clampToLimits = function(Vector, CenterLimitsResult): Vector2
		-- upvalues: clampAxis (copy)
		local X: number = Vector.X
		local Left: number = CenterLimitsResult.left
		local Right: number = CenterLimitsResult.right
		local ClampAxisResult = clampAxis(X, Left, Right)
		local Y: number = Vector.Y
		local Top: number = CenterLimitsResult.top
		local Bottom: number = CenterLimitsResult.bottom
		
		return Vector2.new(ClampAxisResult, clampAxis(Y, Top, Bottom))
	end
}

function Module.clampCenter(p1, p2, p3)
	-- upvalues: Module (copy)
	return Module.clampToLimits(p1, Module.centerLimits(p2, p3))
end

local function cornerFromSides(IsXBelow, IsYBelow) --[[ Line: 49 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: CornerModule (copy)
	return if IsXBelow then if IsYBelow then CornerModule.TopLeft else CornerModule.BottomLeft elseif IsYBelow then CornerModule.TopRight else CornerModule.BottomRight
end

local function isLeftCorner(BottomLeft): boolean --[[ Line: 56 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: CornerModule (copy)
	return BottomLeft == CornerModule.TopLeft or BottomLeft == CornerModule.BottomLeft
end

local function isTopCorner(TopLeft): boolean --[[ Line: 60 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: CornerModule (copy)
	return TopLeft == CornerModule.TopLeft or TopLeft == CornerModule.TopRight
end

function Module.nearestCorner(Vector, Vector1)
	-- upvalues: CornerModule (copy), cornerFromSides (copy)
	local IsYBelow = Vector.Y <= Vector1.Y / 2
	
	return cornerFromSides(Vector.X < Vector1.X / 2, IsYBelow)
end

function Module.fixedAxisCorner(p1, p2, p3, p4)
	-- upvalues: Module (copy), CornerModule (copy), isLeftCorner (copy), isTopCorner (copy), cornerFromSides (copy)
	local NearestCornerResult = Module.nearestCorner(p1, p2)
	local CenterLimitsResult = Module.centerLimits(p2, p3)
	local IsLeftBelow = CenterLimitsResult.left < CenterLimitsResult.right
	local IsTopBelow = CenterLimitsResult.top < CenterLimitsResult.bottom
	local NearestCornerResult1 = if IsLeftBelow then NearestCornerResult else p4
	local IsLeftCorner: boolean = isLeftCorner(NearestCornerResult1)
	local NearestCornerResult2 = if IsTopBelow then NearestCornerResult else p4
	local IsTopCorner: boolean = isTopCorner(NearestCornerResult2)
	
	return cornerFromSides(IsLeftCorner, IsTopCorner)
end

function Module.cornerTarget(p1, p2, p3)
	-- upvalues: Module (copy), CornerModule (copy), isLeftCorner (copy), isTopCorner (copy)
	local CenterLimitsResult = Module.centerLimits(p1, p2)
	local IsLeftCorner: boolean = isLeftCorner(p3)
	local IsTopCorner: boolean = isTopCorner(p3)
	
	return Module.clampToLimits(Vector2.new(if IsLeftCorner then CenterLimitsResult.left else CenterLimitsResult.right, if IsTopCorner then CenterLimitsResult.top else CenterLimitsResult.bottom), CenterLimitsResult)
end

function Module.normalizedCenter(Vector, Vector1): Vector2
	return Vector2.new(math.clamp(Vector.X / Vector1.X, 0, 1), (math.clamp(Vector.Y / Vector1.Y, 0, 1)))
end

function Module.normalizedCornerPosition(p1): Vector2
	-- upvalues: CornerModule (copy), isLeftCorner (copy), isTopCorner (copy)
	local IsLeftCorner: boolean = isLeftCorner(p1)
	local IsTopCorner: boolean = isTopCorner(p1)
	
	return Vector2.new(if IsLeftCorner then 0 else 1, if IsTopCorner then 0 else 1)
end

return Module