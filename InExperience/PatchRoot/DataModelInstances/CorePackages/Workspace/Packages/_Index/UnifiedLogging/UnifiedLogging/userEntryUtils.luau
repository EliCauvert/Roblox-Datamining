-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return {
	extractFieldsFromUserEntry = function(p1)
		return if p1 then {
			presence = p1.presence and p1.presence.userPresenceType or "",
			friendStatus = if p1.isFriend then "friend" else "notFriend",
			presenceUniverseId = if p1.presence and p1.presence.universeId and p1.presence.universeId ~= "" then p1.presence.universeId else "-1"
		} else {}
	end
}