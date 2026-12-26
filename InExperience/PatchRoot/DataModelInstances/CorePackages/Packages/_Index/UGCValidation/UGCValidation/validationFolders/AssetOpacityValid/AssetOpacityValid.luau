-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.6ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local AssetCalculatorModule = require(Parent.util.AssetCalculator)
local RasterUtilModule = require(Parent.util.RasterUtil)
local TransparencyUtilModule = require(Parent.util.TransparencyUtil)
local TryYieldModule = require(Parent.util.tryYield)
local ConstantsTransparencyValidationModule = require(Parent.ConstantsTransparencyValidation)

local function getViews()
	-- upvalues: ConstantsTransparencyValidationModule (copy)
	return {
		{
			axis1 = Vector3.new(1, 0, 0),
			axis2 = Vector3.new(0, 1, 0),
			normal = Vector3.new(0, 0, 1),
			viewId = ConstantsTransparencyValidationModule.CAMERA_ANGLES.Front
		},
		{
			axis1 = Vector3.new(1, 0, 0),
			axis2 = Vector3.new(0, 1, 0),
			normal = Vector3.new(0, 0, -1),
			viewId = ConstantsTransparencyValidationModule.CAMERA_ANGLES.Back
		},
		{
			axis1 = Vector3.new(0, 0, 1),
			axis2 = Vector3.new(0, 1, 0),
			normal = Vector3.new(-1, 0, 0),
			viewId = ConstantsTransparencyValidationModule.CAMERA_ANGLES.Left
		},
		{
			axis1 = Vector3.new(0, 0, 1),
			axis2 = Vector3.new(0, 1, 0),
			normal = Vector3.new(1, 0, 0),
			viewId = ConstantsTransparencyValidationModule.CAMERA_ANGLES.Right
		},
		{
			axis1 = Vector3.new(1, 0, 0),
			axis2 = Vector3.new(0, 0, 1),
			normal = Vector3.new(0, -1, 0),
			viewId = ConstantsTransparencyValidationModule.CAMERA_ANGLES.Top
		},
		{
			axis1 = Vector3.new(1, 0, 0),
			axis2 = Vector3.new(0, 0, 1),
			normal = Vector3.new(0, 1, 0),
			viewId = ConstantsTransparencyValidationModule.CAMERA_ANGLES.Bottom
		}
	}
end

