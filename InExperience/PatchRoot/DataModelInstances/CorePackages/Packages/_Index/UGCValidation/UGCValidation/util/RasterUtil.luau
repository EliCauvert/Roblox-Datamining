-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local AssetService = game:GetService("AssetService")
local Parent = script.Parent.Parent
local _ = require(Parent.util.Types)
local TryYieldModule = require(Parent.util.tryYield)

local function orthoProjectCoordinate(Vector, Vector1, p1): Vector2
	return Vector2.new(Vector:Dot(p1), (Vector1:Dot(p1)))
end

local function shouldRenderTriangle(Vector, Normal): boolean --[[ Line: 36 | Recovered 2 calls inlined by the compiler ]]
	return Vector:Dot(Normal) < 0
end

local function getScreenCoordinatesForTriangle(Entry, Size, p1, X, p2: number)
	local Entry1 = Entry[2]
	local Entry2 = Entry[3]
	local ScaledInverted = CFrame.new(X):Inverse() * Entry[1]
	local ScaledInverted1 = CFrame.new(X):Inverse() * Entry1
	local ScaledInverted2 = CFrame.new(X):Inverse() * Entry2
	local A = p2 / 2
	local ScaledInvertedRatio = (ScaledInverted + A) / p2
	local ScaledInvertedRatio1 = (ScaledInverted1 + A) / p2
	local ScaledInvertedRatio2 = (ScaledInverted2 + A) / p2
	
	return Vector2.new(p1.axis1:Dot(ScaledInvertedRatio), (p1.axis2:Dot(ScaledInvertedRatio))) * (Size - Vector2.new(1, 1)), Vector2.new(p1.axis1:Dot(ScaledInvertedRatio1), (p1.axis2:Dot(ScaledInvertedRatio1))) * (Size - Vector2.new(1, 1)), Vector2.new(p1.axis1:Dot(ScaledInvertedRatio2), (p1.axis2:Dot(ScaledInvertedRatio2))) * (Size - Vector2.new(1, 1))
end

return {
	shouldRenderTriangle_UNIT_TEST = function(Vector, p1): boolean
		-- upvalues: shouldRenderTriangle (copy)
		return shouldRenderTriangle(Vector, p1)
	end,
	rasterMesh = function(List, Size, p1, X, p2, p3)
		-- upvalues: AssetService (copy), getScreenCoordinatesForTriangle (copy), TryYieldModule (copy), shouldRenderTriangle (copy)
		local EditableImage = AssetService:CreateEditableImage({ Size = Size })
		
		for _, Value in List do
			if shouldRenderTriangle(Value.normal, p1.normal) then
				local ScreenCoordinatesForTriangle, ScreenCoordinatesForTriangle2, ScreenCoordinatesForTriangle3 = getScreenCoordinatesForTriangle(Value.orderedVerts, EditableImage.Size, p1, X, p2)
				EditableImage:DrawTriangle(ScreenCoordinatesForTriangle, ScreenCoordinatesForTriangle2, ScreenCoordinatesForTriangle3, Color3.new(1, 1, 1), 0)
				TryYieldModule(p3)
			end
		end
		return EditableImage
	end
}