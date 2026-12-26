-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local React = require(Parent.dependencies).React
local EntityType = require(Parent1.UserList).Enums.EntityType
local UseGetPresenceByUserIdFunction = require(Parent1.FriendsCommon).Hooks.useGetPresenceByUserId
local DataHydrationModule = require(Parent1.DataHydration)
local PresenceType = DataHydrationModule.Presence.PresenceEnums.PresenceType
local GetResult = DataHydrationModule.Presence.PresenceStore.get()
local Flags = { skipFetch = true }

return function(p1)
	-- upvalues: React (copy), EntityType (copy), GetResult (copy), UseGetPresenceByUserIdFunction (copy), Flags (copy), PresenceType (copy)
	React.useEffect(function()
		-- upvalues: p1 (copy), EntityType (upval), GetResult (upval)
		if p1.forceFetchUserPresence > 0 and p1.entityType ~= EntityType.Contact then
			GetResult.RefreshPresenceByUserId((tostring(p1.userId)))
		end
	end, { p1.forceFetchUserPresence, p1.userId, p1.entityType })
	local UseGetPresenceByUserIdResult = UseGetPresenceByUserIdFunction(tostring(p1.userId), Flags)
	
	return UseGetPresenceByUserIdResult and UseGetPresenceByUserIdResult.userPresenceType or PresenceType.Offline
end