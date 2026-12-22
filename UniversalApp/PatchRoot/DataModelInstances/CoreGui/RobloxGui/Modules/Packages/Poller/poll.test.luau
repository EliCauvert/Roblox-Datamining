local Parent = script:FindFirstAncestor("Poller").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local PollModule = require(Parent.Poller.poll)
local SignalsModule = require(Parent.Signals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)

local function setup()
	-- upvalues: Callback (copy), SignalsModule (copy), PollModule (copy)
	local CallbackResult = Callback()
	local Count = 0
	local Signal, Signal2 = SignalsModule.createSignal(true)
	local Signal1, Signal2_1 = SignalsModule.createSignal(120)
	local A, A2 = SignalsModule.createSignal("a")
	
	return {
		host = CallbackResult,
		handle = PollModule({
			initialDelay = 3,
			run = function()
				-- upvalues: Count (ref)
				Count += 1
			end,
			gate = Signal,
			interval = Signal1,
			key = A
		}),
		runs = function()
			-- upvalues: Count (ref)
			return Count
		end,
		setGate = Signal2,
		setInterval = Signal2_1,
		setKey = A2
	}
end

DescribeFunction("poll", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("pauses while the app is hidden and polls once at once on the show, then keeps its interval", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.host.advance(3.1)
		ExpectFunction(SetupResult.runs()).toBe(1)
		SetupResult.host.hide()
		SetupResult.host.advance(1000)
		ExpectFunction(SetupResult.runs()).toBe(1)
		SetupResult.host.show()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.runs()).toBe(2)
		SetupResult.host.advance(119)
		ExpectFunction(SetupResult.runs()).toBe(2)
		SetupResult.host.advance(2)
		ExpectFunction(SetupResult.runs()).toBe(3)
		SetupResult.handle.stop()
	end)
	ItFunction("runs after the initial delay, then every interval", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.host.advance(2.9)
		ExpectFunction(SetupResult.runs()).toBe(0)
		SetupResult.host.advance(0.2)
		ExpectFunction(SetupResult.runs()).toBe(1)
		SetupResult.host.advance(120)
		ExpectFunction(SetupResult.runs()).toBe(2)
		SetupResult.handle.stop()
	end)
	ItFunction("schedules nothing while the gate is closed and starts over when it opens", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.setGate(false)
		SetupResult.host.advance(1000)
		ExpectFunction(SetupResult.runs()).toBe(0)
		SetupResult.setGate(true)
		SetupResult.host.advance(2.9)
		ExpectFunction(SetupResult.runs()).toBe(0)
		SetupResult.host.advance(0.2)
		ExpectFunction(SetupResult.runs()).toBe(1)
		SetupResult.handle.stop()
	end)
	ItFunction("starts over on a key change, keeps the initial delay on an interval change, and restarts the repeat on reset", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.host.advance(2)
		SetupResult.setKey("b")
		SetupResult.host.advance(2)
		ExpectFunction(SetupResult.runs()).toBe(0)
		SetupResult.setInterval(30)
		SetupResult.host.advance(1.1)
		ExpectFunction(SetupResult.runs()).toBe(1)
		SetupResult.host.advance(20)
		SetupResult.handle.reset()
		SetupResult.host.advance(20)
		ExpectFunction(SetupResult.runs()).toBe(1)
		SetupResult.host.advance(10)
		ExpectFunction(SetupResult.runs()).toBe(2)
		SetupResult.handle.stop()
		SetupResult.host.advance(1000)
		ExpectFunction(SetupResult.runs()).toBe(2)
	end)
end)