-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local WrapTargetCageUVReferenceValuesModule = require(Parent.WrapTargetCageUVReferenceValues)

return {
	categories = {
		ValidationEnumsModule.UploadCategory.TORSO_AND_LIMBS,
		ValidationEnumsModule.UploadCategory.DYNAMIC_HEAD
	},
	requiredData = { ValidationEnumsModule.SharedDataMember.outerCagesData },
	conditionalData = {},
	expectedFailures = {},
	run = function(p1, p2)
		-- upvalues: WrapTargetCageUVReferenceValuesModule (copy), UGCValidationService (copy), ErrorSourceStringsModule (copy)
		for PartName, Value in p2.outerCagesData do
			local WrapTargetCageUVReferenceValuesModuleEntry = WrapTargetCageUVReferenceValuesModule[PartName]
			
			if WrapTargetCageUVReferenceValuesModuleEntry and not UGCValidationService:ValidateEditableMeshUVValuesInReference(WrapTargetCageUVReferenceValuesModuleEntry, Value.editable) then
				p1:fail(ErrorSourceStringsModule.Keys.CageUV_InvalidUVValue, { partName = PartName })
			end
		end
	end
}