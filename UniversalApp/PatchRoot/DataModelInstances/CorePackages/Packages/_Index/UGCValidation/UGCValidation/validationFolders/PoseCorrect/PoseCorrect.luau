-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local AssetCalculatorModule = require(Parent.util.AssetCalculator)
local CanBeNormalizedModule = require(Parent.util.canBeNormalized)
local PrettyPrintVector3Module = require(Parent.util.prettyPrintVector3)
local UGCValidatePoseDegFromXYPlane = game:DefineFastInt("UGCValidatePoseDegFromXYPlane", 20)
local UGCValidatePoseArmMinDegFromXVectorOnXYPlane = game:DefineFastInt("UGCValidatePoseArmMinDegFromXVectorOnXYPlane", -90)
local UGCValidatePoseArmMaxDegFromXVectorOnXYPlane = game:DefineFastInt("UGCValidatePoseArmMaxDegFromXVectorOnXYPlane", 30)
local UGCValidatePoseLegMinDegFromXVectorOnXYPlane = game:DefineFastInt("UGCValidatePoseLegMinDegFromXVectorOnXYPlane", -93)
local UGCValidatePoseLegMaxDegFromXVectorOnXYPlane = game:DefineFastInt("UGCValidatePoseLegMaxDegFromXVectorOnXYPlane", -60)
local Categories = { ValidationEnumsModule.UploadCategory.TORSO_AND_LIMBS }
local RequiredData = { ValidationEnumsModule.SharedDataMember.rootInstance }

local function validateAngleFromXYPlane(p1, AssetType, Vector, p2)
	-- upvalues: UGCValidatePoseDegFromXYPlane (copy), ErrorSourceStringsModule (copy)
	local Degrees = math.deg((math.acos((Vector:Dot(p2)))))
	
	if UGCValidatePoseDegFromXYPlane < Degrees then
		p1:fail(ErrorSourceStringsModule.Keys.Pose_AngleFromXYPlane, {
			assetName = AssetType.Name,
			angle = string.format("%d", Degrees),
			limit = string.format("%d", UGCValidatePoseDegFromXYPlane)
		})
	end
end

local function validateAngleFromWorldXVectorOnXYPlane(p1, AssetType, Vector, p2, UGCValidatePoseArmMinDegFromXVectorOnXYPlane, UGCValidatePoseArmMaxDegFromXVectorOnXYPlane)
	-- upvalues: ErrorSourceStringsModule (copy), PrettyPrintVector3Module (copy)
	local Degrees = math.deg((math.acos((Vector:Dot(p2)))))
	
	if not (Vector.Y > 0) then
		Degrees = -Degrees
	end
	if Degrees < UGCValidatePoseArmMinDegFromXVectorOnXYPlane or UGCValidatePoseArmMaxDegFromXVectorOnXYPlane < Degrees then
		p1:fail(ErrorSourceStringsModule.Keys.Pose_AngleOnXYPlane, {
			assetName = AssetType.Name,
			angle = string.format("%d", Degrees),
			xVector = PrettyPrintVector3Module(p2),
			minAngle = string.format("%d", UGCValidatePoseArmMinDegFromXVectorOnXYPlane),
			maxAngle = string.format("%d", UGCValidatePoseArmMaxDegFromXVectorOnXYPlane)
		})
	end
end

local function getAssetTypeFromUploadEnum(p1) --[[ Line: 76 | Recovered 1 call inlined by the compiler ]]
	return if p1.uploadEnum and p1.uploadEnum.assetType then p1.uploadEnum.assetType else nil
end

return {
	categories = Categories,
	requiredData = RequiredData,
	expectedFailures = {},
	run = function(p1, p2)
		-- upvalues: AssetCalculatorModule (copy), ErrorSourceStringsModule (copy), CanBeNormalizedModule (copy), validateAngleFromXYPlane (copy), UGCValidatePoseArmMinDegFromXVectorOnXYPlane (copy), UGCValidatePoseArmMaxDegFromXVectorOnXYPlane (copy), UGCValidatePoseLegMinDegFromXVectorOnXYPlane (copy), UGCValidatePoseLegMaxDegFromXVectorOnXYPlane (copy), validateAngleFromWorldXVectorOnXYPlane (copy), getAssetTypeFromUploadEnum (copy)
		local RootInstance = p2.rootInstance
		local AssetTypeFromUploadEnum = getAssetTypeFromUploadEnum(p2)
		
		if not AssetTypeFromUploadEnum then return end
		if AssetTypeFromUploadEnum ~= Enum.AssetType.LeftArm and AssetTypeFromUploadEnum ~= Enum.AssetType.RightArm and AssetTypeFromUploadEnum ~= Enum.AssetType.LeftLeg and AssetTypeFromUploadEnum ~= Enum.AssetType.RightLeg then return end
		local AssetCFrame = AssetCalculatorModule.calculateAssetCFrame(AssetTypeFromUploadEnum, RootInstance)
		
		if not AssetCFrame then
			p1:fail(ErrorSourceStringsModule.Keys.Pose_CFrameCalculationFailed, { assetName = AssetTypeFromUploadEnum.Name })
			
			return
		end
		local UnitDelta = AssetCFrame.YVector.Unit - Vector3.new(0, 0, 1) * AssetCFrame.YVector.Unit:Dot(Vector3.new(0, 0, 1))
		
		if not CanBeNormalizedModule(UnitDelta) then
			p1:fail(ErrorSourceStringsModule.Keys.Pose_PointingAlongZVector, { assetName = AssetTypeFromUploadEnum.Name })
			
			return
		end
		local Negated = -UnitDelta.Unit
		validateAngleFromXYPlane(p1, AssetTypeFromUploadEnum, Negated, -AssetCFrame.YVector.Unit)
		local v1: vector = if AssetTypeFromUploadEnum == Enum.AssetType.RightArm or AssetTypeFromUploadEnum == Enum.AssetType.RightLeg then Vector3.new(1, 0, 0) else Vector3.new(-1, -0, -0)
		local UGCValidatePoseArmMinDegFromXVectorOnXYPlane1 = nil
		local UGCValidatePoseArmMaxDegFromXVectorOnXYPlane1 = nil
		
		if AssetTypeFromUploadEnum == Enum.AssetType.RightArm or AssetTypeFromUploadEnum == Enum.AssetType.LeftArm then
			UGCValidatePoseArmMinDegFromXVectorOnXYPlane1 = UGCValidatePoseArmMinDegFromXVectorOnXYPlane
			UGCValidatePoseArmMaxDegFromXVectorOnXYPlane1 = UGCValidatePoseArmMaxDegFromXVectorOnXYPlane
		else
			UGCValidatePoseArmMinDegFromXVectorOnXYPlane1 = UGCValidatePoseLegMinDegFromXVectorOnXYPlane
			UGCValidatePoseArmMaxDegFromXVectorOnXYPlane1 = UGCValidatePoseLegMaxDegFromXVectorOnXYPlane
		end
		validateAngleFromWorldXVectorOnXYPlane(p1, AssetTypeFromUploadEnum, Negated, v1, UGCValidatePoseArmMinDegFromXVectorOnXYPlane1, UGCValidatePoseArmMaxDegFromXVectorOnXYPlane1)
	end
}