-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)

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
		-- upvalues: ErrorSourceStringsModule (copy)
		local MeasureMeshWatertight = p2.aqsSummaryData.Measure_Mesh_Watertight
		
		if MeasureMeshWatertight == nil then
			p1:warn(ErrorSourceStringsModule.Keys.AQSWarn_MissingData, { measureName = "Measure_Mesh_Watertight" })
			
			return
		end
		local Set = { Head = true, Head_Geo = true, Head_OuterCage = true }
		
		for PartName, Value in MeasureMeshWatertight do
			if PartName ~= "measurement_score" then
				if Value == nil or Value.boundary_edges_percent == nil then
					p1:warn(ErrorSourceStringsModule.Keys.AQSWarn_MissingData, { measureName = "Measure_Mesh_Watertight" })
					break
				end
				if not Set[PartName] and (tonumber(Value.boundary_edges_percent) or 0) > 0 then
					p1:warn(ErrorSourceStringsModule.Keys.AQSWarn_MeshNotWatertight, {
						partName = PartName,
						boundary_edges_percent = string.format("%.2f", (tonumber(Value.boundary_edges_percent) or 0) * 100)
					})
				end
			end
		end
	end
}