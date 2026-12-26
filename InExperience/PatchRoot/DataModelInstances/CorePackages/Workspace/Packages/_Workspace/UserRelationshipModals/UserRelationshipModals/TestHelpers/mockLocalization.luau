-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return {
	Format = function(_, p1)
		return if p1 == "InGame.FriendPlayerPrompt.Title.SendFriendRequest" or p1 == "InGame.FriendPlayerPrompt.Title.SendFriendRequest.FriendsRename" then "Send Friend Request" elseif p1 == "InGame.FriendPlayerPrompt.Action.Send" then "Send" elseif p1 == "Feature.Friends.Action.FriendRequestSent" then "Friend Request Sent" elseif p1 == "CommonUI.Messages.Response.SomethingWentWrong" then "Something Went Wrong" else p1
	end,
	GetLocale = function(): string
		return "en-us"
	end,
	changed = require(script:FindFirstAncestor("UserRelationshipModals").Parent.AppCommonLib).Signal.new()
}