-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent
local ConstantsModule = require(Parent.Constants)
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local GetFIntUniqueUVToleranceModule = require(Parent.flags.getFIntUniqueUVTolerance)

return {
	categories = {
		ValidationEnumsModule.UploadCategory.TORSO_AND_LIMBS,
		ValidationEnumsModule.UploadCategory.DYNAMIC_HEAD
	},
	requiredData = { ValidationEnumsModule.SharedDataMember.outerCagesData },
	conditionalData = {},
	expectedFailures = {},
	run = function(p1, p2)
		-- upvalues: ConstantsModule (copy), UGCValidationService (copy), GetFIntUniqueUVToleranceModule (copy), ErrorSourceStringsModule (copy)
		for PartName, Value in p2.outerCagesData do
			local WrapTargetCageMeshUvCount = ConstantsModule.WRAP_TARGET_CAGE_MESH_UV_COUNTS[PartName]
			
			if WrapTargetCageMeshUvCount then
				local EditableMeshUniqueUVCount = UGCValidationService:CalculateEditableMeshUniqueUVCount(Value.editable)
				
				if GetFIntUniqueUVToleranceModule() < math.abs(EditableMeshUniqueUVCount - WrapTargetCageMeshUvCount) then
					p1:fail(ErrorSourceStringsModule.Keys.CageUV_IncorrectUVCount, {
						partName = PartName,
						requiredUVCount = tostring(WrapTargetCageMeshUvCount),
						actualUVCount = tostring(EditableMeshUniqueUVCount)
					})
				end
			end
		end
	end
}