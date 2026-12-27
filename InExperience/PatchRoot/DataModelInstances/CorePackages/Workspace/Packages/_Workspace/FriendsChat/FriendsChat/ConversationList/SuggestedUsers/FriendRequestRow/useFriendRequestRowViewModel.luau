local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.FriendRequests)
local FriendsHydrationReactModule = require(Parent.FriendsHydrationReact)
local UserListModule = require(Parent.UserList)
local FFlagFriendsChatSuggestedUsersCtaAnalyticsModule = require(FriendsChat.Flags.FFlagFriendsChatSuggestedUsersCtaAnalytics)
local _ = require(FriendsChat.ConversationList.SuggestedUsers.SuggestedUserTypes)
local ShowSuggestedUserToastModule = require(FriendsChat.ConversationList.SuggestedUsers.showSuggestedUserToast)
local UseFriendChatCtaModule = require(FriendsChat.ConversationList.SuggestedUsers.useFriendChatCta)
local UseSuggestedUserRowSizeModule = require(FriendsChat.ConversationList.SuggestedUsers.useSuggestedUserRowSize)
local FFlagFriendsChatSuggestedUsersXSmallRowsModule = require(FriendsChat.Flags.FFlagFriendsChatSuggestedUsersXSmallRows)
local ButtonTypes = UserListModule.Enums.ButtonTypes
local RowSize = UserListModule.Enums.RowSize
local config = {
	subpage = "SuggestedUsers_friendsrequest",
	surface = UserListModule.Enums.CtaSurfaces.FriendsChat
}
local config1 = { skipFetch = true }

return function(p1)
	-- upvalues: FFlagFriendsChatSuggestedUsersXSmallRowsModule (copy), UseSuggestedUserRowSizeModule (copy), FriendsHydrationReactModule (copy), config1 (copy), UseFriendChatCtaModule (copy), ReactModule (copy), ButtonTypes (copy), FFlagFriendsChatSuggestedUsersCtaAnalyticsModule (copy), config (copy), RowSize (copy), ShowSuggestedUserToastModule (copy)
	local Request = p1.request
	local Id = Request.id
	local UseSuggestedUserRowSizeModuleResult = if FFlagFriendsChatSuggestedUsersXSmallRowsModule then UseSuggestedUserRowSizeModule() else nil
	local IsUseGetFriendshipStatusResultMatch = FriendsHydrationReactModule.useGetFriendshipStatus(Id, config1) == Enum.FriendStatus.Friend
	local _, UseFriendChatCtaModuleResult2 = UseFriendChatCtaModule(Id, IsUseGetFriendshipStatusResultMatch, p1.onConversationActivated)
	
	return {
		hideDeclineCta = true,
		hidePresence = true,
		request = Request,
		analytics = if FFlagFriendsChatSuggestedUsersCtaAnalyticsModule then config else nil,
		rowSize = if FFlagFriendsChatSuggestedUsersXSmallRowsModule then UseSuggestedUserRowSizeModuleResult else RowSize.Small,
		acceptedCta = ReactModule.useMemo(function()
			-- upvalues: ButtonTypes (upval), UseFriendChatCtaModuleResult2 (copy)
			return {
				type = ButtonTypes.Chat,
				onActivated = UseFriendChatCtaModuleResult2
			}
		end, { UseFriendChatCtaModuleResult2 }),
		onActivated = if IsUseGetFriendshipStatusResultMatch then UseFriendChatCtaModuleResult2 else nil,
		showToast = ShowSuggestedUserToastModule
	}
end