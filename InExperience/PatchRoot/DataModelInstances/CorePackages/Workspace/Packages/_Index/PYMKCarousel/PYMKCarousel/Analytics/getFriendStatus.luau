-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FFlagPYMKViewProfileAfterAcceptModule = require(script.Parent.Parent.Flags.FFlagPYMKViewProfileAfterAccept)

return function(FriendStatus, p1)
	-- upvalues: FFlagPYMKViewProfileAfterAcceptModule (copy)
	return if FFlagPYMKViewProfileAfterAcceptModule and FriendStatus == Enum.FriendStatus.Friend then Enum.FriendStatus.Friend elseif p1 then Enum.FriendStatus.FriendRequestReceived elseif FriendStatus then FriendStatus else Enum.FriendStatus.NotFriend
end