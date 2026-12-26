-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local Players = game:GetService("Players")
local GetFFlagInviteListRerankFunction = require(script:FindFirstAncestor("UserLib").Parent.SharedFlags).GetFFlagInviteListRerank
local Module = {
	PresenceType = {
		OFFLINE = "OFFLINE",
		ONLINE = "ONLINE",
		IN_GAME = "IN_GAME",
		IN_STUDIO = "IN_STUDIO"
	},
	new = function()
		return {}
	end
}

function Module.fromData(p1, DisplayName, IsFriend, p2)
	-- upvalues: Module (copy), Players (copy)
	local NewModule = Module.new()
	NewModule.id = tostring(p1)
	NewModule.isFetching = false
	NewModule.isFriend = IsFriend
	NewModule.friendRank = p2 or 0
	NewModule.lastLocation = nil
	NewModule.name = DisplayName
	NewModule.displayName = DisplayName
	NewModule.externalAppDisplayName = DisplayName
	NewModule.universeId = nil
	NewModule.placeId = nil
	NewModule.rootPlaceId = nil
	NewModule.gameInstanceId = nil
	NewModule.presence = Players.LocalPlayer and NewModule.id == tostring(Players.LocalPlayer.UserId) and Module.PresenceType.ONLINE or nil
	NewModule.DEPRECATED_thumbnails = nil
	NewModule.lastOnline = nil
	
	return NewModule
end

function Module.fromDataTable(p1)
	-- upvalues: Module (copy), Players (copy), GetFFlagInviteListRerankFunction (copy)
	local NewModule = Module.new()
	NewModule.id = tostring(p1.id)
	NewModule.isFriend = p1.isFriend
	NewModule.friendRank = p1.friendRank
	NewModule.presence = Players.LocalPlayer and NewModule.id == tostring(Players.LocalPlayer.UserId) and Module.PresenceType.ONLINE or nil
	NewModule.isFetching = false
	NewModule.lastLocation = nil
	NewModule.name = p1.name
	NewModule.displayName = p1.displayName or p1.name
	NewModule.externalAppDisplayName = p1.externalAppDisplayName
	NewModule.universeId = nil
	NewModule.placeId = nil
	NewModule.rootPlaceId = nil
	NewModule.gameInstanceId = nil
	NewModule.DEPRECATED_thumbnails = nil
	NewModule.lastOnline = nil
	NewModule.hasVerifiedBadge = p1.hasVerifiedBadge
	
	if GetFFlagInviteListRerankFunction() then
		NewModule.friendFrequentRank = p1.friendFrequentRank
	end
	return NewModule
end

function Module.compare(List, List1): boolean
	assert(not (List == nil and List1 == nil), "user1 and user2 cannot both be nil")
	assert(List == nil or typeof(List) == "table", "user1 must be a table or nil")
	assert(List1 == nil or typeof(List1) == "table", "user2 must be a table or nil")
	
	if not List or not List1 then
		return false
	end
	for i, Value in pairs(List1) do
		if List[i] ~= Value then
			return false
		end
	end
	for i1, Value1 in pairs(List) do
		if List1[i1] ~= Value1 then
			return false
		end
	end
	return true
end

function Module.userPresenceToText(p1, p2)
	-- upvalues: Module (copy)
	local Presence = p2.presence
	local LastLocation = p2.lastLocation
	
	if not Presence then
		return ""
	elseif Presence == Module.PresenceType.OFFLINE then
		return p1:Format("Common.Presence.Label.Offline")
	elseif Presence == Module.PresenceType.ONLINE then
		return p1:Format("Common.Presence.Label.Online")
	elseif Presence ~= Module.PresenceType.IN_GAME and Presence ~= Module.PresenceType.IN_STUDIO then
		return
	end
	if LastLocation == nil then
		return p1:Format("Common.Presence.Label.Online")
	else
		return LastLocation
	end
end

return Module