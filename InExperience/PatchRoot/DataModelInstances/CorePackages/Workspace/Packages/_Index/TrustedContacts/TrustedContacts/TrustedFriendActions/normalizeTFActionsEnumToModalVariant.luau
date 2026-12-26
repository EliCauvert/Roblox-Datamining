-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local TrustedConnectionStatus = require(script:FindFirstAncestor("TrustedContacts").Enums).TrustedConnectionStatus
local TFActionsEnumModule = require(script.Parent.TFActionsEnum)
local Map = {
	[TFActionsEnumModule.RemoveTrustedConnection] = TrustedConnectionStatus.TrustedFriends,
	[TFActionsEnumModule.AddTrustedConnectionViaLink] = TrustedConnectionStatus.Friends,
	[TFActionsEnumModule.AddTrustedFriendDoubleOptin] = TrustedConnectionStatus.Friends,
	[TFActionsEnumModule.AddTrustedFriendWithVpc] = TrustedConnectionStatus.Friends,
	[TFActionsEnumModule.PendingTrustedConnection] = TrustedConnectionStatus.Friends,
	[TFActionsEnumModule.AcceptTrustedFriendViaLinkWithVpcRecipient] = TrustedConnectionStatus.RequestReceived,
	[TFActionsEnumModule.AcceptTrustedFriendWithVpcRecipient] = TrustedConnectionStatus.RequestReceived,
	[TFActionsEnumModule.AcceptTrustedFriendViaLink] = TrustedConnectionStatus.RequestReceived,
	[TFActionsEnumModule.AcceptTrustedFriend] = TrustedConnectionStatus.RequestReceived,
	[TFActionsEnumModule.AcceptTrustedFriendInvalid] = TrustedConnectionStatus.RequestReceived,
	[TFActionsEnumModule.PendingIncomingTrustedConnection] = TrustedConnectionStatus.RequestReceived
}

return function(p1)
	-- upvalues: Map (copy)
	return Map[p1]
end