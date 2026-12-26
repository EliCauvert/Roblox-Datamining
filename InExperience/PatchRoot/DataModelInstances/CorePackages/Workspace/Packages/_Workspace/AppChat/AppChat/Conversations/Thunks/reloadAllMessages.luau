-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local CryoModule = require(script:FindFirstAncestor("AppChat").Parent.Cryo)
local ReloadMessagesForConversationsModule = require(script.Parent.reloadMessagesForConversations)

return function()
	-- upvalues: ReloadMessagesForConversationsModule (copy), CryoModule (copy)
	return function(p1)
		-- upvalues: ReloadMessagesForConversationsModule (upval), CryoModule (upval)
		return p1:dispatch(ReloadMessagesForConversationsModule(CryoModule.Dictionary.keys(p1:getState().ChatAppReducer.Conversations)))
	end
end