local _ = require(script.Parent.types)
local ChatTelemetryModule = require(script.Parent.chatTelemetry)

return function(p1, p2, Application)
	-- upvalues: ChatTelemetryModule (copy)
	local Observer = ChatTelemetryModule.getObserver()
	
	if Observer.onAgentTurnFeedback ~= nil then
		Observer.onAgentTurnFeedback({
			application = Application,
			universeId = p2.universeId,
			placeId = p2.placeId,
			sessionId = p2.sessionId,
			turnId = p2.turnId
		}, p1, p2)
		
		return
	end
end