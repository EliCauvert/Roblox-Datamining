-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local GetFFlagUGCValidateAQMeshQualityBlockUploadModule = require(Parent.flags.getFFlagUGCValidateAQMeshQualityBlockUpload)
local Set = {
	[ValidationEnumsModule.UploadCategory.FULL_BODY] = true,
	[ValidationEnumsModule.UploadCategory.DYNAMIC_HEAD] = true
}
local UGCValidationTriangleIntersectionMaxPercent = game:DefineFastInt("UGCValidationTriangleIntersectionMaxPercent", 20)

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
		-- upvalues: GetFFlagUGCValidateAQMeshQualityBlockUploadModule (copy), Set (copy), ErrorSourceStringsModule (copy), UGCValidationTriangleIntersectionMaxPercent (copy)
		local MeasureTriangleIntersection = p2.aqsSummaryData.Measure_Triangle_Intersection
		local Entry = GetFFlagUGCValidateAQMeshQualityBlockUploadModule() and Set[p2.uploadCategory]
		
		if MeasureTriangleIntersection ~= nil then
			local UGCValidationTriangleIntersectionMaxPercentRatio = UGCValidationTriangleIntersectionMaxPercent / 100
			
			for PartName, Value in MeasureTriangleIntersection do
				if PartName ~= "measurement_score" then
					if Value == nil or Value.intersecting_tri_face_percent == nil then
						p1:warn(ErrorSourceStringsModule.Keys.AQSWarn_MissingData, { measureName = "Measure_Triangle_Intersection" })
						break
					end
					local Number: number = tonumber(Value.intersecting_tri_face_percent) or 0
					
					if UGCValidationTriangleIntersectionMaxPercentRatio < Number then
						local Data = {
							partName = PartName,
							intersecting_tri_face_percent = string.format("%.2f", Number * 100),
							threshold = tostring(UGCValidationTriangleIntersectionMaxPercent)
						}
						
						if Entry then
							p1:fail(ErrorSourceStringsModule.Keys.AQSWarn_TriangleIntersection, Data)
						else
							p1:warn(ErrorSourceStringsModule.Keys.AQSWarn_TriangleIntersection, Data)
						end
					end
				end
			end
		elseif Entry then
			error("Measure_Triangle_Intersection: AQS summary data is nil")
		else
			p1:warn(ErrorSourceStringsModule.Keys.AQSWarn_MissingData, { measureName = "Measure_Triangle_Intersection" })
		end
	end
}