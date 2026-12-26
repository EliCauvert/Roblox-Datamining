-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local GetAllInstancesIsAModule = require(Parent.util.getAllInstancesIsA)
local R15plusUtilsModule = require(Parent.util.R15plusUtils)
local Vector3UtilsModule = require(Parent.util.Vector3Utils)
local CFrameUtilsModule = require(Parent.util.CFrameUtils)
local UGCValidationBoneCFrameBoundsMultiplierHundredths = game:DefineFastInt("UGCValidationBoneCFrameBoundsMultiplierHundredths", 110)
local Categories = {
	ValidationEnumsModule.UploadCategory.TORSO_AND_LIMBS,
	ValidationEnumsModule.UploadCategory.DYNAMIC_HEAD
}
local RequiredData = {
	ValidationEnumsModule.SharedDataMember.rootInstance,
	ValidationEnumsModule.SharedDataMember.renderMeshesData
}
local CheckFlagEnabledForAllowHrd = R15plusUtilsModule.checkFlagEnabledForAllowHrd
local UGCValidationMinimumJointDistanceHundredthsRatio = game:DefineFastInt("UGCValidationMinimumJointDistanceHundredths", 5) / 100

return {
	categories = Categories,
	requiredData = RequiredData,
	fflag = CheckFlagEnabledForAllowHrd,
	run = function(p1, p2)
		-- upvalues: UGCValidationBoneCFrameBoundsMultiplierHundredths (copy), GetAllInstancesIsAModule (copy), Vector3UtilsModule (copy), ErrorSourceStringsModule (copy), CFrameUtilsModule (copy), UGCValidationMinimumJointDistanceHundredthsRatio (copy)
		local UGCValidationBoneCFrameBoundsMultiplierHundredthsRatio = UGCValidationBoneCFrameBoundsMultiplierHundredths / 100
		
		for _, Value in GetAllInstancesIsAModule(p2.rootInstance, "MeshPart") do
			local RenderMeshes = p2.renderMeshesData[Value.Name]
			
			if RenderMeshes then
				local OriginalSizeRatio = RenderMeshes.originalSize * RenderMeshes.scale * UGCValidationBoneCFrameBoundsMultiplierHundredthsRatio / 2
				local Inverted = Value.CFrame:Inverse()
				
				for _, Object in GetAllInstancesIsAModule(Value, "Bone") do
					p1:setReportingInstance(Object)
					
					if not Vector3UtilsModule.isInRange((Inverted * Object.WorldCFrame).Position, -OriginalSizeRatio, OriginalSizeRatio) then
						p1:fail(ErrorSourceStringsModule.Keys.HrdBone_OutOfBounds, { bonePath = Object:GetFullName(), partName = Value.Name })
					end
					if not CFrameUtilsModule.fuzzyEq(Object.Transform, CFrame.identity) then
						p1:fail(ErrorSourceStringsModule.Keys.HrdBone_TransformNotIdentity, { bonePath = Object:GetFullName() })
					end
					if Object.Parent:IsA("Bone") and Object.Position.Magnitude < UGCValidationMinimumJointDistanceHundredthsRatio then
						p1:fail(ErrorSourceStringsModule.Keys.HrdBone_TooCloseToParent, { bonePath = Object:GetFullName() })
					end
				end
			end
		end
	end
}