-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local PresenceType = require(script:FindFirstAncestor("FriendsLanding").dependencies).RoduxPresence.Enums.PresenceType

return function(p1): boolean
	-- upvalues: PresenceType (copy)
	if p1 then
		assert(p1, "user modal must be non-nil")
		
		return if p1.userPresenceType == PresenceType.InGame and p1.lastLocation then p1.lastLocation ~= "" else false
	else
		return false
	end
end