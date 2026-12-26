-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local PeekViewState = require(script:FindFirstAncestor("ProfilePlatform").Parent.PeekView).PeekViewState

return function(Extended): boolean
	-- upvalues: PeekViewState (copy)
	return Extended == PeekViewState.Full or Extended == PeekViewState.Extended
end