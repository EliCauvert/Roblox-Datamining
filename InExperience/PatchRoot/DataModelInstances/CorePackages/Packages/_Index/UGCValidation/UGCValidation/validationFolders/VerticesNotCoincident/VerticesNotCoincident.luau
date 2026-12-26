-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local GetFIntUGCLCCageVerticesSimilarityMaximumModule = require(Parent.flags.getFIntUGCLCCageVerticesSimilarityMaximum)

return {
	categories = {
		ValidationEnumsModule.UploadCategory.LAYERED_CLOTHING,
		ValidationEnumsModule.UploadCategory.EYEBROW_EYELASH
	},
	requiredData = {
		ValidationEnumsModule.SharedDataMember.innerCagesData,
		ValidationEnumsModule.SharedDataMember.outerCagesData
	},
	expectedFailures = {},
	run = function(p1, p2)
		-- upvalues: GetFIntUGCLCCageVerticesSimilarityMaximumModule (copy), UGCValidationService (copy), ErrorSourceStringsModule (copy)
		local FIntUGCLCCageVerticesSimilarityMaximumModule = GetFIntUGCLCCageVerticesSimilarityMaximumModule()
		local List = {}
		
		for i, Data in p2.innerCagesData do
			table.insert(List, { name = i .. " (inner cage)", data = Data })
		end
		for i1, Data1 in p2.outerCagesData do
			table.insert(List, { name = i1 .. " (outer cage)", data = Data1 })
		end
		for _, Value in List do
			local Floored = math.floor(UGCValidationService:GetEditableMeshVerticesSimilarityRate(Value.data.editable, Vector3.new(1, 1, 1)) * 100)
			
			if FIntUGCLCCageVerticesSimilarityMaximumModule < Floored then
				p1:fail(ErrorSourceStringsModule.Keys.VerticesNotCoincident_TooManySimilar, {
					cageName = Value.name,
					percentage = tostring(Floored),
					threshold = tostring(FIntUGCLCCageVerticesSimilarityMaximumModule)
				})
			end
		end
	end
}