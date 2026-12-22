local Friends = script:FindFirstAncestor("Friends")
local Parent = Friends.Parent
local DelayWhileActiveModule = require(Parent.AppLifecycle.delayWhileActive)

local function snapshot(Store)
	local List = {}
	
	for UserId, value in Store.getFriends(false) do
		local Presence = value.presence or {}
		table.insert(List, {
			userId = UserId,
			universeId = Presence.universeId,
			placeId = Presence.placeId,
			gameId = Presence.gameId,
			userPresenceType = Presence.userPresenceType
		})
	end
	table.sort(List, function(A, B): boolean
		return A.userId < B.userId
	end)
	
	return List
end

local function countMismatchKinds(List, List1)
	local t = {}
	
	for _, value in List do
		t[value.userId] = value
	end
	local Count = 0
	local Count1 = 0
	local t1 = {}
	
	for _, value1 in List1 do
		t1[value1.userId] = true
		local Entry = t[value1.userId]
		
		if Entry == nil or Entry.userPresenceType ~= value1.userPresenceType then
			Count += 1
		elseif Entry.userPresenceType == "InGame" and value1.userPresenceType == "InGame" and (Entry.universeId ~= value1.universeId or Entry.placeId ~= value1.placeId or Entry.gameId ~= value1.gameId) then
			Count1 += 1
		end
	end
	for _, value2 in List do
		if not t1[value2.userId] then
			Count += 1
		end
	end
	return Count, Count1
end

local function report(Host, p1, p2, FetchedFriendsCount)
	-- upvalues: Friends (copy), Parent (copy), countMismatchKinds (copy)
	local FriendsAnalyticsModule = require(Friends.FriendsAnalytics)
	FriendsAnalyticsModule.sendPresenceRefetchComparison({
		userId = Host.identity.userId(false),
		comparisonTimestampMs = Host.clock.wallTimeMillis(),
		fetchedFriendsCount = FetchedFriendsCount,
		oldOnlinePresences = require(Parent.HttpClient.encodeJson)(p1),
		newOnlinePresences = require(Parent.HttpClient.encodeJson)(p2)
	})
	
	if FetchedFriendsCount ~= nil then
		local CountMismatchKindsResult, CountMismatchKindsResult2 = countMismatchKinds(p1, p2)
		FriendsAnalyticsModule.logPresenceRefetchComparisonCounters(FetchedFriendsCount, CountMismatchKindsResult, CountMismatchKindsResult2)
	end
end

return {
	start = function(p1)
		-- upvalues: Parent (copy), snapshot (copy), report (copy), DelayWhileActiveModule (copy)
		local Host = p1.host
		local Store = p1.store
		local FIntPresenceRefetchTelemetryExpectedComparisonsPerHour: number = require(Parent.PlatformFlags.hostFlags)().FIntPresenceRefetchTelemetryExpectedComparisonsPerHour
		
		if FIntPresenceRefetchTelemetryExpectedComparisonsPerHour <= 0 then
			return function() end
		else
			local Flag = true
			local Flag1 = false
			local v1 = nil
			
			local function compare()
				-- upvalues: Flag1 (ref), p1 (copy), Store (copy), snapshot (upval), report (upval), Host (copy)
				if Flag1 or not p1.canCompare() then return end
				Flag1 = true
				local t = {}
				
				for i in Store.getFriends(false) do
					t[i] = true
				end
				local SnapshotResult = snapshot(Store)
				p1.refetch():andThen(function()
					-- upvalues: t (copy), Store (upval), report (upval), Host (upval), SnapshotResult (copy), snapshot (upval), Flag1 (upval)
					local t2 = {}
					local Count = 0
					
					for _, value in { t, Store.getFriends(false) } do
						for i in value do
							if not t2[i] then
								t2[i] = true
								Count += 1
							end
						end
					end
					report(Host, SnapshotResult, snapshot(Store), Count)
					Flag1 = false
				end):catch(function()
					-- upvalues: Flag1 (upval)
					Flag1 = false
				end)
			end
			
			local function scheduleNext()
				-- upvalues: v1 (ref), DelayWhileActiveModule (upval), FIntPresenceRefetchTelemetryExpectedComparisonsPerHour (copy), Flag (ref), compare (copy), scheduleNext (copy)
				v1 = DelayWhileActiveModule(-math.log((math.max(math.random(), 0.000000000001))) * 3600 / FIntPresenceRefetchTelemetryExpectedComparisonsPerHour, function()
					-- upvalues: Flag (upval), compare (upval), scheduleNext (upval)
					if Flag then
						compare()
						scheduleNext()
						
						return
					end
				end)
			end
			
			v1 = DelayWhileActiveModule(-math.log((math.max(math.random(), 0.000000000001))) * 3600 / FIntPresenceRefetchTelemetryExpectedComparisonsPerHour, function()
				-- upvalues: Flag (ref), compare (copy), scheduleNext (copy)
				if Flag then
					compare()
					scheduleNext()
					
					return
				end
			end)
			
			return function()
				-- upvalues: Flag (ref), v1 (ref)
				Flag = false
				
				if v1 ~= nil then
					v1()
					v1 = nil
				end
			end
		end
	end
}