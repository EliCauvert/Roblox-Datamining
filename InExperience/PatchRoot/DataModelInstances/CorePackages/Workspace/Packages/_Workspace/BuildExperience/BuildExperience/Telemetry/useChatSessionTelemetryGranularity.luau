-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local _ = require(Parent.DataHydration.CreatorAgentChat)
local ReactModule = require(Parent.React)
local _ = require(script.Parent.sendBuildExperienceEvent)

return function(Current)
	-- upvalues: ReactModule (copy)
	local UseRefResult = ReactModule.useRef(Current)
	UseRefResult.current = Current
	
	return ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy)
		local Current = UseRefResult.current
		
		return if Current == nil then {} else {
			universeId = Current.universeId,
			placeId = Current.placeId,
			conversationId = Current.getCasSessionId()
		}
	end, {})
end