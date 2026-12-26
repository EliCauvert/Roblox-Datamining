-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local GetDiffBetweenOrientationsModule = require(Parent.util.getDiffBetweenOrientations)
local ValueToStringModule = require(Parent.util.valueToString)
local GetAllInstancesWithNameModule = require(Parent.util.getAllInstancesWithName)
local R15plusUtilsModule = require(Parent.util.R15plusUtils)
local Categories = {
	ValidationEnumsModule.UploadCategory.TORSO_AND_LIMBS,
	ValidationEnumsModule.UploadCategory.DYNAMIC_HEAD
}
local RequiredData = { ValidationEnumsModule.SharedDataMember.rootInstance }
local UGCValidationJointRotationMaximumHundredthPositionOffset = game:DefineFastInt("UGCValidationJointRotationMaximumHundredthPositionOffset", 1)
local UGCValidationJointRotationMaximumDegreeOrientationOffset = game:DefineFastInt("UGCValidationJointRotationMaximumDegreeOrientationOffset", 1)
local Map = {
	[Enum.AssetType.Torso] = {
		RightShoulderRigAttachment = CFrame.fromOrientation(0, 0, 0),
		LeftShoulderRigAttachment = CFrame.fromOrientation(0, math.pi, 0)
	},
	[Enum.AssetType.RightArm] = {
		RightShoulderRigAttachment = CFrame.fromOrientation(0, 0, -(math.pi / 2))
	},
	[Enum.AssetType.LeftArm] = {
		LeftShoulderRigAttachment = CFrame.fromOrientation(0, math.pi, -(math.pi / 2))
	}
}

return {
	categories = Categories,
	requiredData = RequiredData,
	fflag = R15plusUtilsModule.checkFlagEnabledForAllowHrd,
	run = function(p1, p2)
		-- upvalues: GetAllInstancesWithNameModule (copy), R15plusUtilsModule (copy), ErrorSourceStringsModule (copy), Map (copy), GetDiffBetweenOrientationsModule (copy), UGCValidationJointRotationMaximumDegreeOrientationOffset (copy), ValueToStringModule (copy), UGCValidationJointRotationMaximumHundredthPositionOffset (copy)
		local Config = {
			LeftShoulderRigAttachment = 0,
			RightShoulderRigAttachment = 0
		}
		
		for _, Attachment in GetAllInstancesWithNameModule(p2.rootInstance, R15plusUtilsModule.JointRotationName) do
			local Parent = Attachment.Parent
			p1:setReportingInstance(Attachment)
			
			if Attachment.ClassName ~= "Attachment" or not Parent:IsA("Attachment") then
				p1:fail(ErrorSourceStringsModule.Keys.JointRotAtt_WrongInstanceClass, { instPath = Attachment:GetFullName() })
				continue
			end
			if Config[Parent.Name] == nil then
				p1:fail(ErrorSourceStringsModule.Keys.JointRotAtt_UnrecognizedParent, { parentPath = Parent:GetFullName() })
			elseif Config[Parent.Name] == 1 then
				p1:fail(ErrorSourceStringsModule.Keys.JointRotAtt_MultipleAttachments, { parentPath = Parent:GetFullName() })
			else
				local Name = Parent.Name
				Config[Name] += 1
				
				if Map[p2.uploadEnum.assetType] ~= nil and Map[p2.uploadEnum.assetType][Parent.Name] ~= nil then
					local Entry = Map[p2.uploadEnum.assetType][Parent.Name]
					local AttachmentCFrame = Attachment.CFrame
					
					if UGCValidationJointRotationMaximumDegreeOrientationOffset < GetDiffBetweenOrientationsModule(Entry, AttachmentCFrame) then
						local _Vector3 = Vector3.new(Entry:ToOrientation())
						p1:fail(ErrorSourceStringsModule.Keys.JointRotAtt_Rotated, {
							instPath = Attachment:GetFullName(),
							expectedOrientation = ValueToStringModule((Vector3.new(math.deg(_Vector3.X), math.deg(_Vector3.Y), (math.deg(_Vector3.Z)))))
						})
					end
					if UGCValidationJointRotationMaximumHundredthPositionOffset / 100 < (AttachmentCFrame.Position - Vector3.new(0, 0, 0)).Magnitude then
						p1:fail(ErrorSourceStringsModule.Keys.JointRotAtt_Moved, {
							instPath = Attachment:GetFullName(),
							expectedPosition = ValueToStringModule(Vector3.new(0, 0, 0))
						})
					end
				end
			end
		end
	end
}