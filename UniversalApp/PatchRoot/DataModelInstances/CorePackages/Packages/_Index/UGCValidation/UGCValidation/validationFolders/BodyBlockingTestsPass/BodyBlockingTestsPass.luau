-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local FloatEqualsModule = require(Parent.util.floatEquals)
local Categories = {
	ValidationEnumsModule.UploadCategory.TORSO_AND_LIMBS,
	ValidationEnumsModule.UploadCategory.DYNAMIC_HEAD,
	ValidationEnumsModule.UploadCategory.FULL_BODY
}
local RequiredData = {
	ValidationEnumsModule.SharedDataMember.rootInstance,
	ValidationEnumsModule.SharedDataMember.renderMeshesData
}

local function validateMeshMin(p1, OriginalSize, MeshName)
	-- upvalues: FloatEqualsModule (copy), ErrorSourceStringsModule (copy)
	local List = {}
	
	for _, Value in { "X", "Y", "Z" } do
		if FloatEqualsModule(OriginalSize[Value], 0, 0.0001) then
			table.insert(List, "Size on " .. Value .. " axis is zero")
		end
	end
	if #List > 0 then
		p1:fail(ErrorSourceStringsModule.Keys.BodyBlocking_ZeroMeshSize, { meshName = MeshName, details = table.concat(List, ". ") })
	end
end

return {
	categories = Categories,
	requiredData = RequiredData,
	expectedFailures = {},
	run = function(p2, p3)
		-- upvalues: validateMeshMin (copy)
		for i, Value in p3.renderMeshesData do
			validateMeshMin(p2, Value.originalSize, i)
		end
	end
}