local function getAspectRatio(Vector, Back) --[[ Line: 68 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ConstantsTransparencyValidationModule (copy)
	return if Back == ConstantsTransparencyValidationModule.CAMERA_ANGLES.Front or Back == ConstantsTransparencyValidationModule.CAMERA_ANGLES.Back then Vector.X / Vector.Y elseif Back == ConstantsTransparencyValidationModule.CAMERA_ANGLES.Left or Back == ConstantsTransparencyValidationModule.CAMERA_ANGLES.Right then Vector.Z / Vector.Y else Vector.X / Vector.Z
end

local function getScaleFactor(MaxDelta, ViewId): Vector2
	-- upvalues: ConstantsTransparencyValidationModule (copy), getAspectRatio (copy)
	local AspectRatio = getAspectRatio(MaxDelta, ViewId)
	local AssetTransparencyRasterSizeRatio = nil
	local AssetTransparencyRasterSize = nil
	
	if AspectRatio > 1 then
		AssetTransparencyRasterSizeRatio = ConstantsTransparencyValidationModule.ASSET_TRANSPARENCY_RASTER_SIZE / AspectRatio
		AssetTransparencyRasterSize = ConstantsTransparencyValidationModule.ASSET_TRANSPARENCY_RASTER_SIZE
	elseif AspectRatio < 1 then
		AssetTransparencyRasterSize = ConstantsTransparencyValidationModule.ASSET_TRANSPARENCY_RASTER_SIZE * AspectRatio
		AssetTransparencyRasterSizeRatio = ConstantsTransparencyValidationModule.ASSET_TRANSPARENCY_RASTER_SIZE
	else
		AssetTransparencyRasterSize = ConstantsTransparencyValidationModule.ASSET_TRANSPARENCY_RASTER_SIZE
		AssetTransparencyRasterSizeRatio = ConstantsTransparencyValidationModule.ASSET_TRANSPARENCY_RASTER_SIZE
	end
	local _Vector2 = Vector2.new(AssetTransparencyRasterSize / ConstantsTransparencyValidationModule.ASSET_TRANSPARENCY_RASTER_SIZE, AssetTransparencyRasterSizeRatio / ConstantsTransparencyValidationModule.ASSET_TRANSPARENCY_RASTER_SIZE)
	local Largest = math.max(_Vector2.X, _Vector2.Y)
	
	return if Largest > 1 then _Vector2 / Largest else _Vector2
end

local function addTransformedTriangle(Editable, List, FaceId, p1, SizeRatio)
	-- upvalues: TransparencyUtilModule (copy)
	local Config = { orderedVerts = {} }
	local FaceVertices = Editable:GetFaceVertices(FaceId)
	local Position = Editable:GetPosition(FaceVertices[1])
	local Position1 = Editable:GetPosition(FaceVertices[2])
	local TransformTriangleToWorldResult, TransformTriangleToWorldResult2, TransformTriangleToWorldResult3, TransformTriangleToWorldResult4 = TransparencyUtilModule.transformTriangleToWorld(Position, Position1, Editable:GetPosition(FaceVertices[3]), p1, SizeRatio)
	table.insert(Config.orderedVerts, TransformTriangleToWorldResult)
	table.insert(Config.orderedVerts, TransformTriangleToWorldResult2)
	table.insert(Config.orderedVerts, TransformTriangleToWorldResult3)
	Config.normal = TransformTriangleToWorldResult4
	table.insert(List, Config)
	
	return Config
end

local function updateMinMaxBounds(p1, p2)
	local X2: number = p1.max.X
	local Y2: number = p1.min.Y
	local Y3: number = p1.max.Y
	local Z2: number = p1.min.Z
	local Z3: number = p1.max.Z
	local OrderedVert = p2.orderedVerts[1]
	local OrderedVert1 = p2.orderedVerts[2]
	local OrderedVert2 = p2.orderedVerts[3]
	local X = math.min(OrderedVert.X, OrderedVert1.X, OrderedVert2.X, p1.min.X)
	local X1 = math.max(OrderedVert.X, OrderedVert1.X, OrderedVert2.X, X2)
	local Y = math.min(OrderedVert.Y, OrderedVert1.Y, OrderedVert2.Y, Y2)
	local Y1 = math.max(OrderedVert.Y, OrderedVert1.Y, OrderedVert2.Y, Y3)
	local Z = math.min(OrderedVert.Z, OrderedVert1.Z, OrderedVert2.Z, Z2)
	local Z1 = math.max(OrderedVert.Z, OrderedVert1.Z, OrderedVert2.Z, Z3)
	p1.min = Vector3.new(X, Y, Z)
	p1.max = Vector3.new(X1, Y1, Z1)
end

local function getOpacity(RasterMeshResult)
	local PixelsBuffer = RasterMeshResult:ReadPixelsBuffer(Vector2.new(0, 0), RasterMeshResult.Size)
	local Count = 0
	local Count1 = 0
	
	for i = 0, buffer.len(PixelsBuffer) - 1, 4 do
		local ByteValue = buffer.readu8(PixelsBuffer, i + 1)
		local ByteValue1 = buffer.readu8(PixelsBuffer, i + 2)
		
		if buffer.readu8(PixelsBuffer, i) == 0 and ByteValue == 0 and ByteValue1 == 0 then
			Count1 += 1
		end
		Count += 1
	end
	if Count == 0 then
		return false, 0
	else
		return true, 1 - Count1 / Count
	end
end

local Set = {
	[Enum.AssetType.LeftArm] = true,
	[Enum.AssetType.RightArm] = true,
	[Enum.AssetType.LeftLeg] = true,
	[Enum.AssetType.RightLeg] = true
}

return {
	categories = {
		ValidationEnumsModule.UploadCategory.TORSO_AND_LIMBS,
		ValidationEnumsModule.UploadCategory.DYNAMIC_HEAD
	},
	requiredData = { ValidationEnumsModule.SharedDataMember.renderMeshesData },
	expectedFailures = {},
	run = function(p1, p2)
		-- upvalues: ValidationEnumsModule (copy), ErrorSourceStringsModule (copy), AssetCalculatorModule (copy), Set (copy), addTransformedTriangle (copy), updateMinMaxBounds (copy), TryYieldModule (copy), getViews (copy), ConstantsTransparencyValidationModule (copy), getScaleFactor (copy), RasterUtilModule (copy), getOpacity (copy)
		local RootInstance = p2.rootInstance
		local AssetType = p2.uploadEnum.assetType
		local RenderMeshesData = p2.renderMeshesData
		local Data = {
			shouldYield = p2.consumerConfig.validationEnv ~= ValidationEnumsModule.ValidationEnv.Backend,
			lastTickSeconds = tick()
		}
		local List = {}
		
		if RootInstance:IsA("MeshPart") and AssetType == Enum.AssetType.DynamicHead then
			table.insert(List, RootInstance)
		else
			for _, Part in RootInstance:GetChildren() do
				if Part:IsA("MeshPart") then
					table.insert(List, Part)
				end
			end
		end
		local Names = {}
		
		for _, Value in List do
			if Value.Transparency ~= 0 then
				table.insert(Names, Value.Name)
			end
		end
		if #Names > 0 then
			for _, Name in Names do
				p1:fail(ErrorSourceStringsModule.Keys.AssetOpacity_NonZeroTransparency, { PartName = Name })
			end
		else
			local AllTransformsForAsset = AssetCalculatorModule.calculateAllTransformsForAsset(AssetType, RootInstance)
			
			if Set[AssetType] then
				for i, Value in AssetCalculatorModule.calculateStraightenedLimb(AssetType, AllTransformsForAsset, function(ChildName)
					-- upvalues: RootInstance (copy)
					return (RootInstance:FindFirstChild(ChildName))
				end) do
					AllTransformsForAsset[i] = Value
				end
			end
			local T = {}
			local Config = {
				min = Vector3.new(1e999, 1e999, 1e999),
				max = Vector3.new(-1e999, -1e999, -1e999)
			}
			
			for _, Value1 in List do
				local RenderMeshes = RenderMeshesData[Value1.Name]
				
				if not RenderMeshes then
					p1:fail(ErrorSourceStringsModule.Keys.AssetOpacity_MeshLoadFailed, { PartName = Value1.Name })
					
					return
				end
				local Editable = RenderMeshes.editable
				Editable:Triangulate()
				local SizeRatio = Value1.Size / Value1.MeshSize
				local AllTransformsForAssetEntry = AllTransformsForAsset[Value1.Name] or CFrame.new()
				
				for _, Face in Editable:GetFaces() do
					updateMinMaxBounds(Config, (addTransformedTriangle(Editable, T, Face, AllTransformsForAssetEntry, SizeRatio)))
					TryYieldModule(Data)
				end
			end
			if (Config.max - Config.min).Magnitude == 0 then
				p1:fail(ErrorSourceStringsModule.Keys.AssetOpacity_ZeroSize, { AssetName = AssetType.Name })
				
				return
			end
			for _, Value2 in getViews() do
				if #T == 0 then
					p1:fail(ErrorSourceStringsModule.Keys.AssetOpacity_NoTriangles, { AssetName = AssetType.Name })
				else
					local MaxDelta = Config.max - Config.min
					local RasterMeshResult = RasterUtilModule.rasterMesh(T, Vector2.new(ConstantsTransparencyValidationModule.ASSET_TRANSPARENCY_RASTER_SIZE, ConstantsTransparencyValidationModule.ASSET_TRANSPARENCY_RASTER_SIZE) * getScaleFactor(MaxDelta, Value2.viewId), Value2, Config.min + MaxDelta / 2, MaxDelta, Data)
					local AssetTransparencyThresholdEntry = ConstantsTransparencyValidationModule.ASSET_TRANSPARENCY_THRESHOLDS[AssetType][Value2.viewId]
					local Opacity, Opacity2 = getOpacity(RasterMeshResult)
					
					if Opacity then
						if Opacity2 < AssetTransparencyThresholdEntry then
							p1:fail(ErrorSourceStringsModule.Keys.AssetOpacity_BelowThreshold, {
								AssetName = AssetType.Name,
								ViewName = Value2.viewId,
								Opacity = string.format("%.2f", Opacity2),
								Threshold = string.format("%.2f", AssetTransparencyThresholdEntry)
							})
						end
						RasterMeshResult:Destroy()
					else
						p1:fail(ErrorSourceStringsModule.Keys.AssetOpacity_Invisible, { AssetName = AssetType.Name })
						RasterMeshResult:Destroy()
					end
				end
			end
		end
	end
}