-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local SduiUsageRecorderModule = require(SduiCoreSystem.Analytics.SduiUsageRecorder)
local RecordV1ComponentUsageModule = require(SduiCoreSystem.Analytics.recordV1ComponentUsage)

return function(p1, List)
	-- upvalues: SduiUsageRecorderModule (copy), RecordV1ComponentUsageModule (copy)
	if not List then return end
	if not SduiUsageRecorderModule.isTypeSamplingEnabled() and not SduiUsageRecorderModule.isParamSamplingEnabled() then return end
	for _, Value in List do
		pcall(RecordV1ComponentUsageModule, p1, Value)
	end
end