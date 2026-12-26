-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local TutilsModule = require(SduiCoreSystem.Parent.tutils)
local _ = require(SduiCoreSystem.SduiBuilderTypes)
local Set = {
	extraLocalProps = true,
	localAnalyticsData = true,
	parentAnalyticsContext = true,
	conditionalProps = true,
	extraLocalPropSignals = true
}

return function(p1, p2)
	-- upvalues: Set (copy), TutilsModule (copy)
	if p1 == p2 then
		return true
	end
	for i in Set do
		local v1 = p1[i]
		local v2 = p2[i]
		
		if typeof(v1) == "table" and typeof(v2) == "table" then
			if not TutilsModule.shallowEqual(v1, v2) then
				return false
			end
		elseif v1 and not v2 or v2 and not v1 then
			return false
		end
	end
	return TutilsModule.shallowEqual(p1, p2, Set)
end