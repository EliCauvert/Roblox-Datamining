local Parent = script:FindFirstAncestor("Impressions").Parent
local CreatePulseModule = require(Parent.Pulse.createPulse)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local AfterEach = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local AcquireVisibilityScanModule = require(script.Parent.acquireVisibilityScan)
local Callback = FakeRuntimeHostsModule(AfterEach)
local config = { min = Vector2.new(0, 100), max = Vector2.new(1000, 900) }
local Timing = { intervalSec = 1 }

local function _()
	return {
		Visible = true,
		AbsolutePosition = Vector2.new(0, 400),
		AbsoluteSize = Vector2.new(100, 100)
	}
end

local function counted(p1)
	return {
		collect = function()
			-- upvalues: p1 (copy)
			p1.passes += 1
			
			return {
				{
					Visible = true,
					AbsolutePosition = Vector2.new(0, 400),
					AbsoluteSize = Vector2.new(100, 100)
				}
			}
		end,
		onScanned = function() end
	}
end

ItFunction("runs one pass per request for any number of batches on the same bounds and timing", function()
	-- upvalues: Callback (copy), SignalsModule (copy), config (copy), CreatePulseModule (copy), AcquireVisibilityScanModule (copy), Timing (copy), counted (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local Signal = SignalsModule.createSignal(config)
	local config1 = { passes = 0 }
	local t = {}
	local RegisterResults = {}
	
	for i = 1, 20 do
		local PulseModule = CreatePulseModule()
		t[i] = PulseModule
		RegisterResults[i] = AcquireVisibilityScanModule({ contentBounds = Signal, timing = Timing }).register(if i == 1 then counted(config1) else {
			collect = function()
				return nil
			end,
			onScanned = function() end
		}, PulseModule.pulse)
	end
	CallbackResult.advance(2)
	ExpectFunction(config1.passes).toBe(2)
	local Passes = config1.passes
	
	for i1 = 1, 20 do
		t[i1].emit()
		CallbackResult.advance(0.05)
	end
	CallbackResult.advance(2)
	ExpectFunction(config1.passes - Passes <= 2).toBe(true)
	
	for _, registerResult in RegisterResults do
		registerResult.remove()
	end
end)
ItFunction("gives other bounds or timing a scan of their own, and ends a scan with its last batch", function()
	-- upvalues: Callback (copy), SignalsModule (copy), config (copy), CreatePulseModule (copy), AcquireVisibilityScanModule (copy), Timing (copy), counted (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local Signal = SignalsModule.createSignal(config)
	local Signal1 = SignalsModule.createSignal(config)
	local config1 = { passes = 0 }
	local PulseModule = CreatePulseModule()
	local RegisterResult = AcquireVisibilityScanModule({ contentBounds = Signal, timing = Timing }).register(counted(config1), PulseModule.pulse)
	local RegisterResult1 = AcquireVisibilityScanModule({ contentBounds = Signal1, timing = Timing }).register((counted(config1)))
	CallbackResult.advance(1)
	ExpectFunction(config1.passes).toBe(2)
	PulseModule.emit()
	CallbackResult.advance(1)
	ExpectFunction(config1.passes).toBe(3)
	RegisterResult.remove()
	PulseModule.emit()
	CallbackResult.advance(1)
	ExpectFunction(config1.passes).toBe(3)
	local RegisterResult2 = AcquireVisibilityScanModule({ contentBounds = Signal, timing = Timing }).register((counted(config1)))
	CallbackResult.advance(1)
	ExpectFunction(config1.passes).toBe(4)
	RegisterResult2.remove()
	RegisterResult1.remove()
end)