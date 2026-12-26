-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Parent = script:FindFirstAncestor("PromptsServerDrivenUi").Parent
local SduiErrorType = require(Parent.SduiCoreSystem).SduiErrors.SduiErrorType
local ServerTriggeredModalImpressionsModule = require(Parent.ServerTriggeredModalImpressions)
local PostPromptImpressionFunction = ServerTriggeredModalImpressionsModule.postPromptImpression
local SendModalImpressionEventFunction = ServerTriggeredModalImpressionsModule.sendModalImpressionEvent
local T = {}

return function(p1, List, p2, _, _)
	-- upvalues: T (copy), SduiErrorType (copy), PostPromptImpressionFunction (copy), SendModalImpressionEventFunction (copy)
	local p3 = p2 or T
	
	if #List == 0 or #p3 == 0 then
		p1.dependencies.logger.reportError(SduiErrorType.FailedToLogPromptImpressions, {
			name = "SduiPromptImpressionsHandler",
			message = `No entries to log: impressionIndexes={#List}, itemAnalyticsDatas={#p3}`
		}, p1.appPage)
		
		return
	end
	for _, Value in List do
		local Entry = p3[Value] or T
		
		if typeof(Entry.promptType) ~= "string" then
			p1.dependencies.logger.reportError(SduiErrorType.FailedToLogPromptImpressions, {
				name = "SduiPromptImpressionsHandler",
				message = `Missing promptType at index {Value}`
			}, p1.appPage)
			continue
		end
		if typeof(Entry.promptId) == "string" then
			PostPromptImpressionFunction(p1.dependencies.networking, Entry.promptType, Entry.promptId):catch(function()
				-- upvalues: p1 (copy), SduiErrorType (upval), Entry (copy)
				p1.dependencies.logger.reportError(SduiErrorType.FailedToLogPromptImpressions, {
					name = "SduiPromptImpressionsHandler",
					message = `Failed to POST prompt impression for {Entry.promptType}`
				}, p1.appPage)
			end)
			SendModalImpressionEventFunction(Entry.promptId, Entry.promptType)
		else
			p1.dependencies.logger.reportError(SduiErrorType.FailedToLogPromptImpressions, {
				name = "SduiPromptImpressionsHandler",
				message = `Missing promptId at index {Value}`
			}, p1.appPage)
		end
	end
end