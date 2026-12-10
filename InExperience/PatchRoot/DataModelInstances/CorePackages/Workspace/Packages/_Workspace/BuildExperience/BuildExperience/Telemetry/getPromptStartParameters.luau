local FFlagBuildExperiencePromptIsInExperienceTelemetryModule = require(script:FindFirstAncestor("BuildExperience").Flags.FFlagBuildExperiencePromptIsInExperienceTelemetry)
local GetAttachmentEventParametersModule = require(script.Parent.getAttachmentEventParameters)

return function(p1, p2)
	-- upvalues: GetAttachmentEventParametersModule (copy), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (copy)
	local ForPromptResult = GetAttachmentEventParametersModule.forPrompt(p1)
	ForPromptResult.admitted = tostring(p2)
	
	if FFlagBuildExperiencePromptIsInExperienceTelemetryModule then
		ForPromptResult.isInExperience = if game.GameId == 0 then "false" else "true"
	end
	return ForPromptResult
end