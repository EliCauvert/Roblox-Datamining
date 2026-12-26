-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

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