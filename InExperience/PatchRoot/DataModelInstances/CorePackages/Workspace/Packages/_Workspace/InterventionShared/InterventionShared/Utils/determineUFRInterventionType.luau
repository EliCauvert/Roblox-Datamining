-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local InterventionTypes = require(script:FindFirstAncestor("InterventionShared").InterventionAnalytics).Constants.InterventionTypes

return function(Text: string)
	-- upvalues: InterventionTypes (copy)
	local Lowered = if Text then Text:lower() else ""
	
	return if string.find(Lowered, "nudge") then InterventionTypes.UFRNudge elseif string.find(Lowered, "timeout") then InterventionTypes.UFRTimeout else InterventionTypes.UFRTimeout
end