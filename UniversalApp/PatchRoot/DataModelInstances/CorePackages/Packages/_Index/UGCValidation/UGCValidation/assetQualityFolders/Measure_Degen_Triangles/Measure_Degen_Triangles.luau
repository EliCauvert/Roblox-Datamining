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
		-- upvalues: GetFFlagUGCValidateAQMeshQualityBlockUploadModule (copy), Set (copy), ErrorSourceStringsModule (copy)
		local MeasureDegenTriangles = p2.aqsSummaryData.Measure_Degen_Triangles
		local Entry = GetFFlagUGCValidateAQMeshQualityBlockUploadModule() and Set[p2.uploadCategory]
		
		if MeasureDegenTriangles ~= nil then
			for PartName, MeasureDegenTriangle in MeasureDegenTriangles do
				if PartName ~= "measurement_score" then
					if MeasureDegenTriangle == nil or MeasureDegenTriangle.score == nil then
						p1:warn(ErrorSourceStringsModule.Keys.AQSWarn_MissingData, { measureName = "Measure_Degen_Triangles" })
						break
					end
					if tonumber(MeasureDegenTriangle.score) ~= 100 then
						local Data = {
							partName = PartName,
							degenerate_triangle_percent = string.format("%.2f", (tonumber(MeasureDegenTriangle.degenerate_triangle_percent) or 0) * 100)
						}
						
						if Entry then
							p1:fail(ErrorSourceStringsModule.Keys.AQSWarn_DegenTriangles, Data)
						else
							p1:warn(ErrorSourceStringsModule.Keys.AQSWarn_DegenTriangles, Data)
						end
					end
				end
			end
		elseif Entry then
			error("Measure_Degen_Triangles: AQS summary data is nil")
		else
			p1:warn(ErrorSourceStringsModule.Keys.AQSWarn_MissingData, { measureName = "Measure_Degen_Triangles" })
		end
	end
}