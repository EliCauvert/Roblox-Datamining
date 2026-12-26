-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.7ms ]]

local Parent = script.Parent.Parent
local _ = require(Parent.util.Types)
local TryYieldModule = require(Parent.util.tryYield)
local GetEditableMeshFromContextModule = require(Parent.util.getEditableMeshFromContext)
local GetAssetMeshesValidationSpaceTransformsFunction = require(Parent.util.AssetCalculator).getAssetMeshesValidationSpaceTransforms
local AssetService = game:GetService("AssetService")
local GetFIntUGCValidationBodyAssetMaskHeightPixelsModule = require(Parent.flags.getFIntUGCValidationBodyAssetMaskHeightPixels)
local GetFFlagUGCValidateTinyTrianglesIntersectFixModule = require(Parent.flags.getFFlagUGCValidateTinyTrianglesIntersectFix)
local Module = {}
Module.__index = Module
Module.viewIds = {
	Front = "Front",
	Back = "Back",
	Left = "Left",
	Right = "Right",
	Top = "Top",
	Bottom = "Bottom"
}

if GetFFlagUGCValidateTinyTrianglesIntersectFixModule() then
	Module.opposingViewIds = {
		Front = Module.viewIds.Back,
		Back = Module.viewIds.Front,
		Left = Module.viewIds.Right,
		Right = Module.viewIds.Left,
		Top = Module.viewIds.Bottom,
		Bottom = Module.viewIds.Top
	}
end
Module.viewDirections = {
	[Module.viewIds.Front] = Vector3.new(0, 0, 1),
	[Module.viewIds.Back] = Vector3.new(0, 0, -1),
	[Module.viewIds.Left] = Vector3.new(-1, 0, 0),
	[Module.viewIds.Right] = Vector3.new(1, 0, 0),
	[Module.viewIds.Top] = Vector3.new(0, -1, 0),
	[Module.viewIds.Bottom] = Vector3.new(0, 1, 0)
}
Module.views = nil

function Module.getViewToWorldTransforms()
	-- upvalues: Module (copy)
	if not Module.views then
		Module.views = {}
		
		for _, ViewId in Module.viewIds do
			local ViewDirection = Module.viewDirections[ViewId]
			local ViewDirection1 = Vector3.new(0, 1, 0)
			
			if math.abs((ViewDirection:Dot(ViewDirection1))) > 0.99 then
				ViewDirection1 = Module.viewDirections[Module.viewIds.Front]
			end
			Module.views[ViewId] = CFrame.lookAlong(Vector3.new(0, 0, 0), ViewDirection, ViewDirection1)
		end
	end
	return Module.views
end

function Module.getViewSpacePositionFromNormalized(p1, p2): Vector3
	local ScaledVector = (p1 - Vector2.new(0.5, 0.5)) * Vector2.new(2, -2)
	local MaxRatio = (p2.max - p2.min) / 2
	
	return p2.min + MaxRatio + MaxRatio * Vector3.new(ScaledVector.X, ScaledVector.Y, 0)
end

local function populateViewsToRender(List)
	-- upvalues: Module (copy)
	local ViewToWorldTransforms = Module.getViewToWorldTransforms()
	local T = {}
	
	if not List then
		return ViewToWorldTransforms
	end
	for i, Value in List do
		if Value and ViewToWorldTransforms[i] then
			T[i] = ViewToWorldTransforms[i]
		end
	end
	return T
end

local function addTransformedTriangle(EditableMesh, FaceId, p1, List)
	local FaceVertices = EditableMesh:GetFaceVertices(FaceId)
	local List1 = {}
	
	for i = 1, 3 do
		local ScaledPosition = EditableMesh:GetPosition(FaceVertices[i]) * p1.scale
		table.insert(List1, p1.CFrame * ScaledPosition)
	end
	table.insert(List, List1)
end

local function pushTransformedMesh(EditableMesh, p2, p3, p4)
	-- upvalues: addTransformedTriangle (copy), TryYieldModule (copy)
	for _, Face in EditableMesh:GetFaces() do
		addTransformedTriangle(EditableMesh, Face, p2, p4)
		TryYieldModule(p3)
	end
end

local function getViewSpaceMesh(List, View)
	local Inverted = View:Inverse()
	local Config = {
		min = Vector3.new(1e999, 1e999, 1e999),
		max = Vector3.new(-1e999, -1e999, -1e999)
	}
	local List1 = {}
	
	for _, Value in List do
		local List2 = {}
		
		for _, Value1 in Value do
			local ScaledInverted = Inverted * Value1
			table.insert(List2, Inverted * Value1)
			Config.min = Config.min:Min(ScaledInverted)
			Config.max = Config.max:Max(ScaledInverted)
		end
		table.insert(List1, List2)
	end
	return List1, Config
end

local function getNormalizedCoordinates(List, p5, p6)
	local List1 = {}
	
	for _, Value in List do
		table.insert(List1, (Value - p5) / p6)
	end
	return List1
