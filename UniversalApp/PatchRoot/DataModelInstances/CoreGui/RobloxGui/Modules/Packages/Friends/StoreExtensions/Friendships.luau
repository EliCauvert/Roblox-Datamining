local Friends = script:FindFirstAncestor("Friends")
local SignalsExperimentalModule = require(Friends.Parent.SignalsExperimental)
local AllFriendsModule = require(Friends.Generated.Lists.AllFriends)
local FriendsSearchModule = require(Friends.Generated.Lists.FriendsSearch)
local config = {
	[0] = "Offline",
	[1] = "Online",
	[2] = "InGame",
	[3] = "InStudio"
}

local function _(p1): string
	return if p1 == nil then "" else tostring(p1)
end

local _ = function(p1)
	-- upvalues: config (copy)
	return if type(p1) == "number" then config[p1] or "Offline" elseif p1 == "Offline" or p1 == "Online" or p1 == "InGame" or p1 == "InStudio" then p1 else "Offline"
end

local function presenceRecord(p1)
	-- upvalues: config (copy)
	local UserPresenceType = p1.userPresenceType
	local Entry = if type(UserPresenceType) == "number" then config[UserPresenceType] or "Offline" elseif UserPresenceType == "Offline" or UserPresenceType == "Online" or UserPresenceType == "InGame" or UserPresenceType == "InStudio" then UserPresenceType else "Offline"
	local GameId = p1.gameId
	local PlaceId = p1.placeId
	local UniverseId = p1.universeId
	
	return {
		userPresenceType = Entry,
		gameId = if GameId == nil then "" else tostring(GameId),
		placeId = if PlaceId == nil then "" else tostring(PlaceId),
		universeId = if UniverseId == nil then "" else tostring(UniverseId)
	}
end

