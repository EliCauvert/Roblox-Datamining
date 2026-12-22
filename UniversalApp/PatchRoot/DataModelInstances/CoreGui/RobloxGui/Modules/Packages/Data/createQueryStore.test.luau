local Parent = script:FindFirstAncestor("Data").Parent
local CreateQueryStoreModule = require(Parent.Data.createQueryStore)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local CreateFakeHostModule = require(Parent.Dev.HostDev.createFakeHost)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local PromiseModule = require(Parent.Promise)
local SignalsModule = require(Parent.Signals)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function _()
	-- upvalues: PromiseModule (copy)
	local List = {}
	
	return List, function(_)
		-- upvalues: PromiseModule (upval), List (copy)
		local t = {}
		t.promise = PromiseModule.new(function(Resolve, Reject)
			-- upvalues: t (copy)
			t.resolve = Resolve
			t.reject = Reject
		end)
		table.insert(List, t)
		
		return t.promise
	end
end

local function identity(p1)
	return p1
end

local function track(Home)
	local config = { status = "pending", value = nil }
	Home:andThen(function(Result)
		-- upvalues: config (copy)
		config.status = "resolved"
		config.value = Result
	end, function(Value)
		-- upvalues: config (copy)
		config.status = "rejected"
		config.value = Value
	end)
	
	return config
end

local _ = function(Send)
	-- upvalues: identity (copy)
	return { send = Send, apply = identity }
end

local function setup(p1)
	-- upvalues: DefaultHostFlagsModule (copy), CreateFakeHostModule (copy), CreateQueryStoreModule (copy), PromiseModule (copy), identity (copy)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	local P8 = p1 or {}
	for i, value in P8 do
		DefaultHostFlagsModuleResult[i] = value
	end
	local FakeHostModule = CreateFakeHostModule({ flags = DefaultHostFlagsModuleResult })
	local List = {}
	
	return FakeHostModule, CreateQueryStoreModule(FakeHostModule), List, {
		send = function(_)
			-- upvalues: PromiseModule (upval), List (copy)
			local t = {}
			t.promise = PromiseModule.new(function(Resolve, Reject)
				-- upvalues: t (copy)
				t.resolve = Resolve
				t.reject = Reject
			end)
			table.insert(List, t)
			
			return t.promise
		end,
		apply = identity
	}
end

