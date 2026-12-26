-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script.Parent.Parent.Parent
local ConstantsModule = require(Parent.Constants)
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)

return {
	categories = ConstantsModule.AllAssetUploadCategoriesIncludingMakeup,
	requiredData = {
		ValidationEnumsModule.SharedDataMember.rootInstance,
		ValidationEnumsModule.SharedDataMember.consumerConfig
	},
	fflag = require(Parent.flags.getFFlagUGCValidateBackendContentNotEditable),
	expectedFailures = {},
	run = function(p1, p2)
		-- upvalues: ValidationEnumsModule (copy), ConstantsModule (copy), ErrorSourceStringsModule (copy)
		if p2.consumerConfig.consumerEnv == ValidationEnumsModule.ConsumerEnv.IEC then return end
		local Descendants = p2.rootInstance:GetDescendants()
		table.insert(Descendants, p2.rootInstance)
		
		for _, Descendant in Descendants do
			local ContentTypedPropertiesByClassEntry = ConstantsModule.CONTENT_TYPED_PROPERTIES_BY_CLASS[Descendant.ClassName]
			
			if ContentTypedPropertiesByClassEntry then
				for _, FieldName in ContentTypedPropertiesByClassEntry do
					if Descendant[FieldName].Object ~= nil then
						p1:fail(ErrorSourceStringsModule.Keys.ContentNotEditable, {
							InstanceFullName = Descendant:GetFullName(),
							FieldName = FieldName
						})
					end
				end
			end
		end
	end
}