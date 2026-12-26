-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatSharedModule = require(Parent.ExpChatShared)
local FriendsChatFocusModule = require(Parent.FriendsChat.FriendsChatFocus)
local GetFocusNavigationStoreModule = require(ExpChat.Stores.GetFocusNavigationStore)
local TabTypes = ExpChatSharedModule.TabTypes
local Methods = {
	canOpenChat = function(): boolean
		return false
	end,
	focus = function(_)
		-- upvalues: GetFocusNavigationStoreModule (copy)
		GetFocusNavigationStoreModule(false).requestChatInputBarFocus()
		
		return Enum.ContextActionResult.Sink
	end
}
local Data = {
	canOpenChat = FriendsChatFocusModule.canFocus,
	focus = function(p1)
		-- upvalues: FriendsChatFocusModule (copy)
		return FriendsChatFocusModule.focus(p1.keyCode)
	end
}

return function(p1)
	-- upvalues: Data (copy), Methods (copy), TabTypes (copy)
	if p1 == "FriendsChat" then
		return Data
	elseif p1 == "TextChat" then
		return Methods
	elseif p1 == "UniverseChat" then
		return Methods
	else
		return TabTypes.unreachable(p1)
	end
end