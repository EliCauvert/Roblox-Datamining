local Parent = script:FindFirstAncestor("Realtime").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateFakeNotificationServiceModule = require(Parent.Dev.RealtimeDev.createFakeNotificationService)
local CreateRealtimeModule = require(script.Parent.createRealtime)
local SignalsModule = require(Parent.Signals)
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Connected = Enum.ConnectionState.Connected
local Disconnected = Enum.ConnectionState.Disconnected
local v1 = nil
local Callback = nil
local v2 = nil
local List = {}
local List1 = {}
local List2 = {}
BeforeEachFunction(function()
	-- upvalues: v1 (ref), CreateFakeNotificationServiceModule (copy), SignalsModule (copy), Callback (ref), List2 (ref), v2 (ref), CreateRealtimeModule (copy), List (ref), List1 (ref)
	v1 = CreateFakeNotificationServiceModule()
	local Signal, Signal2 = SignalsModule.createSignal(true)
	Callback = Signal2
	List2 = {}
	v2 = CreateRealtimeModule(v1, Signal, function(p1)
		-- upvalues: List2 (upval)
		table.insert(List2, (tostring(p1)))
	end)
	List = {}
	List1 = {}
end)
AfterEachFunction(function()
	-- upvalues: v2 (ref)
	v2.dispose()
end)

local function subscribe(p1)
	-- upvalues: v2 (ref), List1 (ref), List (ref)
	return v2.subscribe(p1, {
		onEvent = function(Detail, DetailType)
			-- upvalues: List1 (upval)
			table.insert(List1, { detail = Detail, detailType = DetailType })
		end,
		onResync = function(p2)
			-- upvalues: List (upval)
			table.insert(List, p2)
		end
	})
end

DescribeFunction("createRealtime", function()
	-- upvalues: ItFunction (copy), subscribe (copy), ExpectFunction (copy), v1 (ref), List1 (ref), Connected (copy), List (ref), Disconnected (copy), v2 (ref), Callback (ref), List2 (ref)
	ItFunction("uses one engine connection and passes each namespace its parsed details until disconnected", function()
		-- upvalues: subscribe (upval), ExpectFunction (upval), v1 (upval), List1 (upval)
		local CommunicationChannels: () -> () = subscribe("CommunicationChannels")
		subscribe("PresenceBulkNotifications")
		ExpectFunction(v1.listenerCount()).toBe(1)
		ExpectFunction(v1.connectionListenerCount()).toBe(1)
		v1.fire("Other", "{\"a\":1}", nil)
		v1.fire("CommunicationChannels", "{\"ChannelId\":\"c1\"}", "type")
		v1.fire("CommunicationChannels", "", nil)
		v1.fire("CommunicationChannels", "not json", nil)
		CommunicationChannels()
		v1.fire("CommunicationChannels", "{}", nil)
		ExpectFunction(#List1).toBe(3)
		ExpectFunction(List1[1].detail.ChannelId).toBe("c1")
		ExpectFunction(List1[1].detailType).toBe("type")
		ExpectFunction(List1[2].detail).toEqual({})
		ExpectFunction(List1[3].detail).toBe("not json")
	end)
	ItFunction("resyncs on reconnect, on a changed sequence number and on resume, and tracks the connection state", function()
		-- upvalues: subscribe (upval), v1 (upval), Connected (upval), ExpectFunction (upval), List (upval), Disconnected (upval), v2 (upval), Callback (upval)
		subscribe("PresenceBulkNotifications")
		v1.fireConnectionChanged("signalR", Connected, "1", "{\"PresenceBulkNotifications\":5}")
		ExpectFunction(List).toEqual({ "missedEvents" })
		v1.fire("PresenceBulkNotifications", "{\"SequenceNumber\":7}", nil)
		v1.fireConnectionChanged("signalR", Connected, "2", "{\"PresenceBulkNotifications\":7}")
		ExpectFunction(List).toEqual({ "missedEvents" })
		v1.fireConnectionChanged("other", Disconnected, nil, nil)
		ExpectFunction(v2.getConnectionState(false)).toBe(Connected)
		v1.fireConnectionChanged("signalR", Disconnected, "3", "{\"PresenceBulkNotifications\":7}")
		ExpectFunction(v2.getConnectionState(false)).toBe(Disconnected)
		v1.fireConnectionChanged("signalR", Connected, "3", "{\"PresenceBulkNotifications\":7}")
		ExpectFunction(v2.getConnectionState(false)).toBe(Connected)
		ExpectFunction(List).toEqual({ "missedEvents", "reconnected" })
		v1.fireConnectionChanged("signalR", Disconnected, nil, nil)
		v1.fireConnectionChanged("signalR", Connected, "4", "{\"PresenceBulkNotifications\":9}")
		ExpectFunction(List).toEqual({
			"missedEvents",
			"reconnected",
			"reconnected",
			"missedEvents"
		})
		Callback(false)
		Callback(true)
		ExpectFunction(List[5]).toBe("resumed")
	end)
	ItFunction("re-syncs a subscriber that joined while disconnected when the connection returns", function()
		-- upvalues: v1 (upval), Disconnected (upval), subscribe (upval), Connected (upval), ExpectFunction (upval), List (upval)
		v1.fireConnectionChanged("signalR", Disconnected, nil, nil)
		subscribe("CommunicationChannels")
		v1.fireConnectionChanged("signalR", Connected, nil, nil)
		ExpectFunction(List).toEqual({ "reconnected" })
	end)
	ItFunction("delivers nothing while hidden and re-syncs each subscription once on the show", function()
		-- upvalues: subscribe (upval), Callback (upval), v1 (upval), Disconnected (upval), Connected (upval), ExpectFunction (upval), List1 (upval), List (upval)
		subscribe("CommunicationChannels")
		subscribe("PresenceBulkNotifications")
		Callback(false)
		v1.fire("CommunicationChannels", "{\"ChannelId\":\"c1\"}", nil)
		v1.fireConnectionChanged("signalR", Disconnected, nil, nil)
		v1.fireConnectionChanged("signalR", Connected, nil, nil)
		ExpectFunction(#List1).toBe(0)
		ExpectFunction(List).toEqual({})
		Callback(true)
		ExpectFunction(List).toEqual({ "resumed", "resumed" })
		v1.fire("CommunicationChannels", "{\"ChannelId\":\"c2\"}", nil)
		ExpectFunction(#List1).toBe(1)
	end)
	ItFunction("keeps delivering to the other subscribers when one handler throws, and reports the throw", function()
		-- upvalues: v2 (upval), subscribe (upval), v1 (upval), ExpectFunction (upval), List1 (upval), List2 (upval), Disconnected (upval), Connected (upval), List (upval)
		v2.subscribe("Ns", {
			onEvent = function()
				error("handler failed")
			end,
			onResync = function()
				error("resync failed")
			end
		})
		subscribe("Ns")
		v1.fire("Ns", "{}", nil)
		ExpectFunction(#List1).toBe(1)
		ExpectFunction(#List2).toBe(1)
		v1.fireConnectionChanged("signalR", Disconnected, "1", nil)
		v1.fireConnectionChanged("signalR", Connected, "2", nil)
		ExpectFunction(List).toEqual({ "reconnected" })
		ExpectFunction(#List2).toBe(2)
	end)
	ItFunction("passes a detail that is the JSON false as false", function()
		-- upvalues: subscribe (upval), v1 (upval), ExpectFunction (upval), List1 (upval)
		subscribe("Ns")
		v1.fire("Ns", "false", nil)
		ExpectFunction(List1[1].detail).toBe(false)
	end)
end)