-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local GetLocalUserIdModule = require(script:FindFirstAncestor("FriendsCalling").Utils.getLocalUserId)
local FriendsCallingPhase = Enum.FriendsCallingPhase

return function(p1): boolean
	-- upvalues: FriendsCallingPhase (copy), GetLocalUserIdModule (copy)
	local InitiatorUserId = p1.initiatorUserId
	
	return p1.phase == FriendsCallingPhase.Ringing and (InitiatorUserId ~= 0 and InitiatorUserId ~= GetLocalUserIdModule())
end