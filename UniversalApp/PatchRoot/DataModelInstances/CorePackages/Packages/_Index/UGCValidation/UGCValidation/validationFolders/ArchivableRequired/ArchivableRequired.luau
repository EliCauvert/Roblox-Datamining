-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local Parent = script.Parent.Parent.Parent
local ConstantsModule = require(Parent.Constants)
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)

local function collectAllInstances(EntrypointInput)
	local List = {}
	
	for _, Value in EntrypointInput do
		local AllSelectedInstances = {}
		
		if typeof(Value) == "Instance" then
			table.insert(AllSelectedInstances, Value)
		elseif typeof(Value) == "table" and Value.allSelectedInstances ~= nil then
			AllSelectedInstances = Value.allSelectedInstances
		end
		for _, AllSelectedInstance in AllSelectedInstances do
			table.insert(List, AllSelectedInstance)
			
			for _, Descendant in AllSelectedInstance:GetDescendants() do
				table.insert(List, Descendant)
			end
		end
	end
	return List
end

return {
	categories = ConstantsModule.AllUploadCategories,
	requiredData = { ValidationEnumsModule.SharedDataMember.entrypointInput },
	fflag = require(Parent.flags.getEngineFeatureEngineUGCValidateInstanceTreesEquivalent),
	run = function(p1, p2)
		-- upvalues: collectAllInstances (copy), ErrorSourceStringsModule (copy), ConstantsModule (copy)
		for _, Value in collectAllInstances(p2.entrypointInput) do
			if Value.Archivable == false then
				p1:fail(ErrorSourceStringsModule.Keys.PropertyValueInvalid, {
					PropertyName = "Archivable",
					ExpectedValue = "true",
					InstancePath = Value:GetFullName(),
					ComparisonMethod = ConstantsModule.COMPARISON_METHODS.EXACT_EQ
				})
			end
		end
	end
}