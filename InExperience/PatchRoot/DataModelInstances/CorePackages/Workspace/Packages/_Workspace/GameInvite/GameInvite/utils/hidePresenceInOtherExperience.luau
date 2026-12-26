-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script:FindFirstAncestor("GameInvite").Parent
local _ = require(Parent.FriendsMenu)
local UserModel = require(Parent.UserLib).Models.UserModel

local function isFriendInCurrentExperience(p1, p2): boolean --[[ Line: 9 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: UserModel (copy)
	if p2 == "" or p2 == "0" then
		return false
	else
		local Text = if p1.universeId == nil then nil else tostring(p1.universeId)
		
		return p1.presence == UserModel.PresenceType.IN_GAME and Text == p2
	end
end

return function(List, p1)
	-- upvalues: UserModel (copy), isFriendInCurrentExperience (copy)
	local Buffer = table.create(#List)
	
	for _, Value in List do
		local IsFriendInCurrentExperience: boolean = isFriendInCurrentExperience(Value, p1)
		if IsFriendInCurrentExperience then
			table.insert(Buffer, Value)
		else
			local Copy = table.clone(Value)
			Copy.presence = UserModel.PresenceType.OFFLINE
			Copy.lastLocation = ""
			table.insert(Buffer, Copy)
		end
	end
	return Buffer
end