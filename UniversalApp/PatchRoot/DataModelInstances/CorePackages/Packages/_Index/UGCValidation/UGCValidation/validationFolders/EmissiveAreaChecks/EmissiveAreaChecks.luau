-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.8ms ]]

local Parent = script.Parent.Parent.Parent
local AssetService = game:GetService("AssetService")
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local GetFFlagUGCValidateEmissiveAreaChecksModule = require(Parent.flags.getFFlagUGCValidateEmissiveAreaChecks)
local GetFIntUGCValidateMaxEmissivePercentageBodyModule = require(Parent.flags.getFIntUGCValidateMaxEmissivePercentageBody)
local GetFIntUGCValidateMaxEmissivePercentageDynamicHeadModule = require(Parent.flags.getFIntUGCValidateMaxEmissivePercentageDynamicHead)
local GetFIntUGCValidateMaxEmissiveAreaRigidAccessoryModule = require(Parent.flags.getFIntUGCValidateMaxEmissiveAreaRigidAccessory)
local GetFIntUGCValidateMaxEmissiveAreaLayeredClothingModule = require(Parent.flags.getFIntUGCValidateMaxEmissiveAreaLayeredClothing)
local GetFIntUGCValidateEmissiveR15BlockyBoundingBoxVolumeModule = require(Parent.flags.getFIntUGCValidateEmissiveR15BlockyBoundingBoxVolume)
local GetFIntUGCValidationMaxEmissiveStrengthForAreaChecksModule = require(Parent.flags.getFIntUGCValidationMaxEmissiveStrengthForAreaChecks)
local GetFFlagUGCValidateEmissiveFixAreaChecksModule = require(Parent.flags.getFFlagUGCValidateEmissiveFixAreaChecks)
local GetFFlagUGCValidateEmissiveAreaChecksFixedAlgoModule = require(Parent.flags.getFFlagUGCValidateEmissiveAreaChecksFixedAlgo)

local function getEmissiveStrength(p1, ChildName) --[[ Line: 44 | Recovered 4 calls inlined by the compiler ]]
	local RootInstance = p1.rootInstance
	
	if RootInstance.Name ~= ChildName then
		RootInstance = p1.rootInstance:FindFirstChild(ChildName, true)
	end
	if RootInstance then
		local SurfaceAppearance = RootInstance:FindFirstChildWhichIsA("SurfaceAppearance", true)
		
		return if SurfaceAppearance then SurfaceAppearance.EmissiveStrength else 0
	else
		return 0
	end
end

local function getWeightedAreaForTextures(p1, Editable, Editable1)
	local Editable2 = p1.editable
	local Size = Editable.Size
	local PixelsBuffer = Editable:ReadPixelsBuffer(Vector2.zero, Size)
	local PixelsBuffer1 = if Editable1 then Editable1:ReadPixelsBuffer(Vector2.zero, Editable1.Size) else nil
	local Total = 0
	local Total1 = 0
	
	for _, Face in Editable2:GetFaces() do
		local FaceVertices = Editable2:GetFaceVertices(Face)
		local Position = Editable2:GetPosition(FaceVertices[1])
		local ScaledMagnitude = ((Editable2:GetPosition(FaceVertices[2]) - Position) * p1.scale):Cross((Editable2:GetPosition(FaceVertices[3]) - Position) * p1.scale).Magnitude * 0.5
		
		if ScaledMagnitude ~= 0 then
			Total1 += ScaledMagnitude
			local FaceUVs = Editable2:GetFaceUVs(Face)
			local Uv = Editable2:GetUV(FaceUVs[1])
			local Uv1 = Editable2:GetUV(FaceUVs[2])
			local Uv2 = Editable2:GetUV(FaceUVs[3])
			
			if Uv and Uv1 and Uv2 then
				local UvRatio = (Uv + Uv1 + Uv2) / 3
				local ByteValue = buffer.readu8(PixelsBuffer, (math.floor(UvRatio.Y % 1 * Size.Y) * Size.X + math.floor(UvRatio.X % 1 * Size.X)) * 4)
				local ByteValueRatio = 1
				
				if Editable1 then
					local Size1 = Editable1.Size
					local ScaledFlooredY = (math.floor(UvRatio.Y % 1 * Size1.Y) * Size1.X + math.floor(UvRatio.X % 1 * Size1.X)) * 4
					local ByteValue1 = buffer.readu8(PixelsBuffer1, ScaledFlooredY + 2)
					ByteValueRatio = (buffer.readu8(PixelsBuffer1, ScaledFlooredY) + buffer.readu8(PixelsBuffer1, ScaledFlooredY + 1) + ByteValue1) / 765
				end
				Total += ScaledMagnitude * ByteValue * ByteValueRatio
			end
		end
	end
	return Total / 255, Total1
