-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local GetFFlagUGCValidateAQMeshQualityBlockUploadModule = require(Parent.flags.getFFlagUGCValidateAQMeshQualityBlockUpload)
local UGCValidationMeshIslandVolumeMaxComponents = game:DefineFastInt("UGCValidationMeshIslandVolumeMaxComponents", 10)

return {
	categories = {
		ValidationEnumsModule.UploadCategory.FULL_BODY,
		ValidationEnumsModule.UploadCategory.DYNAMIC_HEAD
	},
	fflag = require(Parent.flags.getFFlagUGCValidateAQMeshIslandVolume),
	run = function(p1, p2)
		-- upvalues: GetFFlagUGCValidateAQMeshQualityBlockUploadModule (copy), ErrorSourceStringsModule (copy), UGCValidationMeshIslandVolumeMaxComponents (copy)
		local MeasureMeshIslandVolume = p2.aqsSummaryData.Measure_Mesh_Island_Volume
		
		if MeasureMeshIslandVolume ~= nil then
			for PartName, Value in MeasureMeshIslandVolume do
				if PartName ~= "measurement_score" then
					if Value == nil or Value.score == nil then
						p1:warn(ErrorSourceStringsModule.Keys.AQSWarn_MissingData, { measureName = "Measure_Mesh_Island_Volume" })
						break
					end
					local Number: number = tonumber(Value.num_disconnected_components) or 0
					
					if UGCValidationMeshIslandVolumeMaxComponents < Number then
						local Data = {
							partName = PartName,
							num_disconnected_components = tostring(Number),
							max_disconnected_components = tostring(UGCValidationMeshIslandVolumeMaxComponents)
						}
						
						if GetFFlagUGCValidateAQMeshQualityBlockUploadModule() then
							p1:fail(ErrorSourceStringsModule.Keys.AQSFail_TooManyDisconnectedComponents, Data)
						else
							p1:warn(ErrorSourceStringsModule.Keys.AQSFail_TooManyDisconnectedComponents, Data)
						end
					end
					if tonumber(Value.score) ~= 100 then
						local Data = {
							partName = PartName,
							num_small_volume_islands = Value.num_small_volume_islands or "unknown",
							num_disconnected_components = Value.num_disconnected_components or "unknown"
						}
						
						if GetFFlagUGCValidateAQMeshQualityBlockUploadModule() then
							p1:fail(ErrorSourceStringsModule.Keys.AQSWarn_MeshIslandVolume, Data)
						else
							p1:warn(ErrorSourceStringsModule.Keys.AQSWarn_MeshIslandVolume, Data)
						end
					end
				end
			end
		elseif GetFFlagUGCValidateAQMeshQualityBlockUploadModule() then
			error("Measure_Mesh_Island_Volume: AQS summary data is nil")
		else
			p1:warn(ErrorSourceStringsModule.Keys.AQSWarn_MissingData, { measureName = "Measure_Mesh_Island_Volume" })
		end
	end
}