end

local function getIsNormalizedTriangleVisible(Entry): boolean --[[ Line: 193 | Recovered 1 call inlined by the compiler ]]
	return (Entry[2] - Entry[1]):Cross(Entry[3] - Entry[1]).Z > 0.001
end

local function normalizedSpaceToScreenSpace(Vector, FloorResult): Vector2
	return (Vector2.new(Vector.X, Vector.Y) * Vector2.new(0.5, -0.5) + Vector2.new(0.5, 0.5)) * (FloorResult - Vector2.new(1, 1))
end

local function rasterMesh(List, ViewSpaceBounds, Y, p7)
	-- upvalues: AssetService (copy), normalizedSpaceToScreenSpace (copy), TryYieldModule (copy), getIsNormalizedTriangleVisible (copy)
	local MaxDelta = ViewSpaceBounds.max - ViewSpaceBounds.min
	local MaxDeltaRatio = MaxDelta / 2
	local NewMin = ViewSpaceBounds.min + MaxDeltaRatio
	local _Vector2 = Vector2.new(MaxDelta.X / MaxDelta.Y * Y, Y)
	local FloorResult = (_Vector2 * math.min(1024 / math.max(_Vector2.X, _Vector2.Y), 1) + Vector2.new(0.5)):Floor()
	local EditableImage = AssetService:CreateEditableImage({ Size = FloorResult })
	
	for _, Value in List do
		local List1 = {}
		
		for _, Value1 in Value do
			table.insert(List1, (Value1 - NewMin) / MaxDeltaRatio)
		end
		if getIsNormalizedTriangleVisible(List1) then
			local List2 = {}
			
			for _, Value2 in List1 do
				table.insert(List2, (normalizedSpaceToScreenSpace(Value2, FloorResult)))
			end
			EditableImage:DrawTriangle(List2[1], List2[2], List2[3], Color3.new(1, 1, 1), 0)
			TryYieldModule(p7)
		end
	end
	return EditableImage
end

local function createBodyAssetMasks(Part: Part, List, p8)
	-- upvalues: GetAssetMeshesValidationSpaceTransformsFunction (copy), GetEditableMeshFromContextModule (copy), pushTransformedMesh (copy), getViewSpaceMesh (copy), GetFIntUGCValidationBodyAssetMaskHeightPixelsModule (copy), rasterMesh (copy)
	local AssetTypeEnum = p8.assetTypeEnum
	local Parts = {}
	
	if Part:IsA("MeshPart") and p8.assetTypeEnum == Enum.AssetType.DynamicHead then
		table.insert(Parts, Part)
	else
		for _, Part1 in Part:GetChildren() do
			if Part1:IsA("MeshPart") then
				table.insert(Parts, Part1)
			end
		end
	end
	local AssetMeshesValidationSpaceTransforms = GetAssetMeshesValidationSpaceTransformsFunction(Part, p8)
	local T = {}
	local Formatted = nil
	
	for _, Part2 in Parts do
		local MeshId, MeshId2 = GetEditableMeshFromContextModule(Part2, "MeshId", p8)
		
		if not MeshId then
			Formatted = string.format("Failed to load mesh for MeshPart '%s'. Make sure mesh exists and try again.", Part2.Name)
			
			if not p8.isServer then
				return false, { Formatted }
			end
			error(Formatted)
		end
		MeshId2:Triangulate()
		pushTransformedMesh(MeshId2, AssetMeshesValidationSpaceTransforms[Part2.Name], p8, T)
	end
	if #T == 0 then
		return false, {
			string.format("Mesh for %s has no triangles.", AssetTypeEnum.Name)
		}
	end
	local T1 = {}
	
	for ViewId, View in List do
		local ViewSpaceMesh, ViewSpaceMesh2 = getViewSpaceMesh(T, View)
		T1[ViewId] = {
			viewId = ViewId,
			mask = rasterMesh(ViewSpaceMesh, ViewSpaceMesh2, GetFIntUGCValidationBodyAssetMaskHeightPixelsModule(), p8),
			view = View,
			viewSpaceBounds = ViewSpaceMesh2
		}
	end
	return true, T1
end

function Module.new(Part, p9, p10)
	-- upvalues: Module (copy), populateViewsToRender (copy), createBodyAssetMasks (copy)
	local Meta = setmetatable({}, Module)
	local BodyAssetMasks, BodyAssetMasks2 = createBodyAssetMasks(Part, populateViewsToRender(p9), p10)
	
	if BodyAssetMasks then
		Meta.bodyAssetMasks = BodyAssetMasks2
		
		return true, Meta
	else
		return false, BodyAssetMasks2
	end
end

function Module.destroyBodyAssetMasks(p9)
	for _, BodyAssetMask in p9.bodyAssetMasks do
		if BodyAssetMask.mask then
			BodyAssetMask.mask:Destroy()
			BodyAssetMask.mask = nil
		end
	end
end

return Module