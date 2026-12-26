-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local PresenceType = require(script:FindFirstAncestor("FriendsLanding").dependencies).RoduxPresence.Enums.PresenceType
local IsUserInGameModule = require(script.Parent.isUserInGame)

return function(p1)
	-- upvalues: PresenceType (copy), IsUserInGameModule (copy)
	if p1 then
		assert(p1, "")
		local UserPresenceType = p1.userPresenceType
		
		return if UserPresenceType == PresenceType.InGame then IsUserInGameModule(p1) and PresenceType.InGame or PresenceType.Online else UserPresenceType
	else
		return nil
	end
end