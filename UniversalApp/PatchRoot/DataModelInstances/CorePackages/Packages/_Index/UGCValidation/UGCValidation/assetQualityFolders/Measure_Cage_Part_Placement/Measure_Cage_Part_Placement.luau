-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local Categories = { ValidationEnumsModule.UploadCategory.LAYERED_CLOTHING }

local function collectViolationDetails(p1)
	local List = {}
	local Count = 0
	while true do
		local ViolationType = p1[`violation_{Count}_type`]
		if ViolationType == nil then break end
		if ViolationType == "part_vertex_count_mismatch" then
			table.insert(List, {
				violationType = ViolationType,
				partName = p1[`violation_{Count}_upper_part`] or "unknown",
				expectedCount = p1[`violation_{Count}_expected_vertex_count`] or "?",
				actualCount = p1[`violation_{Count}_actual_vertex_count`] or "?"
			})
		else
			table.insert(List, {
				violationType = ViolationType,
				upperPart = p1[`violation_{Count}_upper_part`] or "unknown",
				lowerPart = p1[`violation_{Count}_lower_part`] or "unknown"
			})
		end
		Count += 1
	end
	return List
end

return {
	categories = Categories,
	fflag = require(Parent.flags.getFFlagUGCValidateAQCagePartPlacement),
	run = function(p2, p3)
		-- upvalues: ErrorSourceStringsModule (copy), collectViolationDetails (copy)
		local MeasureCagePartPlacement = p3.aqsSummaryData.Measure_Cage_Part_Placement
		
		if MeasureCagePartPlacement == nil then
			p2:warn(ErrorSourceStringsModule.Keys.AQSWarn_MissingData, { measureName = "Measure_Cage_Part_Placement" })
			
			return
		end
		for CageName, Value in MeasureCagePartPlacement do
			if CageName ~= "measurement_score" then
				if Value == nil or Value.score == nil then
					p2:warn(ErrorSourceStringsModule.Keys.AQSWarn_MissingData, { measureName = "Measure_Cage_Part_Placement" })
					break
				end
				if tonumber(Value.score) ~= 100 then
					for _, Value1 in collectViolationDetails(Value) do
						if Value1.violationType == "part_vertex_count_mismatch" then
							p2:fail(ErrorSourceStringsModule.Keys.AQSFail_CagePartVertexCount, {
								cageName = CageName,
								partName = Value1.partName,
								expectedCount = Value1.expectedCount,
								actualCount = Value1.actualCount
							})
						else
							p2:fail(ErrorSourceStringsModule.Keys.AQSFail_CagePartPlacement, {
								cageName = CageName,
								upperPart = Value1.upperPart,
								lowerPart = Value1.lowerPart
							})
						end
					end
				end
			end
		end
	end
}