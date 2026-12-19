local Parent = script:FindFirstAncestor("OfflineWrites").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local OverrideHostScopeModule = require(Parent.Dev.HostDev.overrideHostScope)
local CreateOfflineQueueModule = require(script.Parent.createOfflineQueue)
local OfflineWritesTelemetryModule = require(script.Parent.Generated.OfflineWritesTelemetry)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
local config = {
	name = "SetVote",
	method = "PATCH",
	base = "apis",
	path = "/votes/{id}",
	retry = false,
	body = { vote = { kind = "field", field = "vote" } }
}
local config1 = { name = "SetVote", timeToLiveSec = 100 }
local config2 = { ok = false, status = 0, body = "offline", headers = {} }
local config3 = { ok = true, status = 200, body = "{}", headers = {} }

local function setup(Enabled)
	-- upvalues: Callback (copy), config3 (copy), CreateOfflineQueueModule (copy), config1 (copy), config (copy)
	local CallbackResult = Callback()
	CallbackResult.set.identity(5, "signedIn")
	local List = {}
	local t = {}
	CallbackResult.respond(function(p1)
		-- upvalues: List (copy), t (copy), config3 (upval)
		table.insert(List, `{p1.url} {p1.body or ""}`)
		
		return t[p1.url] or config3
	end)
	local config2 = { network = nil, resume = nil, reachable = nil }
	local OfflineQueueModule = CreateOfflineQueueModule(CallbackResult, function(): boolean
		-- upvalues: Enabled (copy)
		return Enabled ~= false
	end, {
		observeNetwork = function(Callback: (any) -> ())
			-- upvalues: config2 (copy)
			config2.network = Callback
			Callback("disconnected")
			
			return function() end
		end,
		observeResume = function(Resume)
			-- upvalues: config2 (copy)
			config2.resume = Resume
			
			return function() end
		end,
		observeReachable = function(Reachable)
			-- upvalues: config2 (copy)
			config2.reachable = Reachable
			
			return function() end
		end
	})
	local List1 = {}
	OfflineQueueModule.observeSettled("SetVote", function(p1)
		-- upvalues: List1 (copy)
		table.insert(List1, `{p1.key} {p1.outcome} {p1.reason or ""}`)
	end)
	
	return CallbackResult, OfflineQueueModule, config2, List, t, List1, function(p1): string
		return `https://apis.roblox.com/votes/{p1}`
	end, function(Id, Vote)
		-- upvalues: OfflineQueueModule (copy), config1 (upval), config (upval)
		return OfflineQueueModule.send(config1, tostring(Id), config, { id = Id, vote = Vote }):await()
	end
end

