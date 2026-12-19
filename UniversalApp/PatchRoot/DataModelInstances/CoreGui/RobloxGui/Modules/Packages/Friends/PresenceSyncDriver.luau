local Friends = script:FindFirstAncestor("Friends")
local Parent = Friends.Parent

return function(p1)
	-- upvalues: Parent (copy), Friends (copy)
	local Host = p1.host
	local Store = p1.store
	local SubscribeModule = require(Parent.Realtime.subscribe)
	local GetConnectionStateModule = require(Parent.Realtime.getConnectionState)
	local SignalsModule = require(Parent.Signals)
	local DelayWhileActiveModule = require(Parent.AppLifecycle.delayWhileActive)
	local Callback = require(Parent.AppLifecycle.getAppActive)()
	local FriendsAnalyticsModule = require(Friends.FriendsAnalytics)
	local RefetchOnlineFriendsModule = require(Friends.refetchOnlineFriends)
	local IsDisconnectedMatch = false
	local t = {}
	
	local function refetch()
		-- upvalues: RefetchOnlineFriendsModule (copy), Host (copy), Store (copy)
		return RefetchOnlineFriendsModule(Host, Store)
	end
	
	local function _()
		-- upvalues: RefetchOnlineFriendsModule (copy), Host (copy), Store (copy), FriendsAnalyticsModule (copy)
		RefetchOnlineFriendsModule(Host, Store):catch(function(Err)
			-- upvalues: FriendsAnalyticsModule (upval)
			local ErrorMessage = if type(Err) == "table" then Err.errorMessage or Err.error else Err
			FriendsAnalyticsModule.logPresenceEventReceiverError(if ErrorMessage == nil then nil else tostring(ErrorMessage))
		end)
	end
	
	local _ = function(p2)
		local SessionStarted = p2.SessionStarted
		
		if type(SessionStarted) == "string" then
			local _DateTime = DateTime.fromIsoDate(SessionStarted)
			
			return if _DateTime == nil then nil else _DateTime.UnixTimestampMillis
		else
			return nil
		end
	end
	
	local _ = function(p2)
		return if type(p2) == "table" then p2 else {}
	end
	
	local function onPresenceDetails(List)
		-- upvalues: t (ref), RefetchOnlineFriendsModule (copy), Host (copy), Store (copy), FriendsAnalyticsModule (copy)
		if type(List) ~= "table" then return end
		local List1 = {}
		local SortScores = {}
		local Flag = false
		local MessageId = nil
		local t1 = {}
		
		for _, value in List do
			local T = if type(value) == "table" then value else {}
			local Text = tostring(T.UserId)
			local SessionStarted = T.SessionStarted
			local UnixTimestampMillis = nil
			
			if type(SessionStarted) == "string" then
				local _DateTime = DateTime.fromIsoDate(SessionStarted)
				UnixTimestampMillis = if _DateTime == nil then nil else _DateTime.UnixTimestampMillis
			else
				UnixTimestampMillis = nil
			end
			local Entry = t[Text]
			local PresenceReport = T.PresenceReport
			local SortScore = T.SortScore
			local RtnMessageId = T.RtnMessageId
			
			if type(PresenceReport) == "table" and UnixTimestampMillis and type(SortScore) == "number" and (Entry == nil or Entry < UnixTimestampMillis) then
				table.insert(List1, PresenceReport)
				t1[Text] = UnixTimestampMillis
				SortScores[Text] = SortScore
				
				if type(RtnMessageId) == "string" then
					MessageId = RtnMessageId
				end
			else
				Flag = true
			end
		end
		if Flag then
			RefetchOnlineFriendsModule(Host, Store):catch(function() end)
		else
			Store.applyPresences(List1, SortScores)
			
			if MessageId ~= nil then
				local List2 = {}
				
				for _, value1 in List1 do
					table.insert(List2, (tostring(value1.userId)))
				end
				local UserIdResult = Host.identity.userId(false)
				FriendsAnalyticsModule.sendFriendsSortFeRtnMessage({
					sortType = "Carousel",
					messageId = MessageId,
					userId = if UserIdResult == nil then nil else tostring(UserIdResult),
					friendIds = table.concat(List2, ",")
				})
			end
		end
		for i, value2 in t1 do
			t[i] = value2
		end
		local Text = tostring(Host.identity.userId(false))
		
		for _, value3 in List do
			local T = if type(value3) == "table" then value3 else {}
			
			if T.Type == "PresenceChanged" and tostring(T.UserId) ~= Text then break end
			local SessionStarted = T.SessionStarted
			local UnixTimestampMillis = nil
			
			if type(SessionStarted) == "string" then
				local _DateTime = DateTime.fromIsoDate(SessionStarted)
				UnixTimestampMillis = if _DateTime == nil then nil else _DateTime.UnixTimestampMillis
			else
				UnixTimestampMillis = nil
			end
			if UnixTimestampMillis ~= nil then
				FriendsAnalyticsModule.logPresencePropagationDelay(Host.clock.wallTimeMillis(), UnixTimestampMillis)
			end
		end
	end
	
	return {
		start = function()
			-- upvalues: SignalsModule (copy), Host (copy), t (ref), RefetchOnlineFriendsModule (copy), Store (copy), DelayWhileActiveModule (copy), SubscribeModule (copy), onPresenceDetails (copy), IsDisconnectedMatch (ref), GetConnectionStateModule (copy), FriendsAnalyticsModule (copy), Friends (upval), Callback (copy), refetch (copy)
			local List = {}
			
			local function _(p2)
				-- upvalues: List (copy)
				table.insert(List, p2)
			end
			
			local Callback1 = nil
			local Flag = true
			table.insert(List, function()
				-- upvalues: Callback1 (ref)
				if Callback1 then
					Callback1()
					Callback1 = nil
				end
			end)
			table.insert(List, (SignalsModule.createEffect(function(p2)
				-- upvalues: Host (upval), t (upval), Callback1 (ref), Flag (ref), RefetchOnlineFriendsModule (upval), Store (upval), DelayWhileActiveModule (upval)
				local UserIdResult = Host.identity.userId(p2)
				t = {}
				
				if Callback1 then
					Callback1()
					Callback1 = nil
				end
				if UserIdResult == nil then
					Flag = false
					
					return
				end
				if Flag then
					Flag = false
					RefetchOnlineFriendsModule(Host, Store):catch(function() end)
					
					return
				else
					Callback1 = DelayWhileActiveModule(0, function()
						-- upvalues: Callback1 (upval), RefetchOnlineFriendsModule (upval), Host (upval), Store (upval)
						Callback1 = nil
						RefetchOnlineFriendsModule(Host, Store):catch(function() end)
					end)
				end
			end)))
			table.insert(List, (SubscribeModule("PresenceBulkNotifications", {
				onEvent = onPresenceDetails,
				onResync = function(p2)
					-- upvalues: Host (upval), IsDisconnectedMatch (upval), GetConnectionStateModule (upval), RefetchOnlineFriendsModule (upval), Store (upval), FriendsAnalyticsModule (upval)
					if p2 == "resumed" then
						if Host.identity.userId(false) ~= nil then
							IsDisconnectedMatch = GetConnectionStateModule(false) == Enum.ConnectionState.Disconnected
							RefetchOnlineFriendsModule(Host, Store):catch(function(Err)
								-- upvalues: FriendsAnalyticsModule (upval)
								local ErrorMessage = if type(Err) == "table" then Err.errorMessage or Err.error else Err
								FriendsAnalyticsModule.logPresenceEventReceiverError(if ErrorMessage == nil then nil else tostring(ErrorMessage))
							end)
							
							return
						end
					elseif p2 == "reconnected" then
						local IsDisconnectedMatch1: boolean = IsDisconnectedMatch
						IsDisconnectedMatch = false
						
						if not IsDisconnectedMatch1 then
							RefetchOnlineFriendsModule(Host, Store):catch(function() end)
						end
					end
				end
			})))
			table.insert(List, (require(Friends.PresenceRefetchTelemetry).start({
				host = Host,
				store = Store,
				canCompare = function()
					-- upvalues: Callback (upval)
					return Callback(false)
				end,
				refetch = refetch
			})))
			
			return function()
				-- upvalues: List (copy)
				for i = #List, 1, -1 do
					List[i]()
				end
			end
		end
	}
end