DescribeFunction("createQueryStore", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), track (copy), SignalsModule (copy), CountNodesModule (copy), PromiseModule (copy), identity (copy)
	ItFunction("takes the default time to live from the host flag", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup({ FIntLuaAppDefaultDataTtlSec = 10 })
		SetupResult2.fetchIfNeeded("Home", SetupResult4)
		SetupResult3[1].resolve("v1")
		SetupResult.advance(9)
		ExpectFunction(SetupResult2.peek("Home")).toBe(false)
		SetupResult.advance(1)
		ExpectFunction(SetupResult2.peek("Home")).toBe(true)
	end)
	ItFunction("takes the default failed time to live from the host flag", function()
		-- upvalues: setup (upval), track (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup({ FIntLuaAppDefaultFailedDataTtlSec = 5 })
		track(SetupResult2.fetchIfNeeded("Home", SetupResult4))
		SetupResult3[1].reject("boom")
		SetupResult.advance(4)
		ExpectFunction(SetupResult2.peek("Home")).toBe(false)
		SetupResult.advance(1)
		ExpectFunction(SetupResult2.peek("Home")).toBe(true)
	end)
	ItFunction("collapses a preload and a mount into one request", function()
		-- upvalues: setup (upval), track (upval), ExpectFunction (upval)
		local _, SetupResult2, SetupResult3, SetupResult4 = setup()
		local TrackResult = track(SetupResult2.fetchIfNeeded("Home", SetupResult4))
		ExpectFunction(SetupResult2.isInFlight("Home")).toBe(true)
		local TrackResult1 = track(SetupResult2.fetchIfNeeded("Home", SetupResult4))
		SetupResult3[1].resolve({ feed = 1 })
		ExpectFunction(#SetupResult3).toBe(1)
		ExpectFunction(TrackResult.value).toEqual({ feed = 1 })
		ExpectFunction(TrackResult1.value).toEqual({ feed = 1 })
		ExpectFunction(SetupResult2.isInFlight("Home")).toBe(false)
	end)
	ItFunction("serves fresh data without a request and refetches once stale", function()
		-- upvalues: setup (upval), ExpectFunction (upval), track (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup()
		SetupResult2.fetchIfNeeded("Home", SetupResult4)
		SetupResult3[1].resolve("v1")
		SetupResult.advance(29)
		ExpectFunction(SetupResult2.peek("Home", 30)).toBe(false)
		local TrackResult = track(SetupResult2.fetchIfNeeded("Home", SetupResult4, { staleTimeSec = 30 }))
		ExpectFunction(#SetupResult3).toBe(1)
		ExpectFunction(TrackResult.value).toBe("v1")
		SetupResult.advance(1)
		SetupResult2.fetchIfNeeded("Home", SetupResult4, { staleTimeSec = 30 })
		ExpectFunction(#SetupResult3).toBe(2)
	end)
	ItFunction("writes a key's freshness before its signals fire, so a reader sees the new data as fresh", function()
		-- upvalues: setup (upval), SignalsModule (upval), ExpectFunction (upval)
		local _, SetupResult2, SetupResult3, SetupResult4 = setup()
		local Homes = {}
		local Effect: () -> () = SignalsModule.createEffect(function(p2)
			-- upvalues: SetupResult2 (copy), Homes (copy)
			if SetupResult2.entry("Home").data(p2) ~= nil then
				table.insert(Homes, SetupResult2.peek("Home"))
			end
		end)
		SetupResult2.fetchIfNeeded("Home", SetupResult4)
		SetupResult3[1].resolve("v1")
		Effect()
		ExpectFunction(Homes).toEqual({ false })
	end)
	ItFunction("drops a response its owner no longer asks for: nothing written, waiters get nil, onSettled says dropped", function()
		-- upvalues: setup (upval), track (upval), ExpectFunction (upval)
		local _, SetupResult2, SetupResult3, SetupResult4 = setup()
		local List = {}
		local Copy = table.clone(SetupResult4)
		
		function Copy.onSettled(p2)
			-- upvalues: List (copy)
			table.insert(List, p2)
		end
		
		local Flag = true
		local TrackResult = track(SetupResult2.fetchIfNeeded("Home", Copy, {
			isApplicable = function()
				-- upvalues: Flag (ref)
				return Flag
			end
		}))
		Flag = false
		SetupResult3[1].resolve("v1")
		ExpectFunction(TrackResult).toEqual({ status = "resolved", value = nil })
		ExpectFunction(SetupResult2.entry("Home").data()).toBeNil()
		ExpectFunction(SetupResult2.status("Home")()).toBe("NotReady")
		ExpectFunction(#List).toBe(1)
		ExpectFunction(List[1].isDropped).toBe(true)
	end)
	ItFunction("settles a LatestWins send its lane superseded, or isCurrent dropped, through onSettled with isDropped", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local _, SetupResult2, SetupResult3, SetupResult4 = setup()
		local List = {}
		local Copy = table.clone(SetupResult4)
		
		function Copy.onSettled(p2)
			-- upvalues: List (copy)
			table.insert(List, p2)
		end
		
		local Flag = true
		
		local function current()
			-- upvalues: Flag (ref)
			return Flag
		end
		
		SetupResult2.fetchLatest("Home/topic", "Home", Copy, current)
		SetupResult2.fetchLatest("Home/topic", "Home", Copy, current)
		SetupResult3[1].reject("boom")
		ExpectFunction(#List).toBe(1)
		ExpectFunction(List[1].isOk).toBe(false)
		ExpectFunction(List[1].isDropped).toBe(true)
		Flag = false
		SetupResult3[2].resolve("v2")
		ExpectFunction(#List).toBe(2)
		ExpectFunction(List[2].isOk).toBe(true)
		ExpectFunction(List[2].isDropped).toBe(true)
		ExpectFunction(SetupResult2.entry("Home").data()).toBeNil()
	end)
	ItFunction("sends a forced fetch even when the data is fresh", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local _, SetupResult2, SetupResult3, SetupResult4 = setup()
		SetupResult2.fetchIfNeeded("Home", SetupResult4)
		SetupResult3[1].resolve("v1")
		SetupResult2.fetchIfNeeded("Home", SetupResult4, { shouldForce = true })
		SetupResult3[2].resolve("v2")
		ExpectFunction(#SetupResult3).toBe(2)
		ExpectFunction(SetupResult2.entry("Home").data()).toBe("v2")
	end)
	ItFunction("moves status NotReady -> Ready, Failed on error, and back through NotReady on retry", function()
		-- upvalues: setup (upval), ExpectFunction (upval), track (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup()
		local Home = SetupResult2.status("Home")
		ExpectFunction(Home()).toBe("NotReady")
		SetupResult2.fetchIfNeeded("Home", SetupResult4)
		SetupResult3[1].resolve("v1")
		ExpectFunction(Home()).toBe("Ready")
		local TrackResult = track(SetupResult2.fetchIfNeeded("Home", SetupResult4, { shouldForce = true }))
		SetupResult3[2].reject("boom")
		ExpectFunction(TrackResult.status).toBe("rejected")
		ExpectFunction(Home()).toBe("Failed")
		ExpectFunction(SetupResult2.entry("Home").data()).toBe("v1")
		ExpectFunction(SetupResult2.peek("Home")).toBe(false)
		SetupResult.advance(60)
		SetupResult2.fetchIfNeeded("Home", SetupResult4)
		ExpectFunction(Home()).toBe("NotReady")
		SetupResult3[3].resolve("v3")
		ExpectFunction(Home()).toBe("Ready")
	end)
	ItFunction("stamps updatedAt with clock time when a network value lands", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup()
		SetupResult.advance(100)
		SetupResult2.fetchIfNeeded("Home", SetupResult4)
		SetupResult.advance(5)
		SetupResult3[1].resolve("v1")
		ExpectFunction(SetupResult2.updatedAt("Home")).toBe(105)
	end)
	ItFunction("SHOULD make at most 3 signals per key and no computeds or effects", function()
		-- upvalues: setup (upval), CountNodesModule (upval), ExpectFunction (upval)
		local _, SetupResult2, SetupResult3, SetupResult4 = setup()
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: SetupResult2 (copy)
			SetupResult2.status("Home")
			SetupResult2.recovered("Home")
			SetupResult2.updatedAt("Home")
		end)
		SetupResult2.fetchIfNeeded("Home", SetupResult4)
		SetupResult3[1].resolve("v1")
		ExpectFunction(CountNodesModuleResult.signals).toBeLessThanOrEqual(3)
		ExpectFunction(CountNodesModuleResult.computeds).toBe(0)
		ExpectFunction(CountNodesModuleResult.effects).toBe(0)
		ExpectFunction(SetupResult2.updatedAt("Home")).toBe(0)
	end)
	ItFunction("drops a LatestWins response that a newer one in the lane superseded", function()
		-- upvalues: setup (upval), track (upval), ExpectFunction (upval)
		local _, SetupResult2, SetupResult3, SetupResult4 = setup()
		
		local function v84(): boolean
			return true
		end
		
		local TrackResult = track(SetupResult2.fetchLatest("Home/topic", "Home", SetupResult4, v84))
		local TrackResult1 = track(SetupResult2.fetchLatest("Home/topic", "Home", SetupResult4, v84))
		SetupResult3[2].resolve("newer")
		SetupResult3[1].resolve("older")
		ExpectFunction(SetupResult2.entry("Home").data()).toBe("newer")
		ExpectFunction(TrackResult1.value).toBe("newer")
		ExpectFunction(TrackResult.status).toBe("resolved")
		ExpectFunction(TrackResult.value).toBe(nil)
	end)
	ItFunction("drops a LatestWins response once isCurrent stops holding, and never moves updatedAt", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local _, SetupResult2, SetupResult3, SetupResult4 = setup()
		SetupResult2.fetchIfNeeded("Home", SetupResult4)
		SetupResult3[1].resolve("full")
		local Home = SetupResult2.updatedAt("Home")
		local Flag = true
		SetupResult2.fetchLatest("Home/topic", "Home", SetupResult4, function()
			-- upvalues: Flag (ref)
			return Flag
		end)
		Flag = false
		SetupResult3[2].resolve("partial")
		ExpectFunction(SetupResult2.entry("Home").data()).toBe("full")
		Flag = true
		SetupResult2.fetchLatest("Home/topic", "Home", SetupResult4, function()
			-- upvalues: Flag (ref)
			return Flag
		end)
		SetupResult3[3].resolve("partial")
		ExpectFunction(SetupResult2.entry("Home").data()).toBe("partial")
		ExpectFunction(SetupResult2.updatedAt("Home")).toBe(Home)
	end)
	ItFunction("fences in-flight work and clears data when the user changes", function()
		-- upvalues: setup (upval), track (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup()
		SetupResult2.fetchIfNeeded("Home", SetupResult4)
		SetupResult3[1].resolve("user1")
		local DataFunction = SetupResult2.entry("Home").data
		local TrackResult = track(SetupResult2.fetchIfNeeded("Home", SetupResult4, { shouldForce = true }))
		SetupResult.set.userId(2)
		ExpectFunction(DataFunction()).toBe(nil)
		ExpectFunction(SetupResult2.status("Home")()).toBe("NotReady")
		ExpectFunction(TrackResult.status).toBe("resolved")
		ExpectFunction(TrackResult.value).toBe(nil)
		ExpectFunction(SetupResult2.isInFlight("Home")).toBe(false)
		SetupResult3[2].resolve("user1 late")
		ExpectFunction(DataFunction()).toBe(nil)
		SetupResult2.fetchIfNeeded("Home", SetupResult4)
		SetupResult3[3].resolve("user2")
		ExpectFunction(DataFunction()).toBe("user2")
	end)
	ItFunction("holds a userScoped request while unknown or signed out and sends once with the user", function()
		-- upvalues: setup (upval), track (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup()
		SetupResult.set.signInState("unknown")
		SetupResult4.userScoped = true
		local TrackResult = track(SetupResult2.fetchIfNeeded("Home", SetupResult4))
		ExpectFunction(#SetupResult3).toBe(0)
		ExpectFunction(SetupResult2.isInFlight("Home")).toBe(true)
		SetupResult.set.identity(nil, "signedOut")
		ExpectFunction(#SetupResult3).toBe(0)
		SetupResult.set.identity(4, "signedIn")
		ExpectFunction(#SetupResult3).toBe(1)
		SetupResult3[1].resolve("user4")
		ExpectFunction(TrackResult.value).toBe("user4")
		ExpectFunction(#SetupResult3).toBe(1)
	end)
	ItFunction("starts no no-response timeout while a userScoped request waits", function()
		-- upvalues: setup (upval), track (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup()
		SetupResult.set.signInState("unknown")
		SetupResult4.userScoped = true
		local TrackResult = track(SetupResult2.fetchIfNeeded("Home", SetupResult4))
		SetupResult.advance(120)
		ExpectFunction(TrackResult.status).toBe("pending")
		SetupResult.set.identity(4, "signedIn")
		ExpectFunction(#SetupResult3).toBe(1)
	end)
	ItFunction("sends a request that is not userScoped even while the user is unknown", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup()
		SetupResult.set.signInState("unknown")
		SetupResult2.fetchIfNeeded("Home", SetupResult4)
		ExpectFunction(#SetupResult3).toBe(1)
	end)
	ItFunction("fences a userScoped send in flight at sign-out", function()
		-- upvalues: setup (upval), track (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup()
		SetupResult4.userScoped = true
		local TrackResult = track(SetupResult2.fetchIfNeeded("Home", SetupResult4))
		ExpectFunction(#SetupResult3).toBe(1)
		SetupResult.set.identity(nil, "signedOut")
		SetupResult3[1].resolve("late")
		ExpectFunction(TrackResult.value).toBe(nil)
		ExpectFunction(SetupResult2.entry("Home").data()).toBe(nil)
	end)
	ItFunction("bumps generation after an identity reset, once the key is already cleared", function()
		-- upvalues: setup (upval), SignalsModule (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup()
		SetupResult2.fetchIfNeeded("Home", SetupResult4)
		SetupResult3[1].resolve("user1")
		local List = {}
		local Effect: () -> () = SignalsModule.createEffect(function(p2)
			-- upvalues: List (copy), SetupResult2 (copy)
			table.insert(List, {
				generation = SetupResult2.generation(p2),
				data = SetupResult2.entry("Home").data(false)
			})
		end)
		SetupResult.set.userId(2)
		Effect()
		ExpectFunction(List).toEqual({
			{ generation = 0, data = "user1" },
			{ generation = 1, data = nil }
		})
	end)
	ItFunction("routes refresh through the registered handler, not the last request", function()
		-- upvalues: setup (upval), PromiseModule (upval), track (upval), ExpectFunction (upval)
		local _, SetupResult2, SetupResult3, SetupResult4 = setup()
		SetupResult2.fetchIfNeeded("Home", SetupResult4)
		SetupResult3[1].resolve("v1")
		local List = {}
		SetupResult2.entry("Home").setRefreshHandler(function(p2)
			-- upvalues: List (copy), PromiseModule (upval)
			table.insert(List, p2)
			
			return PromiseModule.resolve("handled")
		end)
		local TrackResult = track(SetupResult2.entry("Home").refresh("dismissPrompt"))
		ExpectFunction(List).toEqual({ "dismissPrompt" })
		ExpectFunction(TrackResult.value).toBe("handled")
		ExpectFunction(#SetupResult3).toBe(1)
	end)
	ItFunction("falls back to a forced fetch of the last request when no handler is registered", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local _, SetupResult2, SetupResult3, SetupResult4 = setup()
		SetupResult2.fetchIfNeeded("Home", SetupResult4)
		SetupResult3[1].resolve("v1")
		SetupResult2.entry("Home").refresh("store")
		SetupResult3[2].resolve("v2")
		ExpectFunction(SetupResult2.entry("Home").data()).toBe("v2")
	end)
	ItFunction("serves a recover() seed on failure and marks it recovered until the network answers", function()
		-- upvalues: setup (upval), track (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup()
		local List = {}
		local Copy = table.clone(SetupResult4)
		
		function Copy:recover(): string
			return "cached"
		end
		
		function Copy.onSettled(p2)
			-- upvalues: List (copy)
			table.insert(List, p2)
		end
		
		local TrackResult = track(SetupResult2.fetchIfNeeded("Home", Copy))
		SetupResult3[1].reject("offline")
		ExpectFunction(TrackResult.value).toBe("cached")
		ExpectFunction(SetupResult2.entry("Home").data()).toBe("cached")
		ExpectFunction(SetupResult2.status("Home")()).toBe("Ready")
		ExpectFunction(SetupResult2.recovered("Home")()).toBe(true)
		ExpectFunction(List[1].isRecovered).toBe(true)
		ExpectFunction(List[1].isOk).toBe(false)
		SetupResult.advance(60)
		SetupResult2.fetchIfNeeded("Home", Copy)
		SetupResult3[2].resolve("network")
		ExpectFunction(SetupResult2.recovered("Home")()).toBe(false)
		ExpectFunction(SetupResult2.entry("Home").data()).toBe("network")
	end)
	ItFunction("stamps updatedAt when a recover() seed is served, and keeps it when shown data is kept", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup()
		local Copy = table.clone(SetupResult4)
		
		function Copy:recover(): string
			return "cached"
		end
		
		SetupResult.advance(100)
		SetupResult2.fetchIfNeeded("Home", Copy)
		SetupResult.advance(5)
		SetupResult3[1].reject("offline")
		ExpectFunction(SetupResult2.updatedAt("Home")).toBe(105)
		SetupResult.advance(60)
		SetupResult2.fetchIfNeeded("Home", Copy, { shouldForce = true })
		SetupResult.advance(5)
		SetupResult3[2].reject("offline")
		ExpectFunction(SetupResult2.updatedAt("Home")).toBe(105)
	end)
	ItFunction("keeps the failure backoff for a recovered key under a staleTimeSec override", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup()
		local Copy = table.clone(SetupResult4)
		
		function Copy:recover(): string
			return "cached"
		end
		
		SetupResult2.fetchIfNeeded("Home", Copy)
		SetupResult3[1].reject("offline")
		SetupResult2.fetchIfNeeded("Home", Copy, { staleTimeSec = 30 })
		ExpectFunction(#SetupResult3).toBe(1)
		SetupResult.advance(60)
		SetupResult2.fetchIfNeeded("Home", Copy, { staleTimeSec = 30 })
		ExpectFunction(#SetupResult3).toBe(2)
	end)
	ItFunction("keeps shown data instead of failing when a recoverable fetch errors", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local _, SetupResult2, SetupResult3, SetupResult4 = setup()
		local Copy = table.clone(SetupResult4)
		
		function Copy:recover(): string
			return "seed"
		end
		
		SetupResult2.fetchIfNeeded("Home", Copy)
		SetupResult3[1].resolve("network")
		SetupResult2.fetchIfNeeded("Home", Copy, { shouldForce = true })
		SetupResult3[2].reject("offline")
		ExpectFunction(SetupResult2.entry("Home").data()).toBe("network")
		ExpectFunction(SetupResult2.status("Home")()).toBe("Ready")
	end)
	ItFunction("drops the in-flight response after refetch and hands its waiters the new one", function()
		-- upvalues: setup (upval), track (upval), ExpectFunction (upval)
		local _, SetupResult2, SetupResult3, SetupResult4 = setup()
		local TrackResult = track(SetupResult2.fetchIfNeeded("Home", SetupResult4))
		SetupResult2.refetch("Home")
		SetupResult3[1].resolve("before write")
		ExpectFunction(SetupResult2.entry("Home").data()).toBe(nil)
		SetupResult3[2].resolve("after write")
		ExpectFunction(SetupResult2.entry("Home").data()).toBe("after write")
		ExpectFunction(TrackResult.value).toBe("after write")
	end)
	ItFunction("fails a request with no response before the timeout and ignores its late response", function()
		-- upvalues: setup (upval), track (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup()
		local TrackResult = track(SetupResult2.fetchIfNeeded("Home", SetupResult4))
		SetupResult.advance(30)
		ExpectFunction(TrackResult.status).toBe("rejected")
		ExpectFunction(SetupResult2.status("Home")()).toBe("Failed")
		SetupResult3[1].resolve("late")
		ExpectFunction(SetupResult2.entry("Home").data()).toBe(nil)
	end)
	ItFunction("waits for a request's own requestTimeoutSec instead of the store's", function()
		-- upvalues: setup (upval), track (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, _, SetupResult4 = setup()
		local TrackResult = track(SetupResult2.fetchIfNeeded("Home", {
			requestTimeoutSec = 90,
			send = SetupResult4.send,
			apply = SetupResult4.apply
		}))
		SetupResult.advance(60)
		ExpectFunction(TrackResult.status).toBe("pending")
		SetupResult.advance(30)
		ExpectFunction(TrackResult.status).toBe("rejected")
	end)
	ItFunction("writes a published part while the send is in flight, and a throwing apply returns its error", function()
		-- upvalues: setup (upval), ExpectFunction (upval), identity (upval)
		local _, SetupResult2, SetupResult3, SetupResult4 = setup()
		local Publish = nil
		local Copy = table.clone(SetupResult4)
		
		function Copy.send(p2)
			-- upvalues: Publish (ref), SetupResult4 (copy)
			Publish = p2.publish
			
			return SetupResult4.send(p2)
		end
		
		SetupResult2.fetchIfNeeded("Home", Copy)
		ExpectFunction({ Publish("part") }).toEqual({ true, "part" })
		ExpectFunction(SetupResult2.entry("Home").data()).toBe("part")
		ExpectFunction(SetupResult2.status("Home")()).toBe("Ready")
		ExpectFunction(SetupResult2.isInFlight("Home")).toBe(true)
		
		function Copy.apply()
			error("bad part", 0)
		end
		
		ExpectFunction({ Publish("bad") }).toEqual({ false, "bad part" })
		Copy.apply = identity
		SetupResult3[1].resolve("done")
		ExpectFunction(SetupResult2.entry("Home").data()).toBe("done")
	end)
	ItFunction("reports one stale stage per send an identity reset drops: streamFrame after a part, else response", function()
		-- upvalues: setup (upval), ExpectFunction (upval), PromiseModule (upval), track (upval)
		local SetupResult, SetupResult2, _, SetupResult4 = setup()
		local List = {}
		local v1 = nil
		local Copy = table.clone(SetupResult4)
		
		function Copy.onStale(p2)
			-- upvalues: List (copy)
			table.insert(List, p2)
		end
		
		function Copy.send(p2)
			-- upvalues: v1 (ref), SetupResult4 (copy)
			v1 = p2
			
			return SetupResult4.send(p2)
		end
		
		SetupResult2.fetchIfNeeded("Streamed", Copy)
		SetupResult2.fetchIfNeeded("Buffered", Copy)
		v1.publish("part")
		SetupResult.set.userId(2)
		table.sort(List)
		ExpectFunction(List).toEqual({ "response", "streamFrame" })
		ExpectFunction(v1.isCurrent()).toBe(false)
		ExpectFunction({ v1.publish("late") }).toEqual({ true, nil })
		ExpectFunction(SetupResult2.entry("Buffered").data()).toBe(nil)
		local Copy1 = table.clone(Copy)
		
		function Copy1.apply(p2)
			-- upvalues: SetupResult (copy)
			SetupResult.set.userId(3)
			
			return p2
		end
		
		local List1 = {}
		
		function Copy1.send()
			-- upvalues: PromiseModule (upval), List1 (copy)
			return PromiseModule.new(function(p2)
				-- upvalues: List1 (upval)
				table.insert(List1, p2)
			end)
		end
		
		local TrackResult = track(SetupResult2.fetchLatest("Home/topic", "Home", Copy1, function(): boolean
			return true
		end))
		List1[1]("committed late")
		ExpectFunction(List[3]).toBe("cacheCommit")
		ExpectFunction(TrackResult.value).toBe(nil)
	end)
	ItFunction("fails a stream that stalls after a chunk past the request timeout, and spares one that completes in time", function()
		-- upvalues: setup (upval), track (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup()
		local Copy = table.clone(SetupResult4)
		
		function Copy.send(p2)
			-- upvalues: SetupResult4 (copy)
			p2.publish("part")
			
			return SetupResult4.send(p2)
		end
		
		local TrackResult = track(SetupResult2.fetchIfNeeded("Stalled", Copy))
		local TrackResult1 = track(SetupResult2.fetchIfNeeded("Done", Copy))
		SetupResult.advance(10)
		SetupResult3[2].resolve("full")
		SetupResult.advance(20)
		ExpectFunction(TrackResult.status).toBe("rejected")
		ExpectFunction(SetupResult2.status("Stalled")()).toBe("Failed")
		ExpectFunction(SetupResult2.entry("Stalled").data()).toBe("part")
		ExpectFunction(TrackResult1.value).toBe("full")
		ExpectFunction(SetupResult2.status("Done")()).toBe("Ready")
	end)
end)