DescribeFunction("createOfflineQueue", function()
	-- upvalues: ItFunction (copy), setup (copy), config2 (copy), ExpectFunction (copy), OfflineWritesTelemetryModule (copy), config (copy), OverrideHostScopeModule (copy), config1 (copy), config3 (copy)
	ItFunction("holds a write that fails with no connection and rejects with queued = true", function()
		-- upvalues: setup (upval), config2 (upval), ExpectFunction (upval)
		local _, SetupResult2, _, _, SetupResult5, _, SetupResult7, SetupResult8 = setup()
		SetupResult5[SetupResult7(1)] = config2
		local Up, Up2 = SetupResult8(1, "up")
		ExpectFunction(Up).toBe(false)
		ExpectFunction(Up2.queued).toBe(true)
		ExpectFunction(SetupResult2.pending("SetVote", "1")(false)).never.toBeNil()
	end)
	ItFunction("reports a held write to telemetry as queued", function()
		-- upvalues: setup (upval), config2 (upval), ExpectFunction (upval), OfflineWritesTelemetryModule (upval)
		local SetupResult, _, _, _, SetupResult5, _, SetupResult7, SetupResult8 = setup()
		SetupResult5[SetupResult7(1)] = config2
		SetupResult8(1, "up")
		local TelemetryEntry = SetupResult.recorded.telemetry[#SetupResult.recorded.telemetry]
		ExpectFunction(TelemetryEntry.config.eventName).toBe(OfflineWritesTelemetryModule.eventNames.LuaAppOfflineWrites_Queue)
		ExpectFunction(TelemetryEntry.data).toEqual({
			eventContext = "OfflineWrites",
			customFields = {
				stage = "queued",
				reason = "",
				request = "SetVote",
				ageSec = 0,
				queueSize = 1
			}
		})
	end)
	ItFunction("does not hold a transport failure while the engine reports Connected", function()
		-- upvalues: setup (upval), config2 (upval), ExpectFunction (upval)
		local _, SetupResult2, SetupResult3, _, SetupResult5, _, SetupResult7, SetupResult8 = setup()
		SetupResult3.network("connected")
		SetupResult5[SetupResult7(1)] = config2
		local Up, Up2 = SetupResult8(1, "up")
		ExpectFunction(Up).toBe(false)
		ExpectFunction(Up2.queued).toBeNil()
		ExpectFunction(SetupResult2.pending("SetVote", "1")(false)).toBeNil()
	end)
	ItFunction("never holds a write the server answered, whatever the status", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local _, SetupResult2, _, _, SetupResult5, _, SetupResult7, SetupResult8 = setup()
		SetupResult5[SetupResult7(1)] = { ok = false, status = 500, body = "{}", headers = {} }
		local Up, Up2 = SetupResult8(1, "up")
		ExpectFunction(Up).toBe(false)
		ExpectFunction(Up2.queued).toBeNil()
		ExpectFunction(SetupResult2.pending("SetVote", "1")(false)).toBeNil()
	end)
	ItFunction("sends the held write when the network returns, then settles it sent", function()
		-- upvalues: setup (upval), config2 (upval), ExpectFunction (upval)
		local _, SetupResult2, SetupResult3, SetupResult4, SetupResult5, SetupResult6, SetupResult7, SetupResult8 = setup()
		SetupResult5[SetupResult7(1)] = config2
		SetupResult8(1, "up")
		SetupResult5[SetupResult7(1)] = nil
		SetupResult3.network("connected")
		ExpectFunction(#SetupResult4).toBe(2)
		ExpectFunction(SetupResult6).toEqual({ "1 sent " })
		ExpectFunction(SetupResult2.pending("SetVote", "1")(false)).toBeNil()
	end)
	ItFunction("drains on an app resume and on the network answering", function()
		-- upvalues: setup (upval), config2 (upval), ExpectFunction (upval)
		local _, _, SetupResult3, SetupResult4, SetupResult5, _, SetupResult7, SetupResult8 = setup()
		SetupResult5[SetupResult7(1)] = config2
		SetupResult5[SetupResult7(2)] = config2
		SetupResult8(1, "up")
		SetupResult8(2, "up")
		SetupResult5[SetupResult7(1)] = nil
		SetupResult3.resume()
		ExpectFunction(#SetupResult4).toBe(4)
		SetupResult5[SetupResult7(2)] = nil
		SetupResult3.reachable()
		ExpectFunction(#SetupResult4).toBe(5)
	end)
	ItFunction("holds one write per key: a newer action replaces the held one, even one sent while online", function()
		-- upvalues: setup (upval), config2 (upval), ExpectFunction (upval)
		local _, SetupResult2, SetupResult3, SetupResult4, SetupResult5, _, SetupResult7, SetupResult8 = setup()
		SetupResult5[SetupResult7(1)] = config2
		SetupResult8(1, "up")
		SetupResult8(1, "down")
		SetupResult5[SetupResult7(1)] = nil
		SetupResult3.network("connected")
		ExpectFunction(#SetupResult4).toBe(3)
		ExpectFunction(SetupResult4[3]).toBe(`{SetupResult7(1)} \{"vote":"down"}`)
		SetupResult5[SetupResult7(1)] = config2
		SetupResult8(1, "up")
		SetupResult5[SetupResult7(1)] = nil
		SetupResult8(1, "down")
		ExpectFunction(SetupResult2.pending("SetVote", "1")(false)).toBeNil()
	end)
	ItFunction("sends oldest first and stops at the first transport failure, keeping the rest", function()
		-- upvalues: setup (upval), config2 (upval), ExpectFunction (upval)
		local _, SetupResult2, SetupResult3, SetupResult4, SetupResult5, SetupResult6, SetupResult7, SetupResult8 = setup()
		SetupResult5[SetupResult7(1)] = config2
		SetupResult5[SetupResult7(2)] = config2
		SetupResult8(1, "up")
		SetupResult8(2, "up")
		SetupResult3.network("connected")
		ExpectFunction(#SetupResult4).toBe(3)
		ExpectFunction(SetupResult6).toEqual({})
		ExpectFunction(SetupResult2.pending("SetVote", "1")(false)).never.toBeNil()
		ExpectFunction(SetupResult2.pending("SetVote", "2")(false)).never.toBeNil()
	end)
	ItFunction("drops a replay the server rejects and goes on with the next", function()
		-- upvalues: setup (upval), config2 (upval), ExpectFunction (upval)
		local _, _, SetupResult3, SetupResult4, SetupResult5, SetupResult6, SetupResult7, SetupResult8 = setup()
		SetupResult5[SetupResult7(1)] = config2
		SetupResult5[SetupResult7(2)] = config2
		SetupResult8(1, "up")
		SetupResult8(2, "up")
		SetupResult5[SetupResult7(1)] = { ok = false, status = 400, body = "{}", headers = {} }
		SetupResult5[SetupResult7(2)] = nil
		SetupResult3.network("connected")
		ExpectFunction(#SetupResult4).toBe(4)
		ExpectFunction(SetupResult6).toEqual({ "1 dropped rejected", "2 sent " })
	end)
	ItFunction("drops an entry older than its time to live", function()
		-- upvalues: setup (upval), config2 (upval), ExpectFunction (upval)
		local SetupResult, _, SetupResult3, SetupResult4, SetupResult5, SetupResult6, SetupResult7, SetupResult8 = setup()
		SetupResult5[SetupResult7(1)] = config2
		SetupResult8(1, "up")
		SetupResult5[SetupResult7(1)] = nil
		SetupResult.advance(101)
		SetupResult3.network("connected")
		ExpectFunction(#SetupResult4).toBe(1)
		ExpectFunction(SetupResult6).toEqual({ "1 dropped expired" })
	end)
	ItFunction("drops the oldest entry of a user over the cap", function()
		-- upvalues: setup (upval), config2 (upval), ExpectFunction (upval)
		local _, SetupResult2, _, _, SetupResult5, SetupResult6, SetupResult7, SetupResult8 = setup()
		
		for i = 1, 51 do
			SetupResult5[SetupResult7(i)] = config2
			SetupResult8(i, "up")
		end
		ExpectFunction(SetupResult6).toEqual({ "1 dropped overflow" })
		ExpectFunction(SetupResult2.pending("SetVote", "1")(false)).toBeNil()
		ExpectFunction(SetupResult2.pending("SetVote", "51")(false)).never.toBeNil()
	end)
	ItFunction("drops a leaving user's entries unless the request keeps them, and never sends under another user", function()
		-- upvalues: setup (upval), config2 (upval), ExpectFunction (upval), config (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4, SetupResult5, SetupResult6, SetupResult7, SetupResult8 = setup()
		SetupResult5[SetupResult7(1)] = config2
		SetupResult8(1, "up")
		SetupResult.set.identity(nil, "signedOut")
		ExpectFunction(SetupResult6).toEqual({ "1 dropped signedOut" })
		SetupResult.set.identity(5, "signedIn")
		SetupResult5[SetupResult7(2)] = config2
		SetupResult2.send({ name = "SetVote", timeToLiveSec = 100, isKept = true }, "2", config, { id = 2, vote = "up" }):await()
		SetupResult.set.identity(nil, "signedOut")
		ExpectFunction(SetupResult2.pending("SetVote", "2")(false)).toBeNil()
		SetupResult5[SetupResult7(2)] = nil
		SetupResult.set.identity(6, "signedIn")
		ExpectFunction(SetupResult2.pending("SetVote", "2")(false)).toBeNil()
		local CountSetupResult4 = #SetupResult4
		SetupResult3.resume()
		ExpectFunction(#SetupResult4).toBe(CountSetupResult4)
		SetupResult.set.identity(5, "signedIn")
		ExpectFunction(SetupResult2.pending("SetVote", "2")(false)).never.toBeNil()
		SetupResult3.resume()
		ExpectFunction(#SetupResult4).toBe(CountSetupResult4 + 1)
		ExpectFunction(SetupResult6).toEqual({ "1 dropped signedOut", "2 sent " })
	end)
	
	local function trackCancels(p1)
		local config = { count = 0 }
		local RequestFunction = p1.transport.request
		p1.transport = {
			request = function(p2, p3)
				-- upvalues: RequestFunction (copy), config (copy)
				local RequestResult = RequestFunction(p2, p3)
				
				return function()
					-- upvalues: config (upval), RequestResult (copy)
					config.count += 1
					RequestResult()
				end
			end
		}
		
		return config
	end
	
	local function _()
		-- upvalues: OverrideHostScopeModule (upval)
		local t = {}
		OverrideHostScopeModule("HttpClient.inFlightEffects", t)
		
		return function(): number
			-- upvalues: t (copy)
			local Count = 0
			
			for _ in t do
				Count += 1
			end
			return Count
		end
	end
	
	ItFunction("cancels a replay in flight when a newer write replaces it", function()
		-- upvalues: setup (upval), trackCancels (copy), OverrideHostScopeModule (upval), config2 (upval), ExpectFunction (upval), config1 (upval), config (upval)
		local SetupResult, SetupResult2, SetupResult3, _, SetupResult5, _, SetupResult7, SetupResult8 = setup()
		local TrackCancelsResult = trackCancels(SetupResult)
		local t = {}
		OverrideHostScopeModule("HttpClient.inFlightEffects", t)
		
		local function v137(): number
			-- upvalues: t (copy)
			local Count = 0
			
			for _ in t do
				Count += 1
			end
			return Count
		end
		
		SetupResult5[SetupResult7(1)] = config2
		SetupResult8(1, "up")
		local HoldResult: () -> () = SetupResult.hold()
		SetupResult3.network("connected")
		ExpectFunction(TrackCancelsResult.count).toBe(0)
		SetupResult5[SetupResult7(1)] = nil
		SetupResult2.send(config1, "1", config, { id = 1, vote = "down" })
		ExpectFunction(TrackCancelsResult.count).toBe(1)
		HoldResult()
		ExpectFunction(v137()).toBe(0)
	end)
	ItFunction("cancels a replay in flight when its user signs out", function()
		-- upvalues: setup (upval), trackCancels (copy), OverrideHostScopeModule (upval), config2 (upval), ExpectFunction (upval)
		local SetupResult, _, SetupResult3, _, SetupResult5, SetupResult6, SetupResult7, SetupResult8 = setup()
		local TrackCancelsResult = trackCancels(SetupResult)
		local t = {}
		OverrideHostScopeModule("HttpClient.inFlightEffects", t)
		
		local function v149(): number
			-- upvalues: t (copy)
			local Count = 0
			
			for _ in t do
				Count += 1
			end
			return Count
		end
		
		SetupResult5[SetupResult7(1)] = config2
		SetupResult8(1, "up")
		local HoldResult: () -> () = SetupResult.hold()
		SetupResult3.network("connected")
		SetupResult.set.identity(nil, "signedOut")
		ExpectFunction(TrackCancelsResult.count).toBe(1)
		HoldResult()
		ExpectFunction(v149()).toBe(0)
		ExpectFunction(SetupResult6).toEqual({ "1 dropped signedOut" })
	end)
	ItFunction("cancels a kept write's replay in flight at sign-out, keeping the entry for its user", function()
		-- upvalues: setup (upval), trackCancels (copy), OverrideHostScopeModule (upval), config2 (upval), config (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, _, SetupResult5, SetupResult6, SetupResult7 = setup()
		local config1 = { name = "SetVote", timeToLiveSec = 100, isKept = true }
		local TrackCancelsResult = trackCancels(SetupResult)
		local t = {}
		OverrideHostScopeModule("HttpClient.inFlightEffects", t)
		
		local function v161(): number
			-- upvalues: t (copy)
			local Count = 0
			
			for _ in t do
				Count += 1
			end
			return Count
		end
		
		SetupResult.set.identity(5, "signedIn")
		SetupResult5[SetupResult7(1)] = config2
		SetupResult2.send(config1, "1", config, { id = 1, vote = "up" }):await()
		local HoldResult: () -> () = SetupResult.hold()
		SetupResult3.network("connected")
		SetupResult.set.identity(nil, "signedOut")
		ExpectFunction(TrackCancelsResult.count).toBe(1)
		HoldResult()
		ExpectFunction(v161()).toBe(0)
		ExpectFunction(SetupResult6).toEqual({})
		SetupResult.set.identity(5, "signedIn")
		ExpectFunction(SetupResult2.pending("SetVote", "1")(false)).never.toBeNil()
	end)
	ItFunction("cancels a replay in flight when the queue is disposed", function()
		-- upvalues: setup (upval), trackCancels (copy), OverrideHostScopeModule (upval), config2 (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, _, SetupResult5, _, SetupResult7, SetupResult8 = setup()
		local TrackCancelsResult = trackCancels(SetupResult)
		local t = {}
		OverrideHostScopeModule("HttpClient.inFlightEffects", t)
		
		local function v173(): number
			-- upvalues: t (copy)
			local Count = 0
			
			for _ in t do
				Count += 1
			end
			return Count
		end
		
		SetupResult5[SetupResult7(1)] = config2
		SetupResult8(1, "up")
		local HoldResult: () -> () = SetupResult.hold()
		SetupResult3.network("connected")
		SetupResult2.dispose()
		ExpectFunction(TrackCancelsResult.count).toBe(1)
		HoldResult()
		ExpectFunction(v173()).toBe(0)
	end)
	ItFunction("keeps each user's write under its own key, never replacing or showing another user's", function()
		-- upvalues: setup (upval), config2 (upval), config (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4, SetupResult5, SetupResult6, SetupResult7 = setup()
		local config1 = { name = "SetVote", timeToLiveSec = 100, isKept = true }
		SetupResult5[SetupResult7(1)] = config2
		SetupResult2.send(config1, "1", config, { id = 1, vote = "up" }):await()
		SetupResult.set.identity(nil, "signedOut")
		SetupResult.set.identity(6, "signedIn")
		ExpectFunction(SetupResult2.pending("SetVote", "1")(false)).toBeNil()
		SetupResult2.send(config1, "1", config, { id = 1, vote = "down" }):await()
		ExpectFunction(SetupResult2.pending("SetVote", "1")(false)).never.toBeNil()
		ExpectFunction(SetupResult6).toEqual({})
		SetupResult5[SetupResult7(1)] = nil
		SetupResult.set.identity(nil, "signedOut")
		SetupResult.set.identity(5, "signedIn")
		ExpectFunction(SetupResult2.pending("SetVote", "1")(false)).never.toBeNil()
		SetupResult3.network("connected")
		ExpectFunction(#SetupResult4).toBe(3)
		ExpectFunction((string.find(SetupResult4[3], "up", 1, true))).never.toBeNil()
		ExpectFunction(SetupResult6).toEqual({ "1 sent " })
	end)
	ItFunction("does not hold an older send's failure that arrives after a newer send of its key has settled", function()
		-- upvalues: setup (upval), config2 (upval), config1 (upval), config (upval), config3 (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, _, _, SetupResult5, _, SetupResult7 = setup()
		SetupResult5[SetupResult7(1)] = config2
		local RequestFunction = SetupResult.transport.request
		local Callback: (any) -> () = nil
		SetupResult.transport = {
			request = function(p1, p2)
				-- upvalues: Callback (ref), RequestFunction (copy)
				if Callback == nil then
					Callback = p2
					
					return function() end
				else
					return RequestFunction(p1, p2)
				end
			end
		}
		local _1 = SetupResult2.send(config1, "1", config, { id = 1, vote = "up" })
		SetupResult5[SetupResult7(1)] = config3
		SetupResult2.send(config1, "1", config, { id = 1, vote = "down" }):await()
		SetupResult5[SetupResult7(1)] = config2
		Callback(config2)
		local v1, v2 = _1:await()
		ExpectFunction(v1).toBe(false)
		ExpectFunction(v2.queued).toBeNil()
		ExpectFunction(SetupResult2.pending("SetVote", "1")(false)).toBeNil()
	end)
	ItFunction("behaves as a plain send while the flag is off", function()
		-- upvalues: setup (upval), config2 (upval), ExpectFunction (upval)
		local _, SetupResult2, _, _, SetupResult5, _, SetupResult7, SetupResult8 = setup(false)
		SetupResult5[SetupResult7(1)] = config2
		local Up, Up2 = SetupResult8(1, "up")
		ExpectFunction(Up).toBe(false)
		ExpectFunction(Up2.queued).toBeNil()
		ExpectFunction(SetupResult2.pending("SetVote", "1")(false)).toBeNil()
	end)
	ItFunction("holds only the newest of two writes for one key that were both in flight when they failed", function()
		-- upvalues: setup (upval), config2 (upval), config1 (upval), config (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4, SetupResult5, _, SetupResult7 = setup()
		SetupResult5[SetupResult7(1)] = config2
		local HoldResult: () -> () = SetupResult.hold()
		local _1 = SetupResult2.send(config1, "1", config, { id = 1, vote = "up" })
		local _1_1 = SetupResult2.send(config1, "1", config, { id = 1, vote = "down" })
		HoldResult()
		_1:await()
		_1_1:await()
		ExpectFunction(#SetupResult4).toBe(2)
		SetupResult5[SetupResult7(1)] = nil
		SetupResult3.network("connected")
		ExpectFunction(#SetupResult4).toBe(3)
		ExpectFunction(SetupResult4[3]).toBe(`{SetupResult7(1)} \{"vote":"down"}`)
	end)
	ItFunction("drops nothing and tells no store when the queue is disposed with writes held", function()
		-- upvalues: setup (upval), config2 (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, _, _, SetupResult5, SetupResult6, SetupResult7, SetupResult8 = setup()
		SetupResult5[SetupResult7(1)] = config2
		SetupResult8(1, "up")
		local CountTelemetry = #SetupResult.recorded.telemetry
		SetupResult2.dispose()
		ExpectFunction(SetupResult6).toEqual({})
		ExpectFunction(#SetupResult.recorded.telemetry).toBe(CountTelemetry)
	end)
	ItFunction("goes on replaying after a settled listener throws", function()
		-- upvalues: setup (upval), config2 (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4, SetupResult5, _, SetupResult7, SetupResult8 = setup()
		SetupResult2.observeSettled("SetVote", function()
			error("listener failed")
		end)
		SetupResult5[SetupResult7(1)] = config2
		SetupResult5[SetupResult7(2)] = config2
		SetupResult8(1, "up")
		SetupResult8(2, "up")
		SetupResult5[SetupResult7(1)] = nil
		SetupResult5[SetupResult7(2)] = nil
		SetupResult3.network("connected")
		ExpectFunction(#SetupResult4).toBe(4)
		ExpectFunction(#SetupResult.takeReportedErrors()).toBe(2)
	end)
end)