end

local function getTotalEmissiveSurfaceArea(p2, Editable)
	local Editable1 = p2.editable
	local Size = Editable.Size
	local PixelsBuffer = Editable:ReadPixelsBuffer(Vector2.zero, Size)
	local Total = 0
	local NewByteValue = 0
	
	for _, Face in Editable1:GetFaces() do
		local FaceVertices = Editable1:GetFaceVertices(Face)
		local Position = Editable1:GetPosition(FaceVertices[1])
		local ScaledMagnitude = ((Editable1:GetPosition(FaceVertices[2]) - Position) * p2.scale):Cross((Editable1:GetPosition(FaceVertices[3]) - Position) * p2.scale).Magnitude * 0.5
		
		if ScaledMagnitude ~= 0 then
			local FaceUVs = Editable1:GetFaceUVs(Face)
			local Uv = Editable1:GetUV(FaceUVs[1])
			local Uv1 = Editable1:GetUV(FaceUVs[2])
			local Uv2 = Editable1:GetUV(FaceUVs[3])
			
			if Uv and Uv1 and Uv2 then
				local UvRatio = (Uv + Uv1 + Uv2) / 3
				Total += ScaledMagnitude
				NewByteValue += ScaledMagnitude * buffer.readu8(PixelsBuffer, (math.floor(UvRatio.Y % 1 * Size.Y) * Size.X + math.floor(UvRatio.X % 1 * Size.X)) * 4)
			end
		end
	end
	return NewByteValue / 255, Total
end

