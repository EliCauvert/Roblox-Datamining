local Parent = script:FindFirstAncestor("Data").Parent
local SignalsModule = require(Parent.Signals)
local CreateSignalMapModule = require(script.Parent.createSignalMap)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.describe("createSignalMap", function()
	-- upvalues: ItFunction (copy), CreateSignalMapModule (copy), SignalsModule (copy), ExpectFunction (copy)
	ItFunction("writes one key in place with one version bump, and a tracked reader reruns", function()
		-- upvalues: CreateSignalMapModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local SignalMapModule = CreateSignalMapModule({})
		local GetResult = SignalMapModule.get(false)
		local Count = 0
		local Computed = SignalsModule.createComputed(function(p1): number
			-- upvalues: Count (ref), SignalMapModule (copy)
			Count += 1
			local Count1 = 0
			
			for _ in SignalMapModule.get(p1) do
				Count1 += 1
			end
			return Count1
		end)
		ExpectFunction(Computed(false)).toBe(0)
		SignalMapModule.set("a", 1)
		ExpectFunction(SignalMapModule.get(false)).toBe(GetResult)
		ExpectFunction(GetResult.a).toBe(1)
		ExpectFunction(SignalMapModule.version(false)).toBe(1)
		ExpectFunction(Computed(false)).toBe(1)
		SignalMapModule.set("a", nil)
		ExpectFunction(GetResult.a).toBe(nil)
		ExpectFunction(SignalMapModule.version(false)).toBe(2)
		ExpectFunction(Computed(false)).toBe(0)
		ExpectFunction(Count).toBe(3)
	end)
	ItFunction("bumps nothing when a key is set to the value it holds", function()
		-- upvalues: CreateSignalMapModule (upval), ExpectFunction (upval)
		local SignalMapModule = CreateSignalMapModule({})
		SignalMapModule.set("a", 1)
		SignalMapModule.set("a", 1)
		SignalMapModule.set("b", nil)
		ExpectFunction(SignalMapModule.version(false)).toBe(1)
	end)
	ItFunction("bumps once for a batch of writes", function()
		-- upvalues: CreateSignalMapModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local SignalMapModule = CreateSignalMapModule({})
		local Count = 0
		local Computed: (any) -> () = SignalsModule.createComputed(function(p1)
			-- upvalues: Count (ref), SignalMapModule (copy)
			Count += 1
			
			return SignalMapModule.get(p1).b or 0
		end)
		Computed(false)
		SignalMapModule.update(function(p1)
			p1.a = 1
			p1.b = 2
			p1.c = 3
		end)
		ExpectFunction(SignalMapModule.version(false)).toBe(1)
		ExpectFunction(Computed(false)).toBe(2)
		ExpectFunction(Count).toBe(2)
	end)
	ItFunction("clears in place, bumping only when it held something", function()
		-- upvalues: CreateSignalMapModule (upval), ExpectFunction (upval)
		local SignalMapModule = CreateSignalMapModule({})
		local GetResult = SignalMapModule.get(false)
		SignalMapModule.clear()
		ExpectFunction(SignalMapModule.version(false)).toBe(0)
		SignalMapModule.set("a", 1)
		SignalMapModule.clear()
		ExpectFunction(SignalMapModule.get(false)).toBe(GetResult)
		ExpectFunction(GetResult.a).toBe(nil)
		ExpectFunction(SignalMapModule.version(false)).toBe(2)
	end)
	ItFunction("passes a throwing batch writer's error to the caller", function()
		-- upvalues: CreateSignalMapModule (upval), ExpectFunction (upval)
		local SignalMapModule = CreateSignalMapModule({})
		ExpectFunction(function()
			-- upvalues: SignalMapModule (copy)
			SignalMapModule.update(function()
				error("boom", 0)
			end)
		end).toThrow("boom")
	end)
end)