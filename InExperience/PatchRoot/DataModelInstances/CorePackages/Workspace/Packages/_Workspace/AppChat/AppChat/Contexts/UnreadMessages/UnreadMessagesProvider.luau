-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ReactModule = require(script:FindFirstAncestor("AppChat").Parent.React)
local UnreadMessagesDispatchContextModule = require(script.Parent.UnreadMessagesDispatchContext)

return function(p1)
	-- upvalues: ReactModule (copy), UnreadMessagesDispatchContextModule (copy)
	return ReactModule.createElement(UnreadMessagesDispatchContextModule.Provider, { value = p1.dispatch }, p1.children)
end