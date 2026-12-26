-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local FFlagVirtualCursorInputSink = require(script:FindFirstAncestor("VirtualCursorModular").Parent.SharedFlags).FFlagVirtualCursorInputSink
local InputSinkDefaultEngineFeature = game:GetEngineFeature("InputSinkDefault")

return function(RolloutState): boolean
	-- upvalues: FFlagVirtualCursorInputSink (copy), InputSinkDefaultEngineFeature (copy)
	assert(FFlagVirtualCursorInputSink, "isInputSinkRolloutEnabled should only be called when VirtualCursorInputSink is enabled")
	
	return RolloutState == Enum.RolloutState.Enabled or InputSinkDefaultEngineFeature and RolloutState == Enum.RolloutState.Default
end