-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local FriendsCarousel = script:FindFirstAncestor("FriendsCarousel")
local _ = require(FriendsCarousel.Parent.GraphQLServer)
local _ = require(FriendsCarousel.Common.LocalTypes)

return function(p1)
	local UniverseId = nil
	
	if p1.__typename == "Friend" then
		local Presence = p1.presence or {}
		
		return if Presence.universeId then tonumber(Presence.universeId) else nil
	end
	if p1.isFriendWithUser then
		UniverseId = p1.universeId
	end
	return UniverseId
end