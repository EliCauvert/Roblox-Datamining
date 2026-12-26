-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local UGCValidationMeshIslandMLMinScore = game:DefineFastInt("UGCValidationMeshIslandMLMinScore", 9)

return {
	categories = { ValidationEnumsModule.UploadCategory.FULL_BODY },
	run = function(p1, p2)
		-- upvalues: UGCValidationMeshIslandMLMinScore (copy), ErrorSourceStringsModule (copy)
		local MeasureMeshIslandMl = p2.aqsSummaryData.Measure_Mesh_Island_ML
		
		if MeasureMeshIslandMl == nil then
			p1:err("Measure_Mesh_Island_ML: missing AQS summary data")
			
			return
		end
		for i, Value in MeasureMeshIslandMl do
			if i ~= "measurement_score" then
				if Value == nil or Value.score == nil then
					p1:err("Measure_Mesh_Island_ML: missing score data for " .. tostring(i))
					break
				end
				local Number: number = tonumber(Value.score) or 0
				
				if Number < 0 then
					error("Measure_Mesh_Island_ML: received unexpected negative score, possible upstream bug")
				end
				if Number < UGCValidationMeshIslandMLMinScore then
					p1:fail(ErrorSourceStringsModule.Keys.AQSFail_MeshIslandML)
				end
			end
		end
	end
}