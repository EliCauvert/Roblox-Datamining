-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent
local ConstantsModule = require(Parent.Constants)
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)

return {
	fflag = require(Parent.flags.getEngineFeatureEngineUGCValidationConsolidateAccessorySkinning),
	categories = {
		ValidationEnumsModule.UploadCategory.LAYERED_CLOTHING,
		ValidationEnumsModule.UploadCategory.EYEBROW_EYELASH
	},
	requiredData = { ValidationEnumsModule.SharedDataMember.renderMeshesData },
	run = function(p1, p2)
		-- upvalues: UGCValidationService (copy), ConstantsModule (copy), ErrorSourceStringsModule (copy)
		local Handle = p2.rootInstance:FindFirstChild("Handle")
		local Handle1 = p2.renderMeshesData.Handle
		
		if Handle == nil or Handle1 == nil then
			error("Schema should have ensured data exists for handle")
		end
		local BoneNames = {}
		
		for _, Bone in Handle1.editable:GetBones() do
			table.insert(BoneNames, Handle1.editable:GetBoneName(Bone))
		end
		local JointNames = {
			UGCValidationService:GetSkinnedJointNamesFromEditableMesh(Handle1.editable)
		}
		local EditableMeshSkinningTransferJointsInfo = UGCValidationService:GetEditableMeshSkinningTransferJointsInfo(Handle1.editable)
		local WrapLayer = Handle:FindFirstChildOfClass("WrapLayer")
		assert(WrapLayer, "WrapLayer not found on handle")
		local IsAutoSkinMatch = WrapLayer.AutoSkin == Enum.WrapLayerAutoSkin.EnabledOverride
		p1:setReportingInstance(Handle)
		
		for RequiredJointName, BoneName in BoneNames do
			if ConstantsModule.ALLOWED_SKINNING_TRANSFER_JOINT_NAMES[BoneName] then
				if not IsAutoSkinMatch then
					p1:fail(ErrorSourceStringsModule.Keys.AccessorySkinning_TransferJointWithoutAutoSkin, { jointName = BoneName })
				end
			elseif not ConstantsModule.R15_STANDARD_JOINT_NAMES[BoneName] then
				p1:fail(ErrorSourceStringsModule.Keys.AccessorySkinning_ExtraJoint, { jointName = BoneName })
			end
		end
		for RequiredJointName, Value in EditableMeshSkinningTransferJointsInfo do
			if not Value then
				p1:fail(ErrorSourceStringsModule.Keys.AccessorySkinning_WeightNotFull)
				break
			end
		end
		if ConstantsModule.SkinningTransferRequiredTypes[p2.uploadEnum.assetType] then
			if not IsAutoSkinMatch then
				p1:fail(ErrorSourceStringsModule.Keys.AccessorySkinning_RequiredSkinningTransfer, { assetType = p2.uploadEnum.assetType.Name })
			end
			for RequiredJointName, _ in ConstantsModule.ALLOWED_SKINNING_TRANSFER_JOINT_NAMES do
				if table.find(JointNames, RequiredJointName) == nil then
					p1:fail(ErrorSourceStringsModule.Keys.AccessorySkinning_MissingTransferJoint, {
						assetType = p2.uploadEnum.assetType.Name,
						requiredJointName = RequiredJointName
					})
				end
			end
			for _, JointName in JointNames do
				if ConstantsModule.R15_STANDARD_JOINT_NAMES[JointName] then
					local List = {}
					
					for i, _ in ConstantsModule.ALLOWED_SKINNING_TRANSFER_JOINT_NAMES do
						table.insert(List, i)
					end
					p1:fail(ErrorSourceStringsModule.Keys.AccessorySkinning_NotLeaderOrFollower, {
						jointName = JointName,
						validJointNameList = table.concat(List, ", ")
					})
				end
			end
		end
	end
}