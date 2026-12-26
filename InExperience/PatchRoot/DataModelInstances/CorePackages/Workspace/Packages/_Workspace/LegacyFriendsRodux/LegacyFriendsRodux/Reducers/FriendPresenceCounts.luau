-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local LegacyFriendsRodux = script:FindFirstAncestor("LegacyFriendsRodux")
local CryoModule = require(LegacyFriendsRodux.Parent.Cryo)
local UpdateFriendPresenceCounts = require(LegacyFriendsRodux.Actions).UpdateFriendPresenceCounts

return function(p1, p2)
	-- upvalues: UpdateFriendPresenceCounts (copy), CryoModule (copy)
	local p3 = p1 or {}
	
	return if p2.type == UpdateFriendPresenceCounts.name then CryoModule.Dictionary.join({}, p2.presenceCounts) else p3
end