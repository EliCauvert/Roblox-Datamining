-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local Categories = {
	ValidationEnumsModule.UploadCategory.TORSO_AND_LIMBS,
	ValidationEnumsModule.UploadCategory.DYNAMIC_HEAD
}
local RequiredData = { ValidationEnumsModule.SharedDataMember.renderMeshesData }
local ConditionalData = { ValidationEnumsModule.SharedDataMember.outerCagesData }

local function checkTriangleArea(p1, EditableMesh, MeshName)
	-- upvalues: UGCValidationService (copy), ErrorSourceStringsModule (copy)
	if not UGCValidationService:ValidateEditableMeshTriangleArea(EditableMesh) then
		p1:fail(ErrorSourceStringsModule.Keys.MeshGeometry_ZeroAreaTriangle, { meshName = MeshName })
	end
end

return {
	categories = Categories,
	requiredData = RequiredData,
	conditionalData = ConditionalData,
	expectedFailures = {},
	run = function(p1, p2)
		-- upvalues: UGCValidationService (copy), ErrorSourceStringsModule (copy)
		for MeshName, Value in p2.renderMeshesData do
			if not UGCValidationService:ValidateEditableMeshTriangleArea(Value.editable) then
				p1:fail(ErrorSourceStringsModule.Keys.MeshGeometry_ZeroAreaTriangle, { meshName = MeshName })
			end
		end
		if p2.outerCagesData then
			for i, Value1 in p2.outerCagesData do
				local Text = i .. "OuterCage"
				
				if not UGCValidationService:ValidateEditableMeshTriangleArea(Value1.editable) then
					p1:fail(ErrorSourceStringsModule.Keys.MeshGeometry_ZeroAreaTriangle, { meshName = Text })
				end
			end
		end
	end
}