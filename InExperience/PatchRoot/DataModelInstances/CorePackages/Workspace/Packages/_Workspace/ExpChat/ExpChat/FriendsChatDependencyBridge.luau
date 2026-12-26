-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ReactModule = require(Parent.React)
local ChatWindowModule = require(ExpChat.ChatWindow.UI.ChatWindow)
local FriendsChatDependencyContextModule = require(Parent.FriendsChat.FriendsChatDependencyContext)
local Data = { ChatWindow = ChatWindowModule }

return function(p1)
	-- upvalues: ReactModule (copy), FriendsChatDependencyContextModule (copy), Data (copy)
	return ReactModule.createElement(FriendsChatDependencyContextModule.Provider, { value = Data }, p1.children)
end