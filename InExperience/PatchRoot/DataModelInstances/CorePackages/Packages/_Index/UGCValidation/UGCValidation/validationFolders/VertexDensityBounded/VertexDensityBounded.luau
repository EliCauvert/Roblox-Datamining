-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local GetFIntUGCValidationVertexDensityThresholdModule = require(Parent.flags.getFIntUGCValidationVertexDensityThreshold)

return {
	categories = {
		ValidationEnumsModule.UploadCategory.LAYERED_CLOTHING,
		ValidationEnumsModule.UploadCategory.EYEBROW_EYELASH
	},
	requiredData = { ValidationEnumsModule.SharedDataMember.renderMeshesData },
	expectedFailures = {},
	run = function(p1, p2)
		-- upvalues: UGCValidationService (copy), GetFIntUGCValidationVertexDensityThresholdModule (copy), ErrorSourceStringsModule (copy)
		for _, Value in p2.renderMeshesData do
			local EditableMeshMaxNearbyVerticesCollisions = UGCValidationService:GetEditableMeshMaxNearbyVerticesCollisions(Value.editable, Value.scale)
			
			if GetFIntUGCValidationVertexDensityThresholdModule() < EditableMeshMaxNearbyVerticesCollisions then
				p1:fail(ErrorSourceStringsModule.Keys.MeshGeometry_VertexDensityExceeded, {})
			end
		end
	end
}