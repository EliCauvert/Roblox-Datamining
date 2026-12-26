-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local UserModel = require(script:FindFirstAncestor("GameTile").Parent.UserLib).Models.UserModel
local Map = {
	[UserModel.PresenceType.IN_GAME] = 3,
	[UserModel.PresenceType.ONLINE] = 2,
	[UserModel.PresenceType.IN_STUDIO] = 1,
	[UserModel.PresenceType.OFFLINE] = 0
}

local function useLastOnlineForSort(p1, p2): boolean
	return typeof(p1) == "number" and typeof(p2) == "number" and p1 ~= p2
end

local function getFriendWeight(p1)
	-- upvalues: Map (copy), UserModel (copy)
	local Entry = if p1 and p1.presence then Map[p1.presence] else nil
	
	if Entry == nil then
		Entry = Map[UserModel.PresenceType.OFFLINE]
	end
	return Entry
end

return function(p1)
	-- upvalues: Map (copy), UserModel (copy)
	return function(p2, p3): boolean
		-- upvalues: Map (upval), UserModel (upval), p1 (copy)
		local Entry = if p2 and p2.presence then Map[p2.presence] else nil
		
		if Entry == nil then
			Entry = Map[UserModel.PresenceType.OFFLINE]
		end
		local Entry1 = if p3 and p3.presence then Map[p3.presence] else nil
		
		if Entry1 == nil then
			Entry1 = Map[UserModel.PresenceType.OFFLINE]
		end
		if Entry ~= Entry1 then
			return Entry1 < Entry
		end
		if p2.presence ~= UserModel.PresenceType.OFFLINE then
			local LastOnline = p2.lastOnline
			local LastOnline1 = p3.lastOnline
			
			if typeof(LastOnline) == "number" and (typeof(LastOnline1) == "number" and LastOnline ~= LastOnline1) then
				return p3.lastOnline < p2.lastOnline
			end
		end
		return (p2[p1] or ""):lower() < (p3[p1] or ""):lower()
	end
end