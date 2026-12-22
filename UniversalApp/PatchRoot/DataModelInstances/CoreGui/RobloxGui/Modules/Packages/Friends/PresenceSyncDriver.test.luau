local Friends = script:FindFirstAncestor("Friends")
local Parent = Friends.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local EncodeJsonModule = require(Parent.HttpClient.encodeJson)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TelemetrySinkCheckModule = require(Parent.Dev.HostDev.telemetrySinkCheck)
local CreateFakeNotificationServiceModule = require(Parent.Dev.RealtimeDev.createFakeNotificationService)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEach = JestGlobalsModule.afterEach
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local GetServiceFunction = game.GetService
local v1 = nil
BeforeAllFunction(function()
	-- upvalues: Jest (copy), v1 (ref), GetServiceFunction (copy)
	Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: v1 (upval), GetServiceFunction (upval)
		return if p1 == "NotificationService" then v1 else GetServiceFunction(game, p1)
	end)
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
local Callback = FakeRuntimeHostsModule(AfterEach)

local function onlineRows(Ids)
	-- upvalues: EncodeJsonModule (copy)
	local Data = {}
	
	for _, id in Ids do
		table.insert(Data, {
			sortScore = 1,
			id = id,
			userPresence = { UserPresenceType = "Online" }
		})
	end
	return {
		ok = true,
		status = 200,
		body = EncodeJsonModule({ data = Data }),
		headers = {}
	}
end

local function friendIds()
	-- upvalues: Friends (copy)
	local List = {}
	
	for i in require(Friends.Generated.StateStores.FriendshipsStateStore).get().getFriends(false) do
		table.insert(List, i)
	end
	table.sort(List)
	
	return List
end

local function _()
	-- upvalues: v1 (ref), CreateFakeNotificationServiceModule (copy), Friends (copy)
	v1 = CreateFakeNotificationServiceModule()
	require(Friends.Generated.StateStores.FriendshipsStateStore).get()
end

