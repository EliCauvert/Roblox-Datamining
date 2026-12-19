local Parent = script:FindFirstAncestor("Impressions").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local CreateCollectionImpressionRequestsModule = require(script.Parent.createCollectionImpressionRequests)
local CreatePulseModule = require(Parent.Pulse.createPulse)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
DescribeFunction("createCollectionImpressionRequests", function()
	-- upvalues: ItFunction (copy), CreatePulseModule (copy), SignalsModule (copy), CountNodesModule (copy), CreateCollectionImpressionRequestsModule (copy), ExpectFunction (copy)
	ItFunction("builds nothing until subscribed, then calls per request, per enclosing emit and per enclosing change", function()
		-- upvalues: CreatePulseModule (upval), SignalsModule (upval), CountNodesModule (upval), CreateCollectionImpressionRequestsModule (upval), ExpectFunction (upval)
		local PulseModule = CreatePulseModule()
		local PulseModule1 = CreatePulseModule()
		local Signal, Signal2 = SignalsModule.createSignal(function()
			-- upvalues: PulseModule (copy)
			return PulseModule.pulse
		end)
		local Signal1, Signal2_1 = SignalsModule.createSignal(0)
		local v1 = nil
		ExpectFunction((CountNodesModule(function()
			-- upvalues: v1 (ref), CreateCollectionImpressionRequestsModule (upval), Signal1 (copy), Signal (copy)
			v1 = CreateCollectionImpressionRequestsModule(function(_) end, function(p1)
				-- upvalues: Signal1 (upval), Signal (upval)
				Signal1(p1)
				
				return Signal(p1)
			end)
		end))).toEqual({ signals = 0, computeds = 0, effects = 0 })
		v1.request()
		local Count = 0
		
		local function SubscribeResult() end
		
		ExpectFunction((CountNodesModule(function()
			-- upvalues: SubscribeResult (ref), v1 (ref), Count (ref)
			SubscribeResult = v1.pulse.subscribe(function()
				-- upvalues: Count (upval)
				Count += 1
			end)
		end))).toEqual({ signals = 0, computeds = 0, effects = 1 })
		ExpectFunction(Count).toBe(0)
		PulseModule.emit()
		ExpectFunction(Count).toBe(1)
		v1.request()
		ExpectFunction(Count).toBe(2)
		Signal2_1(1)
		ExpectFunction(Count).toBe(2)
		Signal2(function()
			-- upvalues: PulseModule1 (copy)
			return PulseModule1.pulse
		end)
		ExpectFunction(Count).toBe(3)
		PulseModule.emit()
		ExpectFunction(Count).toBe(3)
		PulseModule1.emit()
		ExpectFunction(Count).toBe(4)
		SubscribeResult()
		PulseModule1.emit()
		v1.request()
		ExpectFunction(Count).toBe(4)
	end)
	ItFunction("runs no effect and creates no node on a scroll event, whether a request or an enclosing emit", function()
		-- upvalues: CreatePulseModule (upval), CreateCollectionImpressionRequestsModule (upval), ExpectFunction (upval), CountNodesModule (upval)
		local PulseModule = CreatePulseModule()
		local Count = 0
		local CollectionImpressionRequestsModule = CreateCollectionImpressionRequestsModule(function(_) end, function(_)
			-- upvalues: Count (ref), PulseModule (copy)
			Count += 1
			
			return PulseModule.pulse
		end)
		local Count1 = 0
		local SubscribeResult: () -> () = CollectionImpressionRequestsModule.pulse.subscribe(function()
			-- upvalues: Count1 (ref)
			Count1 += 1
		end)
		ExpectFunction(Count).toBe(1)
		ExpectFunction((CountNodesModule(function()
			-- upvalues: CollectionImpressionRequestsModule (copy), PulseModule (copy)
			for _ = 1, 5 do
				CollectionImpressionRequestsModule.request()
				PulseModule.emit()
			end
		end))).toEqual({ signals = 0, computeds = 0, effects = 0 })
		ExpectFunction(Count1).toBe(10)
		ExpectFunction(Count).toBe(1)
		SubscribeResult()
	end)
	ItFunction("lets a nested collection hear its parent's requests directly", function()
		-- upvalues: CreateCollectionImpressionRequestsModule (upval), ExpectFunction (upval)
		local CollectionImpressionRequestsModule = CreateCollectionImpressionRequestsModule(function(_) end, function(_)
			return nil
		end)
		local CollectionImpressionRequestsModule1 = CreateCollectionImpressionRequestsModule(function(_) end, function(_)
			-- upvalues: CollectionImpressionRequestsModule (copy)
			return CollectionImpressionRequestsModule.pulse
		end)
		local Count = 0
		local SubscribeResult: () -> () = CollectionImpressionRequestsModule1.pulse.subscribe(function()
			-- upvalues: Count (ref)
			Count += 1
		end)
		CollectionImpressionRequestsModule.request()
		CollectionImpressionRequestsModule1.request()
		ExpectFunction(Count).toBe(2)
		SubscribeResult()
		CollectionImpressionRequestsModule.request()
		ExpectFunction(Count).toBe(2)
	end)
end)