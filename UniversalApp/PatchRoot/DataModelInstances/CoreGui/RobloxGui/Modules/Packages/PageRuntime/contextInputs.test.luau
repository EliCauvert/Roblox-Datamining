local Parent = script:FindFirstAncestor("PageRuntime").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local SignalsModule = require(Parent.Signals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
local config = {
	name = "Probe",
	viewModel = function(p1)
		local Count = 0
		local Count1 = 0
		local Count2 = 0
		
		local function title(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).title
		end
		
		local function hasClose(p2): boolean
			-- upvalues: p1 (copy)
			return p1.inputs(p2).onClose ~= nil
		end
		
		p1.scope.effect(function()
			-- upvalues: Count (ref), p1 (copy)
			Count += 1
			local _ = p1.peekInputs().title
		end)
		p1.scope.effect(function(p2)
			-- upvalues: Count1 (ref), p1 (copy)
			Count1 += 1
			local _ = p1.inputs(p2).title
		end)
		p1.scope.effect(function(p2)
			-- upvalues: Count2 (ref), p1 (copy)
			Count2 += 1
			
			if p1.inputs(p2).onClose == nil then
			end
		end)
		
		return {
			title = title,
			hasClose = hasClose,
			onClose = function()
				-- upvalues: p1 (copy)
				local OnCloseFunction: () -> () = p1.peekInputs().onClose
				
				if OnCloseFunction then
					OnCloseFunction()
				end
			end,
			peekTitle = function()
				-- upvalues: p1 (copy)
				return p1.peekInputs().title
			end,
			peekRuns = function()
				-- upvalues: Count (ref)
				return Count
			end,
			titleRuns = function()
				-- upvalues: Count1 (ref)
				return Count1
			end,
			closeRuns = function()
				-- upvalues: Count2 (ref)
				return Count2
			end
		}
	end,
	callbacks = { "onPick", "onClose" },
	optionalCallbacks = { "onClose" }
}

local function pick(p1)
	return p1
end

local function mountProbe()
	-- upvalues: Callback (copy), SignalsModule (copy), pick (copy), CreateViewModelParentModule (copy), config (copy)
	Callback()
	local A, A2 = SignalsModule.createSignal({ title = "A", onPick = pick })
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ attached = SignalsModule.createSignal(true) })
	
	return ViewModelParentModule.createChild(config, A)(false), A2, ViewModelParentModule2
end

DescribeFunction("ComponentContext inputs and peekInputs", function()
	-- upvalues: ItFunction (copy), mountProbe (copy), ExpectFunction (copy), pick (copy)
	ItFunction("peekInputs is untracked and returns the current value", function()
		-- upvalues: mountProbe (upval), ExpectFunction (upval), pick (upval)
		local MountProbeResult, MountProbeResult2, MountProbeResult3 = mountProbe()
		ExpectFunction(MountProbeResult.peekTitle()).toBe("A")
		MountProbeResult2({ title = "B", onPick = pick })
		ExpectFunction(MountProbeResult.peekTitle()).toBe("B")
		ExpectFunction(MountProbeResult.peekRuns()).toBe(1)
		MountProbeResult3()
	end)
	ItFunction("a getter passed on as a closure tracks like the direct read", function()
		-- upvalues: mountProbe (upval), pick (upval), ExpectFunction (upval)
		local MountProbeResult, MountProbeResult2, MountProbeResult3 = mountProbe()
		MountProbeResult2({ title = "B", onPick = pick })
		ExpectFunction(MountProbeResult.title(false)).toBe("B")
		ExpectFunction(MountProbeResult.titleRuns()).toBe(2)
		MountProbeResult3()
	end)
	ItFunction("presence is tracked: a reader re-runs when an optional callback is added or removed", function()
		-- upvalues: mountProbe (upval), ExpectFunction (upval), pick (upval)
		local MountProbeResult, MountProbeResult2, MountProbeResult3 = mountProbe()
		local CloseRunsResult: number = MountProbeResult.closeRuns()
		ExpectFunction(MountProbeResult.hasClose(false)).toBe(false)
		MountProbeResult2({
			title = "A",
			onPick = pick,
			onClose = function() end
		})
		ExpectFunction(MountProbeResult.hasClose(false)).toBe(true)
		ExpectFunction(MountProbeResult.closeRuns()).toBe(CloseRunsResult + 1)
		MountProbeResult2({ title = "A", onPick = pick })
		ExpectFunction(MountProbeResult.hasClose(false)).toBe(false)
		ExpectFunction(MountProbeResult.closeRuns()).toBe(CloseRunsResult + 2)
		MountProbeResult3()
	end)
	ItFunction("a forwarder is one function across input changes, a no-op while absent, and calls the latest callback", function()
		-- upvalues: mountProbe (upval), ExpectFunction (upval), pick (upval)
		local MountProbeResult, MountProbeResult2, MountProbeResult3 = mountProbe()
		local Count = 0
		local OnCloseFunction: () -> () = MountProbeResult.onClose
		OnCloseFunction()
		ExpectFunction(Count).toBe(0)
		MountProbeResult2({
			title = "A",
			onPick = pick,
			onClose = function()
				-- upvalues: Count (ref)
				Count += 1
			end
		})
		ExpectFunction(MountProbeResult.onClose).toBe(OnCloseFunction)
		OnCloseFunction()
		ExpectFunction(Count).toBe(1)
		MountProbeResult2({
			title = "A",
			onPick = pick,
			onClose = function()
				-- upvalues: Count (ref)
				Count += 10
			end
		})
		ExpectFunction(MountProbeResult.onClose).toBe(OnCloseFunction)
		OnCloseFunction()
		ExpectFunction(Count).toBe(11)
		MountProbeResult3()
	end)
end)