-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local UserLib = script:FindFirstAncestor("UserLib")
local Parent = UserLib.Parent
local ReceivedUserPresenceModule = require(UserLib.Actions.ReceivedUserPresence)
local UpdateFriendPresenceCountsFunction = require(Parent.LegacyFriendsRodux).Actions.UpdateFriendPresenceCounts
local WebPresenceMapModule = require(UserLib.Enum.WebPresenceMap)

return function(List, p1)
	-- upvalues: ReceivedUserPresenceModule (copy), WebPresenceMapModule (copy), UpdateFriendPresenceCountsFunction (copy)
	for _, Value in pairs(List) do
		local User = p1:getState().Users[tostring(Value.userId)]
		p1:dispatch(ReceivedUserPresenceModule(tostring(Value.userId), WebPresenceMapModule[Value.userPresenceType], Value.lastLocation, Value.placeId and tostring(Value.placeId) or nil, Value.rootPlaceId and tostring(Value.rootPlaceId) or nil, Value.gameId and tostring(Value.gameId) or nil, Value.lastOnline and tostring(Value.lastOnline) or nil, Value.universeId, User and User.universeId or nil))
	end
	local T = {}
	
	for _, User in pairs(p1:getState().Users) do
		if User.isFriend and User.presence then
			T[User.presence] = (T[User.presence] or 0) + 1
		end
	end
	p1:dispatch(UpdateFriendPresenceCountsFunction(T))
end