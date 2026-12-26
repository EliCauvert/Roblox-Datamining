-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local GetAllInstancesIsAModule = require(Parent.util.getAllInstancesIsA)
local Vector3UtilsModule = require(Parent.util.Vector3Utils)
local ValueToStringModule = require(Parent.util.valueToString)
local CFrameUtilsModule = require(Parent.util.CFrameUtils)
local GetDiffBetweenOrientationsModule = require(Parent.util.getDiffBetweenOrientations)
local Categories = {
	ValidationEnumsModule.UploadCategory.TORSO_AND_LIMBS,
	ValidationEnumsModule.UploadCategory.DYNAMIC_HEAD
}
local RequiredData = {
	ValidationEnumsModule.SharedDataMember.rootInstance,
	ValidationEnumsModule.SharedDataMember.renderMeshesData
}
local UGCValidationService = game:GetService("UGCValidationService")
local UGCValidationTposeShoulderDegreeOffsetThreshold = game:DefineFastInt("UGCValidationTposeShoulderDegreeOffsetThreshold", 30)
local UGCValidationTposeElbowDegreeOffsetThreshold = game:DefineFastInt("UGCValidationTposeElbowDegreeOffsetThreshold", 30)
local UGCValidationTposeWristDegreeOffsetThreshold = game:DefineFastInt("UGCValidationTposeWristDegreeOffsetThreshold", 30)
local UGCValidationTposeClavicleDegreeOffsetThreshold = game:DefineFastInt("UGCValidationTposeClavicleDegreeOffsetThreshold", 30)
local UGCValidationTposeFingerDegreeOffsetThreshold = game:DefineFastInt("UGCValidationTposeFingerDegreeOffsetThreshold", 30)
local UGCValidationTposeGeneralDegreeOffsetThreshold = game:DefineFastInt("UGCValidationTposeGeneralDegreeOffsetThreshold", 30)
local UGCValidationTposePositionOffsetPercentThresholdRatio = game:DefineFastInt("UGCValidationTposePositionOffsetPercentThreshold", 40) / 100
local Map = {
	[Enum.RigLabel.LeftShoulder] = UGCValidationTposeShoulderDegreeOffsetThreshold,
	[Enum.RigLabel.RightShoulder] = UGCValidationTposeShoulderDegreeOffsetThreshold,
	[Enum.RigLabel.LeftElbow] = UGCValidationTposeElbowDegreeOffsetThreshold,
	[Enum.RigLabel.RightElbow] = UGCValidationTposeElbowDegreeOffsetThreshold,
	[Enum.RigLabel.LeftWrist] = UGCValidationTposeWristDegreeOffsetThreshold,
	[Enum.RigLabel.RightWrist] = UGCValidationTposeWristDegreeOffsetThreshold,
	[Enum.RigLabel.LeftClavicle] = UGCValidationTposeClavicleDegreeOffsetThreshold,
	[Enum.RigLabel.RightClavicle] = UGCValidationTposeClavicleDegreeOffsetThreshold
}

local function checkJointTposeAdjustment(p1, Label, TposeAdjustment, RootInstance, ScaledOriginalSize: number, DegLimit)
	-- upvalues: UGCValidationService (copy), GetDiffBetweenOrientationsModule (copy), ErrorSourceStringsModule (copy), CFrameUtilsModule (copy), Vector3UtilsModule (copy), ValueToStringModule (copy)
	local ExpectedTposeRotation = UGCValidationService:GetExpectedTposeRotation(Label, RootInstance)
	
	if DegLimit < GetDiffBetweenOrientationsModule(TposeAdjustment.Rotation, ExpectedTposeRotation) then
		p1:fail(ErrorSourceStringsModule.Keys.HrdTposeRotation, {
			jointName = Label.Name,
			degLimit = DegLimit,
			expectedOrientation = CFrameUtilsModule.getRotationString(ExpectedTposeRotation)
		})
	end
	if not Vector3UtilsModule.isInRange(TposeAdjustment.Position, ScaledOriginalSize * -1, ScaledOriginalSize) then
		p1:fail(ErrorSourceStringsModule.Keys.HrdTposePosition, {
			jointName = Label.Name,
			offsetLimit = ValueToStringModule(ScaledOriginalSize)
		})
	end
end

return {
	categories = Categories,
	requiredData = RequiredData,
	fflag = require(Parent.flags.getEngineFeatureEngineUGCValidateTPoseAdjustment),
	run = function(p1, p2)
		-- upvalues: GetAllInstancesIsAModule (copy), UGCValidationTposePositionOffsetPercentThresholdRatio (copy), checkJointTposeAdjustment (copy), Map (copy), UGCValidationTposeGeneralDegreeOffsetThreshold (copy), UGCValidationTposeFingerDegreeOffsetThreshold (copy)
		local RootInstance = p2.rootInstance
		
		for _, Object in GetAllInstancesIsAModule(RootInstance, "MeshPart") do
			local HumanoidRigDescription = Object:FindFirstChildWhichIsA("HumanoidRigDescription")
			
			if HumanoidRigDescription ~= nil then
				p1:setReportingInstance(Object)
				local RenderMeshes = p2.renderMeshesData[Object.Name]
				local ScaledOriginalSize = RenderMeshes.originalSize * RenderMeshes.scale * UGCValidationTposePositionOffsetPercentThresholdRatio
				
				for _, ContainedJointLabel in HumanoidRigDescription:GetContainedJointLabels(Object.Name) do
					if HumanoidRigDescription:GetJoint(ContainedJointLabel) then
						checkJointTposeAdjustment(p1, ContainedJointLabel, HumanoidRigDescription:GetTposeAdjustment(ContainedJointLabel), RootInstance, ScaledOriginalSize, Map[ContainedJointLabel] or UGCValidationTposeGeneralDegreeOffsetThreshold)
					end
				end
				local DigitsRigDescription = Object:FindFirstChildWhichIsA("DigitsRigDescription")
				
				if DigitsRigDescription ~= nil then
					for _, JointLabel in DigitsRigDescription:GetJointLabels() do
						if DigitsRigDescription:GetJoint(JointLabel) then
							checkJointTposeAdjustment(p1, JointLabel, DigitsRigDescription:GetTposeAdjustment(JointLabel), RootInstance, ScaledOriginalSize, Map[JointLabel] or UGCValidationTposeFingerDegreeOffsetThreshold)
						end
					end
				end
			end
		end
	end
}