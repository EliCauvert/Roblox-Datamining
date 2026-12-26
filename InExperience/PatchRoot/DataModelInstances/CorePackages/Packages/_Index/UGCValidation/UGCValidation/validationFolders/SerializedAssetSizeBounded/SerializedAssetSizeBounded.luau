-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local SerializationService = game:GetService("SerializationService")
local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent
local ConstantsModule = require(Parent.Constants)
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local GetFFlagUGCValidateSerializedAssetSizeBoundedModule = require(Parent.flags.getFFlagUGCValidateSerializedAssetSizeBounded)
local GetEngineFeatureEngineUGCValidateSerializeExcludeCollisionPhysicsModule = require(Parent.flags.getEngineFeatureEngineUGCValidateSerializeExcludeCollisionPhysics)
local GetFIntUGCValidateMaxSerializedAssetSizeBytesDefaultModule = require(Parent.flags.getFIntUGCValidateMaxSerializedAssetSizeBytesDefault)
local GetFIntUGCValidateMaxSerializedAssetSizeBytesTorsoAndLimbsModule = require(Parent.flags.getFIntUGCValidateMaxSerializedAssetSizeBytesTorsoAndLimbs)
local GetFIntUGCValidateMaxSerializedAssetSizeBytesDynamicHeadModule = require(Parent.flags.getFIntUGCValidateMaxSerializedAssetSizeBytesDynamicHead)
local GetFIntUGCValidateMaxSerializedAssetSizeBytesLayeredClothingModule = require(Parent.flags.getFIntUGCValidateMaxSerializedAssetSizeBytesLayeredClothing)
local Map = {
	[ValidationEnumsModule.UploadCategory.TORSO_AND_LIMBS] = GetFIntUGCValidateMaxSerializedAssetSizeBytesTorsoAndLimbsModule,
	[ValidationEnumsModule.UploadCategory.DYNAMIC_HEAD] = GetFIntUGCValidateMaxSerializedAssetSizeBytesDynamicHeadModule,
	[ValidationEnumsModule.UploadCategory.LAYERED_CLOTHING] = GetFIntUGCValidateMaxSerializedAssetSizeBytesLayeredClothingModule,
	[ValidationEnumsModule.UploadCategory.EYEBROW_EYELASH] = GetFIntUGCValidateMaxSerializedAssetSizeBytesLayeredClothingModule,
	[ValidationEnumsModule.UploadCategory.RIGID_ACCESSORY] = require(Parent.flags.getFIntUGCValidateMaxSerializedAssetSizeBytesRigidAccessory)
}

return {
	categories = ConstantsModule.AllAssetUploadCategories,
	requiredData = {
		ValidationEnumsModule.SharedDataMember.entrypointInput,
		ValidationEnumsModule.SharedDataMember.uploadCategory,
		ValidationEnumsModule.SharedDataMember.consumerConfig
	},
	fflag = GetFFlagUGCValidateSerializedAssetSizeBoundedModule,
	run = function(p1, p2)
		-- upvalues: ValidationEnumsModule (copy), GetEngineFeatureEngineUGCValidateSerializeExcludeCollisionPhysicsModule (copy), UGCValidationService (copy), SerializationService (copy), Map (copy), GetFIntUGCValidateMaxSerializedAssetSizeBytesDefaultModule (copy), ErrorSourceStringsModule (copy)
		if p2.consumerConfig.consumerEnv ~= ValidationEnumsModule.ConsumerEnv.Backend then return end
		local SerializedSizeExcludingCollisionAsync = if GetEngineFeatureEngineUGCValidateSerializeExcludeCollisionPhysicsModule() then UGCValidationService:GetSerializedSizeExcludingCollisionAsync(p2.entrypointInput) else buffer.len(SerializationService:SerializeInstancesAsync(p2.entrypointInput))
		local v1 = (Map[p2.uploadCategory] or GetFIntUGCValidateMaxSerializedAssetSizeBytesDefaultModule)()
		
		if v1 < SerializedSizeExcludingCollisionAsync then
			p1:fail(ErrorSourceStringsModule.Keys.SerializedAssetTooLarge, {
				sizeBytes = tostring(SerializedSizeExcludingCollisionAsync),
				maxSizeBytes = tostring(v1)
			})
		end
	end
}