return {
	api = function(p1, p2)
		-- upvalues: presenceRecord (copy), AllFriendsModule (copy), FriendsSearchModule (copy), SignalsExperimentalModule (copy)
		local v1 = nil
		local t = {}
		
		local function regroup(p3)
			-- upvalues: p1 (copy), v1 (ref), t (ref)
			local Friends = p1.getFriends(p3)
			local VersionResult = p1.friendsMap.version(p3)
			
			if VersionResult ~= v1 then
				local t1 = {}
				
				for _, friend in Friends do
					local Presence = friend.presence
					local UniverseId = if Presence == nil then nil else Presence.universeId
					
					if friend.id ~= nil and Presence ~= nil and Presence.userPresenceType == "InGame" and UniverseId ~= nil and UniverseId ~= "" then
						local List = t1[UniverseId] or {}
						table.insert(List, friend.id)
						t1[UniverseId] = List
					end
				end
				for _, value in t1 do
					table.sort(value)
				end
				v1 = VersionResult
				t = t1
			end
			return t
		end
		
		local t1 = {}
		
		local function friendRows(Key, Ids, p4)
			-- upvalues: p1 (copy), t1 (copy), presenceRecord (upval)
			local FriendStatus = p1.getFriendStatus(p4)
			local Friends = p1.getFriends(p4)
			local VersionResult = p1.friendsMap.version(p4)
			local VersionResult1 = p1.friendStatusMap.version(p4)
			local Entry = t1[Key]
			
			if Entry ~= nil and Entry.ids == Ids and Entry.friendsVersion == VersionResult and Entry.statusVersion == VersionResult1 then
				return Entry.rows
			end
			local Rows = {}
			
			for _, id in Ids do
				if FriendStatus[id] ~= false then
					local Friend = Friends[id]
					table.insert(Rows, {
						id = id,
						presence = if Friend == nil or Friend.presence == nil then presenceRecord({ userPresenceType = "Offline" }) else Friend.presence
					})
				end
			end
			t1[Key] = {
				ids = Ids,
				friendsVersion = VersionResult,
				statusVersion = VersionResult1,
				rows = Rows
			}
			
			return Rows
		end
		
		return {
			getAllFriends = function(p5)
				-- upvalues: p2 (copy), AllFriendsModule (upval), friendRows (copy)
				local UserIdResult = p2.identity.userId(p5)
				
				if UserIdResult == nil then
					return {}
				end
				local GetResult = AllFriendsModule.get().get({ userId = tostring(UserIdResult) })
				local IdsResult = GetResult.ids(p5)
				
				if #IdsResult == 0 then
					GetResult.fetch():catch(function() end)
				end
				return (friendRows("all", IdsResult, p5))
			end,
			fetchMoreFriends = function()
				-- upvalues: p2 (copy), AllFriendsModule (upval)
				local UserIdResult = p2.identity.userId(false)
				
				if UserIdResult ~= nil then
					AllFriendsModule.get().get({ userId = tostring(UserIdResult) }).loadMore():catch(function() end)
				end
			end,
			refetchAllFriends = function()
				-- upvalues: p2 (copy), AllFriendsModule (upval)
				local UserIdResult = p2.identity.userId(false)
				
				if UserIdResult ~= nil then
					AllFriendsModule.get().get({ userId = tostring(UserIdResult) }).refresh():catch(function() end)
				end
			end,
			searchFriends = function(Query, p5)
				-- upvalues: p2 (copy), friendRows (copy), FriendsSearchModule (upval)
				local UserIdResult = p2.identity.userId(p5)
				
				return if UserIdResult == nil then {} else friendRows("search:" .. Query, FriendsSearchModule.get().getAndFetch({ userId = tostring(UserIdResult), query = Query }).ids(p5), p5)
			end,
			getFriendsInGame = function(p5, p6)
				-- upvalues: regroup (copy)
				return table.clone(regroup(p6)[p5] or {})
			end,
			hasFriendsInGame = function(p5, p6): boolean
				-- upvalues: regroup (copy)
				return regroup(p6)[p5] ~= nil
			end,
			applyResponse = function(p5)
				-- upvalues: presenceRecord (upval), SignalsExperimentalModule (upval), p1 (copy)
				local t = {}
				local Data = if type(p5) == "table" and type(p5.data) == "table" then p5.data else {}
				for _, entry in Data do
					if type(entry) == "table" and entry.id ~= nil then
						local Text = tostring(entry.id)
						local UserPresence = entry.userPresence
						t[Text] = {
							id = Text,
							sortScore = tonumber(entry.sortScore) or 0,
							presence = if type(UserPresence) == "table" then presenceRecord({
								userPresenceType = UserPresence.UserPresenceType,
								gameId = UserPresence.gameInstanceId,
								placeId = UserPresence.placeId,
								universeId = UserPresence.universeId
							}) else presenceRecord({ userPresenceType = "Offline" })
						}
					end
				end
				SignalsExperimentalModule.batch(function()
					-- upvalues: p1 (upval), t (copy)
					p1.friendsMap.update(function(Tbl)
						-- upvalues: t (upval)
						table.clear(Tbl)
						
						for i, value in t do
							Tbl[i] = value
						end
					end)
					p1.friendStatusMap.update(function(p6)
						-- upvalues: t (upval)
						for i in t do
							p6[i] = true
						end
					end)
				end)
			end,
			applyPresences = function(p6, p7)
				-- upvalues: p1 (copy), p2 (copy), presenceRecord (upval)
				p1.friendsMap.update(function(p8)
					-- upvalues: p6 (copy), p2 (upval), p7 (copy), presenceRecord (upval)
					for _, value in p6 do
						if value.userId ~= nil and value.userId ~= p2.identity.userId(false) then
							local Text = tostring(value.userId)
							p8[Text] = {
								id = Text,
								sortScore = tonumber(p7[Text]) or 0,
								presence = presenceRecord(value)
							}
						end
					end
				end)
			end,
			getOnlineFriends = function(p8)
				-- upvalues: p1 (copy)
				local List = {}
				
				for _, value in p1.getFriends(p8) do
					local Presence = value.presence
					
					if Presence ~= nil and Presence.userPresenceType ~= "Offline" then
						table.insert(List, value)
					end
				end
				table.sort(List, function(A, B): boolean
					local SortScore = A.sortScore or 0
					local SortScore1 = B.sortScore or 0
					
					return if SortScore == SortScore1 then (A.id or "") < (B.id or "") else SortScore1 < SortScore
				end)
				
				return List
			end
		}
	end,
	realtime = {
		onFriendshipNotification = function() end
	}
}