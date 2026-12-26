-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local Parent = script:FindFirstAncestor("FriendsCommon").Parent
local ReactModule = require(Parent.React)
local CryoModule = require(Parent.Cryo)
local PresenceType = require(Parent.GraphQLServer).types.PresenceType
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local DataHydrationModule = require(Parent.DataHydration)
local UsePresenceImpressionEventsModule = require(script.Parent.usePresenceImpressionEvents)
local UseFriendsListOrderedByIdPresenceImpressionEventsEnabled = game:DefineFastFlag("UseFriendsListOrderedByIdPresenceImpressionEventsEnabled", false)
local FriendsListStableEmptyOnlineFriends = game:DefineFastFlag("FriendsListStableEmptyOnlineFriends", false)
local GetResult = DataHydrationModule.Friends.FriendsStore.get()
local Frozen = table.freeze({})

local function _(p1)
	-- upvalues: CryoModule (copy), PresenceType (copy)
	return CryoModule.List.map(p1, function(p2)
		-- upvalues: PresenceType (upval), CryoModule (upval)
		if p2.presence and p2.presence.userPresenceType == PresenceType.InGame and p2.presence.universeId == "" then
			return CryoModule.Dictionary.join(p2, {
				presence = CryoModule.Dictionary.join(p2.presence, { userPresenceType = PresenceType.Online })
			})
		else
			return p2
		end
	end)
end

local function v11(MapResult, Friends)
	-- upvalues: CryoModule (copy)
	local Presences = {}
	
	for _, Value in MapResult do
		Presences[Value.id] = Value.presence
	end
	local FilterResult = CryoModule.List.filter(Friends or {}, function(p1): boolean
		-- upvalues: Presences (copy)
		return not Presences[p1.id]
	end)
	
	return CryoModule.List.sort(MapResult, function(p1, p2): boolean
		return p2.sortScore < p1.sortScore
	end), FilterResult
end

return function(_)
	-- upvalues: ReactModule (copy), GetResult (copy), UseSignalStateFunction (copy), FriendsListStableEmptyOnlineFriends (copy), Frozen (copy), v11 (copy), CryoModule (copy), PresenceType (copy), UseFriendsListOrderedByIdPresenceImpressionEventsEnabled (copy), UsePresenceImpressionEventsModule (copy), DataHydrationModule (copy)
	local UseSignalStateResult = UseSignalStateFunction((ReactModule.useMemo(function()
		-- upvalues: GetResult (upval)
		return GetResult.GetOnlineFriends()
	end, {})))
	local UseSignalStateResult1 = UseSignalStateFunction((ReactModule.useMemo(function()
		-- upvalues: GetResult (upval)
		return GetResult.GetAllFriends()
	end, {})))
	local UseSignalStateResult2 = UseSignalStateFunction((ReactModule.useMemo(function()
		-- upvalues: GetResult (upval)
		return GetResult.GetAllFriendsStatus()
	end, {})))
	local Friends = UseSignalStateResult1 and UseSignalStateResult1.friends or nil
	local HasMore = UseSignalStateResult1 and UseSignalStateResult1.hasMore or nil
	local UseSignalStateResult3 = UseSignalStateResult or (if FriendsListStableEmptyOnlineFriends then Frozen else {})
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: HasMore (copy), GetResult (upval)
		if HasMore then
			GetResult.FetchMoreFriends()
		end
	end, { HasMore })
	
	local function RefreshFriendsData()
		-- upvalues: GetResult (upval)
		GetResult.RefetchOnlineFriends()
		GetResult.RefetchAllFriends()
	end
	
	local UseMemoResult, UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: v11 (upval), UseSignalStateResult3 (copy), CryoModule (upval), PresenceType (upval), Friends (copy)
		return v11(CryoModule.List.map(UseSignalStateResult3, function(p1)
			-- upvalues: PresenceType (upval), CryoModule (upval)
			if p1.presence and p1.presence.userPresenceType == PresenceType.InGame and p1.presence.universeId == "" then
				return CryoModule.Dictionary.join(p1, {
					presence = CryoModule.Dictionary.join(p1.presence, { userPresenceType = PresenceType.Online })
				})
			else
				return p1
			end
		end), Friends)
	end, { UseSignalStateResult3, Friends })
	
	if UseFriendsListOrderedByIdPresenceImpressionEventsEnabled then
		UsePresenceImpressionEventsModule(UseSignalStateResult3)
	end
	return {
		onlineFriends = UseMemoResult,
		offlineFriends = UseMemoResult2,
		fetchMoreFriends = UseResult,
		refreshFriendsData = RefreshFriendsData,
		isEndOfList = not HasMore,
		isLoading = UseSignalStateResult1 == nil and UseSignalStateResult2 == DataHydrationModule.DataStatus.NotReady
	}
end