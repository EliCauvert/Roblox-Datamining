-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("FriendsChat").Parent.React)
local FriendsChatDependencyContextModule = require(script.Parent.FriendsChatDependencyContext)

return function()
	-- upvalues: ReactModule (copy), FriendsChatDependencyContextModule (copy)
	local UseContextResult = ReactModule.useContext(FriendsChatDependencyContextModule)
	
	if UseContextResult == nil then
		error("useChatWindow must be used within a FriendsChatDependencyBridge")
	end
	return UseContextResult.ChatWindow
end