local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local UserListModule = require(Parent.UserList)
local UseChatWindowWidthModule = require(Parent.ExpChatIntegration.useChatWindowWidth)
local FIntFriendsChatSuggestedUsersXSmallRowChatWidthModule = require(FriendsChat.Flags.FIntFriendsChatSuggestedUsersXSmallRowChatWidth)
local RowSize = UserListModule.Enums.RowSize

return function()
	-- upvalues: UseChatWindowWidthModule (copy), FIntFriendsChatSuggestedUsersXSmallRowChatWidthModule (copy), RowSize (copy)
	local UseChatWindowWidthModuleResult = UseChatWindowWidthModule()
	
	return if UseChatWindowWidthModuleResult == nil or UseChatWindowWidthModuleResult >= FIntFriendsChatSuggestedUsersXSmallRowChatWidthModule then RowSize.Small else RowSize.XSmall
end