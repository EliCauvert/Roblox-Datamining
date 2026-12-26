-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return {
	new = function(p1)
		local p2 = p1 or {}
		local SampleInterval = p2.sampleInterval or 8
		local DriftThreshold = p2.driftThreshold or 8
		local Count = 0
		local InitialAverage = p2.initialAverage or 0
		
		return {
			recordMeasurementAndShouldUpdateEstimates = function(p3): boolean
				-- upvalues: Count (ref), SampleInterval (copy), InitialAverage (ref), DriftThreshold (copy)
				Count += 1
				
				if Count < SampleInterval then
					return false
				elseif math.abs(p3 - InitialAverage) < DriftThreshold then
					return false
				else
					InitialAverage = p3
					Count = 0
					
					return true
				end
			end
		}
	end
}