local function getEmissiveFraction(p3, Editable, p4, ChildName) --[[ Line: 152 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: getTotalEmissiveSurfaceArea (copy), GetFIntUGCValidationMaxEmissiveStrengthForAreaChecksModule (copy), getEmissiveStrength (copy)
	local TotalEmissiveSurfaceArea, TotalEmissiveSurfaceArea2 = getTotalEmissiveSurfaceArea(p3, Editable)
	
	if TotalEmissiveSurfaceArea2 > 0 then
		local TotalEmissiveSurfaceAreaRatio = TotalEmissiveSurfaceArea / TotalEmissiveSurfaceArea2
		local EmissiveStrength = getEmissiveStrength(p4, ChildName)
		return TotalEmissiveSurfaceAreaRatio * EmissiveStrength / GetFIntUGCValidationMaxEmissiveStrengthForAreaChecksModule()
	else
		return 0
	end
end

local function getTotalEmissiveArea(p3, p4, p5, p6)
	-- upvalues: getWeightedAreaForTextures (copy)
	local ColorMap = p5.meshTextures[p6].ColorMap
	
	return getWeightedAreaForTextures(p3, p4.editable, if ColorMap then ColorMap.editable else nil)
end

local function runEmissiveAreaChecks(p3, p4)
	-- upvalues: getWeightedAreaForTextures (copy), GetFIntUGCValidationMaxEmissiveStrengthForAreaChecksModule (copy), ValidationEnumsModule (copy), GetFIntUGCValidateMaxEmissiveAreaRigidAccessoryModule (copy), ErrorSourceStringsModule (copy), GetFIntUGCValidateMaxEmissivePercentageBodyModule (copy), GetFIntUGCValidateMaxEmissivePercentageDynamicHeadModule (copy), AssetService (copy), GetFIntUGCValidateEmissiveR15BlockyBoundingBoxVolumeModule (copy), GetFIntUGCValidateMaxEmissiveAreaLayeredClothingModule (copy)
	for MeshName, Value in p4.renderMeshesData do
		local MeshTexture = p4.meshTextures[MeshName]
		local EmissiveMask = if MeshTexture then MeshTexture.EmissiveMask else nil
		
		if EmissiveMask then
			local Name = p4.uploadEnum.assetType.Name
			local ColorMap = p4.meshTextures[MeshName].ColorMap
			local WeightedAreaForTextures, WeightedAreaForTextures2 = getWeightedAreaForTextures(Value, EmissiveMask.editable, if ColorMap then ColorMap.editable else nil)
			local EmissiveTint = MeshTexture.EmissiveTint
			local ScaledWeightedAreaForTextures = WeightedAreaForTextures * ((EmissiveTint.R + EmissiveTint.G + EmissiveTint.B) / 3) * (MeshTexture.EmissiveStrength / GetFIntUGCValidationMaxEmissiveStrengthForAreaChecksModule())
			
			if p4.uploadCategory ~= ValidationEnumsModule.UploadCategory.RIGID_ACCESSORY then
				if p4.uploadCategory == ValidationEnumsModule.UploadCategory.TORSO_AND_LIMBS or p4.uploadCategory == ValidationEnumsModule.UploadCategory.DYNAMIC_HEAD then
					local ScaledWeightedAreaForTexturesRatio = ScaledWeightedAreaForTextures / WeightedAreaForTextures2
					local FIntUGCValidateMaxEmissivePercentageBodyModule = GetFIntUGCValidateMaxEmissivePercentageBodyModule()
					
					if p4.uploadCategory == ValidationEnumsModule.UploadCategory.DYNAMIC_HEAD then
						FIntUGCValidateMaxEmissivePercentageBodyModule = GetFIntUGCValidateMaxEmissivePercentageDynamicHeadModule()
					end
					if FIntUGCValidateMaxEmissivePercentageBodyModule / 100 < ScaledWeightedAreaForTexturesRatio then
						p3:fail(ErrorSourceStringsModule.Keys.EmissiveArea_AboveThresholdNew, {
							meshName = MeshName,
							emissivePercentage = string.format("%.2f", ScaledWeightedAreaForTexturesRatio * 100),
							maxEmissivePercentage = tostring(FIntUGCValidateMaxEmissivePercentageBodyModule)
						})
					end
				else
					local InnerCages = p4.innerCagesData[MeshName]
					local Model = Instance.new("Model")
					AssetService:CreateMeshPartAsync(Content.fromObject(InnerCages.editable)).Parent = Model
					local _, BoundingSize = Model:GetBoundingBox()
					local ScaledScaledWeightedAreaForTextures = ScaledWeightedAreaForTextures * (GetFIntUGCValidateEmissiveR15BlockyBoundingBoxVolumeModule() / (BoundingSize.X * BoundingSize.Y * BoundingSize.Z)) ^ 2 / 3
					
					if GetFIntUGCValidateMaxEmissiveAreaLayeredClothingModule() < ScaledScaledWeightedAreaForTextures then
						p3:fail(ErrorSourceStringsModule.Keys.EmissiveArea_SurfaceAreaExceededNew, {
							assetTypeName = Name,
							emissiveArea = string.format("%.2f", ScaledScaledWeightedAreaForTextures),
							maxEmissiveArea = tostring(GetFIntUGCValidateMaxEmissiveAreaLayeredClothingModule())
						})
					end
				end
			elseif GetFIntUGCValidateMaxEmissiveAreaRigidAccessoryModule() < ScaledWeightedAreaForTextures then
				p3:fail(ErrorSourceStringsModule.Keys.EmissiveArea_SurfaceAreaExceededNew, {
					assetTypeName = Name,
					emissiveArea = string.format("%.2f", ScaledWeightedAreaForTextures),
					maxEmissiveArea = tostring(GetFIntUGCValidateMaxEmissiveAreaRigidAccessoryModule())
				})
			end
		end
	end
end

return {
	fflag = GetFFlagUGCValidateEmissiveAreaChecksModule,
	categories = {
		ValidationEnumsModule.UploadCategory.TORSO_AND_LIMBS,
		ValidationEnumsModule.UploadCategory.DYNAMIC_HEAD,
		ValidationEnumsModule.UploadCategory.LAYERED_CLOTHING,
		ValidationEnumsModule.UploadCategory.EYEBROW_EYELASH,
		ValidationEnumsModule.UploadCategory.RIGID_ACCESSORY
	},
	requiredData = {
		ValidationEnumsModule.SharedDataMember.renderMeshesData,
		ValidationEnumsModule.SharedDataMember.innerCagesData,
		ValidationEnumsModule.SharedDataMember.meshTextures,
		ValidationEnumsModule.SharedDataMember.rootInstance,
		ValidationEnumsModule.SharedDataMember.uploadCategory
	},
	expectedFailures = {},
	run = function(p5, p6)
		-- upvalues: GetFFlagUGCValidateEmissiveAreaChecksFixedAlgoModule (copy), runEmissiveAreaChecks (copy), ValidationEnumsModule (copy), getTotalEmissiveSurfaceArea (copy), GetFFlagUGCValidateEmissiveFixAreaChecksModule (copy), GetFIntUGCValidationMaxEmissiveStrengthForAreaChecksModule (copy), GetFIntUGCValidateMaxEmissiveAreaRigidAccessoryModule (copy), ErrorSourceStringsModule (copy), GetFIntUGCValidateMaxEmissivePercentageBodyModule (copy), GetFIntUGCValidateMaxEmissivePercentageDynamicHeadModule (copy), AssetService (copy), GetFIntUGCValidateEmissiveR15BlockyBoundingBoxVolumeModule (copy), GetFIntUGCValidateMaxEmissiveAreaLayeredClothingModule (copy), getEmissiveStrength (copy), getEmissiveFraction (copy)
		if GetFFlagUGCValidateEmissiveAreaChecksFixedAlgoModule() then
			runEmissiveAreaChecks(p5, p6)
			
			return
		end
		for MeshName, Value in p6.renderMeshesData do
			local MeshTexture = p6.meshTextures[MeshName]
			local EmissiveMask = if MeshTexture then MeshTexture.EmissiveMask else nil
			
			if EmissiveMask then
				if p6.uploadCategory == ValidationEnumsModule.UploadCategory.RIGID_ACCESSORY then
					local TotalEmissiveSurfaceArea = getTotalEmissiveSurfaceArea(Value, EmissiveMask.editable)
					
					if GetFFlagUGCValidateEmissiveFixAreaChecksModule() then
						local EmissiveStrength = getEmissiveStrength(p6, MeshName)
						TotalEmissiveSurfaceArea = TotalEmissiveSurfaceArea * EmissiveStrength / GetFIntUGCValidationMaxEmissiveStrengthForAreaChecksModule()
					end
					if GetFIntUGCValidateMaxEmissiveAreaRigidAccessoryModule() < TotalEmissiveSurfaceArea then
						p5:fail(ErrorSourceStringsModule.Keys.EmissiveArea_SurfaceAreaExceeded, {
							meshName = MeshName,
							emissiveArea = string.format("%.2f", TotalEmissiveSurfaceArea),
							maxEmissiveArea = tostring(GetFIntUGCValidateMaxEmissiveAreaRigidAccessoryModule())
						})
					end
				elseif p6.uploadCategory == ValidationEnumsModule.UploadCategory.TORSO_AND_LIMBS or p6.uploadCategory == ValidationEnumsModule.UploadCategory.DYNAMIC_HEAD then
					local EmissiveFraction: number = getEmissiveFraction(Value, EmissiveMask.editable, p6, MeshName)
					local FIntUGCValidateMaxEmissivePercentageBodyModule = GetFIntUGCValidateMaxEmissivePercentageBodyModule()
					
					if p6.uploadCategory == ValidationEnumsModule.UploadCategory.DYNAMIC_HEAD then
						FIntUGCValidateMaxEmissivePercentageBodyModule = GetFIntUGCValidateMaxEmissivePercentageDynamicHeadModule()
					end
					if FIntUGCValidateMaxEmissivePercentageBodyModule / 100 < EmissiveFraction then
						p5:fail(ErrorSourceStringsModule.Keys.EmissiveArea_AboveThreshold, {
							meshName = MeshName,
							emissivePercentage = string.format("%.2f", EmissiveFraction * 100),
							maxEmissivePercentage = tostring(FIntUGCValidateMaxEmissivePercentageBodyModule)
						})
					end
				else
					local InnerCages = p6.innerCagesData[MeshName]
					local Model = Instance.new("Model")
					AssetService:CreateMeshPartAsync(Content.fromObject(InnerCages.editable)).Parent = Model
					local _, BoundingSize = Model:GetBoundingBox()
					local FIntUGCValidateEmissiveR15BlockyBoundingBoxVolumeModulePower = ((GetFIntUGCValidateEmissiveR15BlockyBoundingBoxVolumeModule() / (BoundingSize.X * BoundingSize.Y * BoundingSize.Z)) ^ 1 / 3) ^ 2
					local TotalEmissiveSurfaceArea = getTotalEmissiveSurfaceArea(Value, EmissiveMask.editable)
					
					if GetFFlagUGCValidateEmissiveFixAreaChecksModule() then
						local EmissiveStrength = getEmissiveStrength(p6, MeshName)
						TotalEmissiveSurfaceArea = TotalEmissiveSurfaceArea * EmissiveStrength / GetFIntUGCValidationMaxEmissiveStrengthForAreaChecksModule()
					end
					local ScaledTotalEmissiveSurfaceArea = TotalEmissiveSurfaceArea * FIntUGCValidateEmissiveR15BlockyBoundingBoxVolumeModulePower
					
					if GetFIntUGCValidateMaxEmissiveAreaLayeredClothingModule() < ScaledTotalEmissiveSurfaceArea then
						p5:fail(ErrorSourceStringsModule.Keys.EmissiveArea_SurfaceAreaExceeded, {
							meshName = MeshName,
							emissiveArea = string.format("%.2f", ScaledTotalEmissiveSurfaceArea),
							maxEmissiveArea = tostring(GetFIntUGCValidateMaxEmissiveAreaLayeredClothingModule())
						})
					end
				end
			end
		end
	end
}