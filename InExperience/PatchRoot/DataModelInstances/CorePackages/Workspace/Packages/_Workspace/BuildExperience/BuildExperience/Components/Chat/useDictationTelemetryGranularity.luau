local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)
local _ = require(script.Parent.createComposerDictationTelemetry)

return function(UniverseId, PlaceId, ConversationId)
	-- upvalues: ReactModule (copy)
	local UseRefResult = ReactModule.useRef({})
	UseRefResult.current = {
		universeId = UniverseId,
		placeId = PlaceId,
		conversationId = ConversationId
	}
	
	return ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy)
		return UseRefResult.current
	end, {})
end