local _ = require(script.Parent.resolvePartyGame)

return function(p1, p2): boolean
	return if p1.kind == "game" and p2.kind == "game" then p1.universeId == p2.universeId and p1.gameName == p2.gameName and table.concat(p1.playingUserIds, ",") == table.concat(p2.playingUserIds, ",") else p1.kind == p2.kind
end