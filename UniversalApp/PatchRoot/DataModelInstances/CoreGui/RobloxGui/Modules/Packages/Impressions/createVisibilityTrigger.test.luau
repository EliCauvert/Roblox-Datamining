local Parent = script:FindFirstAncestor("Impressions").Parent
local CreatePulseModule = require(Parent.Pulse.createPulse)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local SignalsModule = require(Parent.Signals)
local AfterEach = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local Jest = JestGlobalsModule.jest
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local CreateVisibilityTriggerModule = require(script.Parent.createVisibilityTrigger)

local function _()
	game:GetService("RunService").PreRender:Wait()
end

local Callback = FakeRuntimeHostsModule(AfterEach)
local config = { min = Vector2.new(0, 100), max = Vector2.new(1000, 900) }

local _ = function(Y)
	return {
		Visible = true,
		AbsolutePosition = Vector2.new(0, Y),
		AbsoluteSize = Vector2.new(100, 100)
	}
end

local function setup(p1)
	-- upvalues: CreatePulseModule (copy), SignalsModule (copy), CreateVisibilityTriggerModule (copy), config (copy)
	local PulseModule = CreatePulseModule()
	local Signal, Signal2 = SignalsModule.createSignal({
		Visible = true,
		AbsolutePosition = Vector2.new(0, 2000),
		AbsoluteSize = Vector2.new(100, 100)
	})
	local List = {}
	
	return CreateVisibilityTriggerModule({
		target = Signal,
		contentBounds = SignalsModule.createSignal(config),
		requests = PulseModule.pulse,
		isOnce = if p1 then p1.isOnce else nil,
		onEnter = function()
			-- upvalues: List (copy)
			table.insert(List, "enter")
		end,
		onExit = function()
			-- upvalues: List (copy)
			table.insert(List, "exit")
		end
	}), Signal, Signal2, PulseModule, List
end

