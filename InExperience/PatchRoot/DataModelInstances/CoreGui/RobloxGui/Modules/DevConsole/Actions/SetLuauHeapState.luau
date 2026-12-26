-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local _ = require(script.Parent.Parent.Components.LuauHeap.LuauHeapTypes)

return require(script.Parent.Parent.Action)(script.Name, function(IsClientState, SessionState)
	return {
		isClientState = IsClientState,
		sessionState = SessionState
	}
end)