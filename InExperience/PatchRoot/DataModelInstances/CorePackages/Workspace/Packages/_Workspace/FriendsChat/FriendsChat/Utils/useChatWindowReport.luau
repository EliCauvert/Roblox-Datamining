-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local TextChatService = game:GetService("TextChatService")
local ReactModule = require(script:FindFirstAncestor("FriendsChat").Parent.React)

return function(Callback)
	-- upvalues: ReactModule (copy), TextChatService (copy)
	return ReactModule.useCallback(function(p1)
		-- upvalues: TextChatService (upval), Callback (copy)
		local ChatWindowConfiguration = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")
		
		if ChatWindowConfiguration and Callback then
			Callback(p1, ChatWindowConfiguration)
		end
	end, { Callback })
end