ItFunction("enters when the target is on screen and exits when it is hidden", function()
	-- upvalues: Callback (copy), setup (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local SetupResult, SetupResult2, _, SetupResult4, SetupResult5 = setup()
	CallbackResult.advance(1)
	ExpectFunction(SetupResult.isVisible(false)).toBe(false)
	SetupResult2(false).AbsolutePosition = Vector2.new(0, 400)
	SetupResult4.emit()
	CallbackResult.advance(1)
	ExpectFunction(SetupResult.isVisible(false)).toBe(true)
	SetupResult2(false).Visible = false
	SetupResult4.emit()
	CallbackResult.advance(1)
	ExpectFunction(SetupResult5).toEqual({ "enter", "exit" })
	SetupResult.destroy()
end)
ItFunction("enters once with `once`, resets on a new target, and drops a pending check on destroy", function()
	-- upvalues: Callback (copy), setup (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local SetupResult, SetupResult2, _, SetupResult4, SetupResult5 = setup({ isOnce = true })
	SetupResult2(false).AbsolutePosition = Vector2.new(0, 400)
	SetupResult4.emit()
	CallbackResult.advance(1)
	SetupResult2(false).AbsolutePosition = Vector2.new(0, 2000)
	SetupResult4.emit()
	CallbackResult.advance(1)
	ExpectFunction(SetupResult5).toEqual({ "enter" })
	SetupResult.destroy()
	local SetupResult1, _, SetupResult3, SetupResult4_1, SetupResult5_1 = setup()
	SetupResult3({
		Visible = true,
		AbsolutePosition = Vector2.new(0, 400),
		AbsoluteSize = Vector2.new(100, 100)
	})
	game:GetService("RunService").PreRender:Wait()
	game:GetService("RunService").PreRender:Wait()
	game:GetService("RunService").PreRender:Wait()
	CallbackResult.advance(1)
	ExpectFunction(SetupResult1.isVisible(false)).toBe(true)
	SetupResult3({
		Visible = true,
		AbsolutePosition = Vector2.new(0, 400),
		AbsoluteSize = Vector2.new(100, 100)
	})
	ExpectFunction(SetupResult1.isVisible(false)).toBe(false)
	game:GetService("RunService").PreRender:Wait()
	game:GetService("RunService").PreRender:Wait()
	game:GetService("RunService").PreRender:Wait()
	CallbackResult.advance(1)
	ExpectFunction(SetupResult1.isVisible(false)).toBe(true)
	SetupResult4_1.emit()
	SetupResult1.destroy()
	CallbackResult.advance(1)
	ExpectFunction(SetupResult5_1).toEqual({ "enter", "exit", "enter" })
end)
ItFunction("shares one check among triggers on the same bounds: a request asks for a scan and the shared throttle runs it for them all", function()
	-- upvalues: Callback (copy), SignalsModule (copy), config (copy), CreatePulseModule (copy), CreateVisibilityTriggerModule (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local Signal = SignalsModule.createSignal(config)
	local PulseModule = CreatePulseModule()
	local Count = 0
	local t = {}
	
	for i = 1, 10 do
		local config1 = {
			Visible = true,
			AbsolutePosition = Vector2.new(0, 400),
			AbsoluteSize = Vector2.new(100, 100)
		}
		t[i] = CreateVisibilityTriggerModule({
			target = function()
				-- upvalues: Count (ref), config1 (copy)
				Count += 1
				
				return config1
			end,
			contentBounds = Signal,
			requests = if i == 1 then PulseModule.pulse else nil
		})
	end
	CallbackResult.advance(1)
	
	for _, value in t do
		ExpectFunction(value.isVisible(false)).toBe(true)
	end
	Count = 0
	PulseModule.emit()
	CallbackResult.advance(1)
	ExpectFunction(Count).toBe(10)
	
	for _, value1 in t do
		value1.destroy()
	end
end)
ItFunction("is not visible with a zero-size target, and checks again when the bounds change", function()
	-- upvalues: Callback (copy), SignalsModule (copy), config (copy), CreateVisibilityTriggerModule (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local Signal, Signal2 = SignalsModule.createSignal(config)
	local config1 = {
		Visible = true,
		AbsolutePosition = Vector2.new(0, 400),
		AbsoluteSize = Vector2.new(100, 100)
	}
	config1.AbsoluteSize = Vector2.zero
	local VisibilityTriggerModule = CreateVisibilityTriggerModule({
		target = function()
			-- upvalues: config1 (copy)
			return config1
		end,
		contentBounds = Signal
	})
	CallbackResult.advance(1)
	ExpectFunction(VisibilityTriggerModule.isVisible(false)).toBe(false)
	config1.AbsoluteSize = Vector2.new(100, 100)
	config1.AbsolutePosition = Vector2.new(0, 2000)
	Signal2({ min = Vector2.new(0, 100), max = Vector2.new(1000, 900) })
	CallbackResult.advance(1)
	ExpectFunction(VisibilityTriggerModule.isVisible(false)).toBe(false)
	Signal2({ min = Vector2.new(0, 100), max = Vector2.new(1000, 3000) })
	CallbackResult.advance(1)
	ExpectFunction(VisibilityTriggerModule.isVisible(false)).toBe(true)
	VisibilityTriggerModule.destroy()
end)
ItFunction("checks a new target after the engine's layout step: a size that lands on the next frame counts without a scroll", function()
	-- upvalues: Callback (copy), setup (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local SetupResult, _, SetupResult3, _, SetupResult5 = setup()
	CallbackResult.advance(1)
	local config = {
		Visible = true,
		AbsolutePosition = Vector2.new(0, 400),
		AbsoluteSize = Vector2.new(100, 100)
	}
	config.AbsoluteSize = Vector2.zero
	SetupResult3(config)
	local Connection = nil
	Connection = game:GetService("RunService").PreRender:Connect(function()
		-- upvalues: Connection (ref), config (copy)
		if Connection ~= nil then
			Connection:Disconnect()
		end
		config.AbsoluteSize = Vector2.new(100, 100)
	end)
	game:GetService("RunService").PreRender:Wait()
	game:GetService("RunService").PreRender:Wait()
	game:GetService("RunService").PreRender:Wait()
	CallbackResult.advance(1)
	ExpectFunction(SetupResult.isVisible(false)).toBe(true)
	ExpectFunction(SetupResult5).toEqual({ "enter" })
	SetupResult.destroy()
end)
ItFunction("checks a target that is already bound but not laid out when the trigger is created", function()
	-- upvalues: Callback (copy), CreateVisibilityTriggerModule (copy), SignalsModule (copy), config (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local config1 = {
		Visible = true,
		AbsolutePosition = Vector2.new(0, 400),
		AbsoluteSize = Vector2.new(100, 100)
	}
	config1.AbsoluteSize = Vector2.zero
	local VisibilityTriggerModule = CreateVisibilityTriggerModule({
		target = function()
			-- upvalues: config1 (copy)
			return config1
		end,
		contentBounds = SignalsModule.createSignal(config)
	})
	local Connection = nil
	Connection = game:GetService("RunService").PreRender:Connect(function()
		-- upvalues: Connection (ref), config1 (copy)
		if Connection ~= nil then
			Connection:Disconnect()
		end
		config1.AbsoluteSize = Vector2.new(100, 100)
	end)
	game:GetService("RunService").PreRender:Wait()
	game:GetService("RunService").PreRender:Wait()
	game:GetService("RunService").PreRender:Wait()
	CallbackResult.advance(1)
	ExpectFunction(VisibilityTriggerModule.isVisible(false)).toBe(true)
	VisibilityTriggerModule.destroy()
end)
ItFunction("costs 1 layout connection for ten triggers on one scan that all change target in a frame", function()
	-- upvalues: Callback (copy), Jest (copy), SignalsModule (copy), config (copy), CreateVisibilityTriggerModule (copy), ExpectFunction (copy)
	Callback()
	local GetServiceFunction = game.GetService
	local RunService = game:GetService("RunService")
	local Count = 0
	local GetService = Jest.spyOn(game, "GetService")
	GetService.mockImplementation(function(_, p1)
		-- upvalues: GetServiceFunction (copy), Count (ref), RunService (copy)
		return if p1 == "RunService" then setmetatable({
			PreRender = {
				Connect = function(_, Callback)
					-- upvalues: Count (upval), RunService (upval)
					Count += 1
					
					return RunService.PreRender:Connect(Callback)
				end
			}
		}, { __index = RunService }) else GetServiceFunction(game, p1)
	end)
	local Signal = SignalsModule.createSignal(config)
	local t = {}
	local t1 = {}
	
	for i = 1, 10 do
		local Signal1, Signal2 = SignalsModule.createSignal({
			Visible = true,
			AbsolutePosition = Vector2.new(0, 2000),
			AbsoluteSize = Vector2.new(100, 100)
		})
		t[i] = Signal2
		t1[i] = CreateVisibilityTriggerModule({ target = Signal1, contentBounds = Signal })
	end
	for _, value in t do
		value({
			Visible = true,
			AbsolutePosition = Vector2.new(0, 400),
			AbsoluteSize = Vector2.new(100, 100)
		})
	end
	ExpectFunction(Count).toBe(1)
	GetService.mockRestore()
	
	for _, value1 in t1 do
		value1.destroy()
	end
end)
ItFunction("costs a trigger at most the ruled 1 signal, no computed and 2 effects on a shared scan", function()
	-- upvalues: Callback (copy), SignalsModule (copy), config (copy), CreatePulseModule (copy), CreateVisibilityTriggerModule (copy), CountNodesModule (copy), ExpectFunction (copy)
	Callback()
	local Signal = SignalsModule.createSignal(config)
	local PulseModule = CreatePulseModule()
	local Signal1 = SignalsModule.createSignal({
		Visible = true,
		AbsolutePosition = Vector2.new(0, 2000),
		AbsoluteSize = Vector2.new(100, 100)
	})
	
	local function make()
		-- upvalues: CreateVisibilityTriggerModule (upval), Signal1 (copy), Signal (copy), PulseModule (copy)
		return CreateVisibilityTriggerModule({
			target = Signal1,
			contentBounds = Signal,
			requests = PulseModule.pulse,
			onEnter = function() end,
			onExit = function() end
		})
	end
	
	local MakeResult = make()
	local v1 = nil
	local CountNodesModuleResult = CountNodesModule(function()
		-- upvalues: v1 (ref), make (copy)
		v1 = make()
	end)
	ExpectFunction(CountNodesModuleResult.signals).toBeLessThanOrEqual(1)
	ExpectFunction(CountNodesModuleResult.computeds).toBeLessThanOrEqual(0)
	ExpectFunction(CountNodesModuleResult.effects).toBeLessThanOrEqual(2)
	v1.destroy()
	MakeResult.destroy()
end)