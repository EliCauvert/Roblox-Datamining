-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.1ms ]]

local Parent = script.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local GetFFlagUGCValidateAQSRequiresOnlySummaryModule = require(Parent.flags.getFFlagUGCValidateAQSRequiresOnlySummary)
local ValidationFolders = Parent.validationFolders
local AssetQualityFolders = Parent.assetQualityFolders
local T = {}
local List = {
	ValidationEnumsModule.SharedDataMember.aqsSummaryData,
	ValidationEnumsModule.SharedDataMember.renderMeshesData,
	ValidationEnumsModule.SharedDataMember.innerCagesData,
	ValidationEnumsModule.SharedDataMember.outerCagesData,
	ValidationEnumsModule.SharedDataMember.meshTextures
}
local T1 = {}

for _, Value in ValidationEnumsModule.ValidationModule do
	T1[Value] = ValidationFolders
end
for _, Value1 in ValidationEnumsModule.AssetQualityCheck do
	T1[Value1] = AssetQualityFolders
end
local T2 = {}

for i, Value2 in ValidationEnumsModule do
	T2[i] = {}
	
	if typeof(Value2) == "table" then
		for i1, _ in Value2 do
			T2[i][i1] = true
		end
	end
end
local function tableOnlyHasExistingEnums(ChildName, Categories, Str)
	-- upvalues: T2 (copy)
	if typeof(Categories) ~= "table" then
		error(`Invalid config option {Str} inside of {ChildName} - expected to be table`)
	end
	for _, Category in Categories do
		if not T2[Str][Category] then
			error(`Invalid config option {Category} in {Str} inside of {ChildName}`)
		end
	end
end

local function defaultFlagCheck(): boolean
	return true
end

local function defaultShadowCheck(): boolean
	return false
end

local AllModules = {}

for ChildName, Value3 in T1 do
	local Child = Value3:FindFirstChild(ChildName)
	
	if Child == nil then
		error(`{ChildName} validation folder is missing from {Value3.Name}`)
	end
	local ChildName1 = Child:FindFirstChild(ChildName)
	
	if ChildName1 == nil or not ChildName1:IsA("ModuleScript") then
		error(`{ChildName}.lua validation file is missing from {Value3.Name}/{ChildName}`)
	end
	local Module = require(ChildName1)
	
	for i1, Value4 in Module do
		if typeof(i1) ~= "string" then
			error(`{ChildName}.lua contains non-string key {tostring(i1)}`)
		elseif not T2.ValidationConfig[i1] then
			error(`{ChildName}.lua contains unexpected member {i1}. Check for typos or add an extra ValidationEnums.ValidationConfig`)
		end
	end
	Module.fflag = Module.fflag or defaultFlagCheck
	Module.shadowFlag = Module.shadowFlag or defaultShadowCheck
	Module.categories = Module.categories or {}
	Module.requiredData = Module.requiredData or {}
	Module.conditionalData = Module.conditionalData or {}
	Module.prereqTests = Module.prereqTests or {}
	Module.expectedFailures = Module.expectedFailures or {}
	Module.knownAqsUserErrors = Module.knownAqsUserErrors or {}
	Module.isAssetQualityModule = Value3 == AssetQualityFolders
	
	if Module.isAssetQualityModule then
		for _, Value4 in if GetFFlagUGCValidateAQSRequiresOnlySummaryModule() then { ValidationEnumsModule.SharedDataMember.aqsSummaryData } else List do
			if not table.find(Module.requiredData, Value4) then
				table.insert(Module.requiredData, Value4)
			end
		end
	end
	if Module.run == nil or typeof(Module.run) ~= "function" then
		error(`Missing module run function in {ChildName}`)
	end
	setmetatable(Module, {
		__index = function(_, p1)
			-- upvalues: ChildName (copy)
			error(`Invalid ValidationConfig {p1} used on the module {ChildName}`)
		end
	})
	
	if typeof(Module.fflag) ~= "function" or typeof(Module.fflag()) ~= "boolean" then
		error(`Invalid FFlag config in {ChildName}`)
	end
	if typeof(Module.shadowFlag) ~= "function" or typeof(Module.shadowFlag()) ~= "boolean" then
		error(`Invalid shadowFlag config in {ChildName}`)
	end
	tableOnlyHasExistingEnums(ChildName, Module.categories, "UploadCategory")
	tableOnlyHasExistingEnums(ChildName, Module.requiredData, "SharedDataMember")
	tableOnlyHasExistingEnums(ChildName, Module.conditionalData, "SharedDataMember")
	tableOnlyHasExistingEnums(ChildName, Module.prereqTests, "ValidationModule")
	AllModules[ChildName] = Module
end
T.allModules = AllModules

function T.getValidationModule(p1)
	-- upvalues: AllModules (copy)
	if AllModules[p1] == nil then
		error(`{p1} does not exist in the preload table.`)
	end
	return AllModules[p1]
end

return T