-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local TexturePackUtilsModule = require(Parent.util.TexturePackUtils)
local GetFFlagUGCValidateTexturePackModule = require(Parent.flags.getFFlagUGCValidateTexturePack)
local GetFFlagUGCValidateTexturePackOnRCCOnlyModule = require(Parent.flags.getFFlagUGCValidateTexturePackOnRCCOnly)
local GetFFlagUGCValidationAllowFullVaasModule = require(Parent.flags.getFFlagUGCValidationAllowFullVaas)
local Set = {
	Publish = true,
	Backend = true,
	InExpServer = true,
	Internal = true
}
local Set1 = { InExpServer = true, InExpClient = true }

return {
	categories = {
		ValidationEnumsModule.UploadCategory.TORSO_AND_LIMBS,
		ValidationEnumsModule.UploadCategory.DYNAMIC_HEAD,
		ValidationEnumsModule.UploadCategory.LAYERED_CLOTHING,
		ValidationEnumsModule.UploadCategory.EYEBROW_EYELASH,
		ValidationEnumsModule.UploadCategory.RIGID_ACCESSORY
	},
	requiredData = {},
	expectedFailures = {},
	run = function(p1, p2)
		-- upvalues: GetFFlagUGCValidateTexturePackModule (copy), Set1 (copy), GetFFlagUGCValidationAllowFullVaasModule (copy), ValidationEnumsModule (copy), Set (copy), GetFFlagUGCValidateTexturePackOnRCCOnlyModule (copy), TexturePackUtilsModule (copy), ErrorSourceStringsModule (copy), UGCValidationService (copy)
		if not GetFFlagUGCValidateTexturePackModule() then return end
		local RootInstance = p2.rootInstance
		local ConsumerConfig = p2.consumerConfig
		
		if Set1[ConsumerConfig.source] == true then return end
		local IsVaaS = GetFFlagUGCValidationAllowFullVaasModule() and ConsumerConfig.isVaaS
		local IsValidationEnvMatch: boolean = if IsVaaS then ConsumerConfig.validationEnv == ValidationEnumsModule.ValidationEnv.Backend else Set[ConsumerConfig.source] == true
		local UploadCategory = p2.uploadCategory
		local IsUploadCategoryMatch: boolean = UploadCategory == ValidationEnumsModule.UploadCategory.TORSO_AND_LIMBS or UploadCategory == ValidationEnumsModule.UploadCategory.DYNAMIC_HEAD
		
		if GetFFlagUGCValidateTexturePackOnRCCOnlyModule() then
			if IsValidationEnvMatch then
				for _, Value in TexturePackUtilsModule.findSurfaceAppearancesMissingTexturePacks(RootInstance, IsUploadCategoryMatch) do
					p1:fail(ErrorSourceStringsModule.Keys.TexturePackInvalidURL, { SurfaceAppearanceName = Value:GetFullName() }, Value)
				end
			end
		else
			for _, Value1 in TexturePackUtilsModule.findSurfaceAppearancesMissingTexturePacks(RootInstance, IsUploadCategoryMatch) do
				p1:fail(ErrorSourceStringsModule.Keys.TexturePackInvalidURL, { SurfaceAppearanceName = Value1:GetFullName() }, Value1)
			end
		end
		for _, Object in TexturePackUtilsModule.findSurfaceAppearancesWithTexturePacks(RootInstance) do
			local Success, Result = pcall(function()
				-- upvalues: UGCValidationService (upval), Object (copy)
				return UGCValidationService:DoesSurfaceAppearanceMatchTexturePackAsync(Object)
			end)
			
			if not Success then
				if IsValidationEnvMatch then
					p1:forceError(`Failed to download TexturePack for SurfaceAppearance '{Object:GetFullName()}'.`)
				end
				p1:fail(ErrorSourceStringsModule.Keys.TexturePack_DownloadFailed, { SurfaceAppearanceName = Object:GetFullName() }, Object)
			elseif not Result then
				p1:fail(ErrorSourceStringsModule.Keys.TexturePack_Mismatch, { SurfaceAppearanceName = Object:GetFullName() }, Object)
			end
		end
	end
}