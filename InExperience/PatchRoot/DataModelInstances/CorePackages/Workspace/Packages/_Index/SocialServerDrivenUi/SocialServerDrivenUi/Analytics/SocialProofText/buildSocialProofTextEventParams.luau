-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local function toUserId(p1) --[[ Line: 35 | Recovered 1 call inlined by the compiler ]]
	local Number: number? = tonumber(if typeof(p1) == "table" then p1.userId or p1.user_id else p1)
	
	return if Number then string.format("%d", Number) else nil
end

return function(p1)
	-- upvalues: toUserId (copy)
	if p1.universeId == nil then
		return nil
	end
	local List = {}
	
	if typeof(p1.users) == "table" then
		for _, User in p1.users do
			local UserId = toUserId(User)
			
			if UserId then
				table.insert(List, UserId)
			end
		end
	end
	local List1 = {
		table.unpack(List, 1, (math.min(tonumber(p1.avatarMax) or 2, #List)))
	}
	
	return {
		universeId = tostring(p1.universeId),
		placeId = if p1.placeId == nil then "" else tostring(p1.placeId),
		totalConnections = tonumber(p1.totalConnections) or #List,
		shownUserIds = table.concat(List1, ","),
		shownUserCount = #List1,
		namedUserId = List[1] or "",
		page = p1.page or ""
	}
end