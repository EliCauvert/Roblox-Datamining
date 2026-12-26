-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local GetAllInstancesIsAModule = require(Parent.util.getAllInstancesIsA)
local GetAllInstancesWithNameModule = require(Parent.util.getAllInstancesWithName)
local R15plusUtilsModule = require(Parent.util.R15plusUtils)

return {
	categories = {
		ValidationEnumsModule.UploadCategory.TORSO_AND_LIMBS,
		ValidationEnumsModule.UploadCategory.DYNAMIC_HEAD
	},
	requiredData = { ValidationEnumsModule.SharedDataMember.rootInstance },
	fflag = R15plusUtilsModule.checkFlagEnabledForAllowHrd,
	run = function(p1, p2)
		-- upvalues: GetAllInstancesIsAModule (copy), R15plusUtilsModule (copy), GetAllInstancesWithNameModule (copy), ErrorSourceStringsModule (copy)
		for _, Value in GetAllInstancesIsAModule(p2.rootInstance, "MeshPart") do
			p1:setReportingInstance(Value)
			
			for AttName, Value1 in R15plusUtilsModule.getNameWhitelistOfClassInSchema(R15plusUtilsModule.getAvatarBoneSchema(Value.Name), "Attachment") do
				if Value1 then
					local AllInstancesWithNameModule = GetAllInstancesWithNameModule(Value, AttName)
					
					if #AllInstancesWithNameModule ~= 1 or AllInstancesWithNameModule[1].ClassName ~= "Attachment" then
						p1:fail(ErrorSourceStringsModule.Keys.MissingRequiredAttachment, { attName = AttName, partName = Value.Name })
					end
				end
			end
		end
	end
}