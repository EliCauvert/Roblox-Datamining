-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local GetFFlagUGCValidateAQMeshQualityBlockUploadModule = require(Parent.flags.getFFlagUGCValidateAQMeshQualityBlockUpload)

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
		-- upvalues: GetFFlagUGCValidateAQMeshQualityBlockUploadModule (copy), ErrorSourceStringsModule (copy)
		local MeasureUvBound = p2.aqsSummaryData.Measure_UV_Bound
		
		if MeasureUvBound ~= nil then
			for PartName, Value in MeasureUvBound do
				if PartName ~= "measurement_score" then
					if Value == nil or Value.score == nil then
						p1:warn(ErrorSourceStringsModule.Keys.AQSWarn_MissingData, { measureName = "Measure_UV_Bound" })
						break
					end
					if tonumber(Value.score) ~= 100 then
						local Data = {
							partName = PartName,
							uv_outside_bound_vert_percent = string.format("%.2f", (tonumber(Value.uv_outside_bound_vert_percent) or 0) * 100)
						}
						
						if GetFFlagUGCValidateAQMeshQualityBlockUploadModule() then
							p1:fail(ErrorSourceStringsModule.Keys.AQSWarn_UVBound, Data)
						else
							p1:warn(ErrorSourceStringsModule.Keys.AQSWarn_UVBound, Data)
						end
					end
				end
			end
		elseif GetFFlagUGCValidateAQMeshQualityBlockUploadModule() then
			error("Measure_UV_Bound: AQS summary data is nil")
		else
			p1:warn(ErrorSourceStringsModule.Keys.AQSWarn_MissingData, { measureName = "Measure_UV_Bound" })
		end
	end
}