ItFunction("starts the driver on the first read of the store, not before, and stops it with the host", function()
	-- upvalues: Callback (copy), onlineRows (copy), v1 (ref), CreateFakeNotificationServiceModule (copy), ExpectFunction (copy), Friends (copy)
	local CallbackResult = Callback()
	CallbackResult.set.userId(1)
	local Count = 0
	CallbackResult.respond(function()
		-- upvalues: Count (ref), onlineRows (upval)
		Count += 1
		
		return (onlineRows({ 10 }))
	end)
	v1 = CreateFakeNotificationServiceModule()
	CallbackResult.advance(0)
	ExpectFunction(Count).toBe(0)
	require(Friends.Generated.StateStores.FriendshipsStateStore).get()
	CallbackResult.advance(0)
	ExpectFunction(Count).toBe(1)
	local CallbackResult1 = Callback()
	CallbackResult1.set.userId(1)
	local Count1 = 0
	CallbackResult1.respond(function()
		-- upvalues: Count1 (ref), onlineRows (upval)
		Count1 += 1
		
		return (onlineRows({ 20 }))
	end)
	CallbackResult1.advance(0)
	ExpectFunction(Count1).toBe(0)
	CallbackResult.set.userId(2)
	CallbackResult.advance(0)
	ExpectFunction(Count).toBe(1)
end)
ItFunction("drops a friends/online response that arrives after the user switched", function()
	-- upvalues: Callback (copy), v1 (ref), CreateFakeNotificationServiceModule (copy), Friends (copy), onlineRows (copy), ExpectFunction (copy), friendIds (copy)
	local CallbackResult = Callback()
	CallbackResult.set.userId(1)
	local t = {}
	
	function CallbackResult.transport.request(p1, p2)
		-- upvalues: t (copy)
		t[if string.find(p1.url, "/users/1/", 1, true) then "1" else "2"] = p2
		
		return function() end
	end
	
	v1 = CreateFakeNotificationServiceModule()
	require(Friends.Generated.StateStores.FriendshipsStateStore).get()
	CallbackResult.set.userId(2)
	CallbackResult.advance(0)
	t["2"]((onlineRows({ 20 })))
	task.wait()
	t["1"]((onlineRows({ 10 })))
	task.wait()
	ExpectFunction((friendIds())).toEqual({ "20" })
end)
ItFunction("drops a friends/online response of an earlier session of the same user, after a sign-out and back in", function()
	-- upvalues: Callback (copy), v1 (ref), CreateFakeNotificationServiceModule (copy), Friends (copy), ExpectFunction (copy), onlineRows (copy), friendIds (copy)
	local CallbackResult = Callback()
	CallbackResult.set.userId(1)
	local List = {}
	
	function CallbackResult.transport:request(p1)
		-- upvalues: List (copy)
		table.insert(List, p1)
		
		return function() end
	end
	
	v1 = CreateFakeNotificationServiceModule()
	require(Friends.Generated.StateStores.FriendshipsStateStore).get()
	CallbackResult.set.userId(nil)
	CallbackResult.set.userId(1)
	CallbackResult.advance(0)
	ExpectFunction(#List).toBe(2)
	List[2]((onlineRows({ 20 })))
	task.wait()
	List[1]((onlineRows({ 10 })))
	task.wait()
	ExpectFunction((friendIds())).toEqual({ "20" })
end)
ItFunction("applies the next user's response after an account switch, whatever the order of the identity effects", function()
	-- upvalues: Callback (copy), v1 (ref), CreateFakeNotificationServiceModule (copy), Friends (copy), ExpectFunction (copy), onlineRows (copy), friendIds (copy)
	local CallbackResult = Callback()
	CallbackResult.set.userId(1)
	local List = {}
	
	function CallbackResult.transport:request(p1)
		-- upvalues: List (copy)
		table.insert(List, p1)
		
		return function() end
	end
	
	v1 = CreateFakeNotificationServiceModule()
	require(Friends.Generated.StateStores.FriendshipsStateStore).get()
	CallbackResult.set.userId(2)
	ExpectFunction(#List).toBe(1)
	CallbackResult.advance(0)
	ExpectFunction(#List).toBe(2)
	List[2]((onlineRows({ 20 })))
	task.wait()
	ExpectFunction((friendIds())).toEqual({ "20" })
end)
ItFunction("refetches instead of applying a presence batch with an invalid row", function()
	-- upvalues: Callback (copy), TelemetrySinkCheckModule (copy), onlineRows (copy), v1 (ref), CreateFakeNotificationServiceModule (copy), Friends (copy), ExpectFunction (copy), EncodeJsonModule (copy), friendIds (copy)
	local CallbackResult = Callback()
	TelemetrySinkCheckModule.allow("PresencePropagationDelay", "the flag-named stat shares the name of its event")
	CallbackResult.set.userId(1)
	local Count = 0
	CallbackResult.respond(function()
		-- upvalues: Count (ref), onlineRows (upval)
		Count += 1
		
		return (onlineRows({ 10 }))
	end)
	v1 = CreateFakeNotificationServiceModule()
	require(Friends.Generated.StateStores.FriendshipsStateStore).get()
	CallbackResult.advance(0)
	ExpectFunction(Count).toBe(1)
	v1.fire("PresenceBulkNotifications", EncodeJsonModule({
		{
			UserId = 30,
			SessionStarted = "2026-01-01T00:00:00Z",
			SortScore = 5,
			PresenceReport = { userId = 30, userPresenceType = 1 }
		},
		{
			UserId = 40,
			SessionStarted = "2026-01-01T00:00:00Z",
			PresenceReport = { userId = 40, userPresenceType = 1 }
		}
	}), "")
	CallbackResult.advance(0)
	ExpectFunction(Count).toBe(2)
	ExpectFunction((friendIds())).toEqual({ "10" })
end)

local function recoveryHost()
	-- upvalues: Callback (copy), onlineRows (copy), v1 (ref), CreateFakeNotificationServiceModule (copy), Friends (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	CallbackResult.set.userId(1)
	local Count = 0
	CallbackResult.respond(function()
		-- upvalues: Count (ref), onlineRows (upval)
		Count += 1
		
		return (onlineRows({ 10 }))
	end)
	v1 = CreateFakeNotificationServiceModule()
	require(Friends.Generated.StateStores.FriendshipsStateStore).get()
	CallbackResult.advance(0)
	ExpectFunction(Count).toBe(1)
	
	return CallbackResult, function(): number
		-- upvalues: Count (ref)
		return Count - 1
	end
end

local _ = function(p1)
	-- upvalues: v1 (ref)
	v1.fireConnectionChanged("signalR", p1)
end

local _ = function(p1)
	p1.show()
	p1.advance(0)
end

ItFunction("refetches on a realtime reconnect while visible", function()
	-- upvalues: recoveryHost (copy), v1 (ref), ExpectFunction (copy)
	local RecoveryHostResult, RecoveryHostResult2 = recoveryHost()
	v1.fireConnectionChanged("signalR", Enum.ConnectionState.Disconnected)
	v1.fireConnectionChanged("signalR", Enum.ConnectionState.Connected)
	RecoveryHostResult.advance(0)
	ExpectFunction(RecoveryHostResult2()).toBe(1)
end)
ItFunction("refetches once when a resume comes before the reconnect", function()
	-- upvalues: recoveryHost (copy), v1 (ref), ExpectFunction (copy)
	local RecoveryHostResult, RecoveryHostResult2 = recoveryHost()
	v1.fireConnectionChanged("signalR", Enum.ConnectionState.Disconnected)
	RecoveryHostResult.hide()
	RecoveryHostResult.show()
	RecoveryHostResult.advance(0)
	ExpectFunction(RecoveryHostResult2()).toBe(1)
	v1.fireConnectionChanged("signalR", Enum.ConnectionState.Connected)
	RecoveryHostResult.advance(0)
	ExpectFunction(RecoveryHostResult2()).toBe(1)
end)
ItFunction("refetches once, on the resume, after a reconnect while hidden", function()
	-- upvalues: recoveryHost (copy), v1 (ref), ExpectFunction (copy)
	local RecoveryHostResult, RecoveryHostResult2 = recoveryHost()
	RecoveryHostResult.hide()
	v1.fireConnectionChanged("signalR", Enum.ConnectionState.Disconnected)
	v1.fireConnectionChanged("signalR", Enum.ConnectionState.Connected)
	RecoveryHostResult.advance(0)
	ExpectFunction(RecoveryHostResult2()).toBe(0)
	RecoveryHostResult.show()
	RecoveryHostResult.advance(0)
	ExpectFunction(RecoveryHostResult2()).toBe(1)
end)
ItFunction("refetches on an experience leave", function()
	-- upvalues: recoveryHost (copy), v1 (ref), ExpectFunction (copy)
	local RecoveryHostResult, RecoveryHostResult2 = recoveryHost()
	RecoveryHostResult.hide()
	RecoveryHostResult.emit("experienceJoin")
	v1.fireConnectionChanged("signalR", Enum.ConnectionState.Disconnected)
	v1.fireConnectionChanged("signalR", Enum.ConnectionState.Connected)
	RecoveryHostResult.advance(0)
	ExpectFunction(RecoveryHostResult2()).toBe(0)
	RecoveryHostResult.emit("experienceLeave")
	RecoveryHostResult.advance(0)
	ExpectFunction(RecoveryHostResult2()).toBe(1)
	RecoveryHostResult.show()
	RecoveryHostResult.advance(0)
	ExpectFunction(RecoveryHostResult2()).toBe(1)
end)
ItFunction("applies no presence batch while hidden and refetches once on the show", function()
	-- upvalues: recoveryHost (copy), v1 (ref), EncodeJsonModule (copy), ExpectFunction (copy), friendIds (copy)
	local RecoveryHostResult, RecoveryHostResult2 = recoveryHost()
	RecoveryHostResult.hide()
	v1.fire("PresenceBulkNotifications", EncodeJsonModule({
		{
			UserId = 30,
			SessionStarted = "2026-01-01T00:00:00Z",
			SortScore = 5,
			PresenceReport = { userId = 30, userPresenceType = 1 }
		}
	}), "")
	RecoveryHostResult.advance(0)
	ExpectFunction((friendIds())).toEqual({ "10" })
	ExpectFunction(RecoveryHostResult2()).toBe(0)
	RecoveryHostResult.show()
	RecoveryHostResult.advance(0)
	ExpectFunction(RecoveryHostResult2()).toBe(1)
end)