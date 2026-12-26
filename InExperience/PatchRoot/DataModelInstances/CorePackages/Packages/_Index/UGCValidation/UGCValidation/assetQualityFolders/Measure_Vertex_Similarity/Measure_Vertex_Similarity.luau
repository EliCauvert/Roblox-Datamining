-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local GetFFlagUGCValidateAQMeshQualityBlockUploadModule = require(Parent.flags.getFFlagUGCValidateAQMeshQualityBlockUpload)
local Set = {
	[ValidationEnumsModule.UploadCategory.FULL_BODY] = true,
	[ValidationEnumsModule.UploadCategory.DYNAMIC_HEAD] = true
}
local UGCValidationVertexSimilarityMaxPercent = game:DefineFastInt("UGCValidationVertexSimilarityMaxPercent", 30)

return {
	categories = {
		ValidationEnumsModule.UploadCategory.LAYERED_CLOTHING,
		ValidationEnumsModule.UploadCategory.EYEBROW_EYELASH,
		ValidationEnumsModule.UploadCategory.FULL_BODY,
		ValidationEnumsModule.UploadCategory.RIGID_ACCESSORY,
		ValidationEnumsModule.UploadCategory.DYNAMIC_HEAD
	},
	fflag = require(Parent.flags.getFFlagUGCValidateAQMeshQuality),
	run = function(p1, p2)
		-- upvalues: GetFFlagUGCValidateAQMeshQualityBlockUploadModule (copy), Set (copy), ErrorSourceStringsModule (copy), UGCValidationVertexSimilarityMaxPercent (copy)
		local MeasureVertexSimilarity = p2.aqsSummaryData.Measure_Vertex_Similarity
		local Entry = GetFFlagUGCValidateAQMeshQualityBlockUploadModule() and Set[p2.uploadCategory]
		
		if MeasureVertexSimilarity ~= nil then
			local UGCValidationVertexSimilarityMaxPercentRatio = UGCValidationVertexSimilarityMaxPercent / 100
			
			for PartName, Value in MeasureVertexSimilarity do
				if PartName ~= "measurement_score" then
					if Value == nil or Value.similar_vertex_percent == nil then
						p1:warn(ErrorSourceStringsModule.Keys.AQSWarn_MissingData, { measureName = "Measure_Vertex_Similarity" })
						break
					end
					local Number: number = tonumber(Value.similar_vertex_percent) or 0
					
					if UGCValidationVertexSimilarityMaxPercentRatio < Number then
						local Data = {
							partName = PartName,
							similar_vertex_percent = string.format("%.2f", Number * 100),
							threshold = tostring(UGCValidationVertexSimilarityMaxPercent)
						}
						
						if Entry then
							p1:fail(ErrorSourceStringsModule.Keys.AQSWarn_VertexSimilarity, Data)
						else
							p1:warn(ErrorSourceStringsModule.Keys.AQSWarn_VertexSimilarity, Data)
						end
					end
				end
			end
		elseif Entry then
			error("Measure_Vertex_Similarity: AQS summary data is nil")
		else
			p1:warn(ErrorSourceStringsModule.Keys.AQSWarn_MissingData, { measureName = "Measure_Vertex_Similarity" })
		end
	end
}