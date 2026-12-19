local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local SignalsModule = require(Parent.Signals)
local CreateTabsInForceModule = require(Parent.AppShell.createTabsInForce)
local config = { home = true, chat = false }
local config1 = { home = true, chat = false, build = true }
local config2 = { home = true, chat = true, build = true }

local function setup()
	-- upvalues: config (copy), SignalsModule (copy), CreateTabsInForceModule (copy)
	local config1 = config
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local TabsInForceModule = CreateTabsInForceModule({
		read = function()
			-- upvalues: config1 (ref)
			return config1
		end,
		policyUserId = Signal
	})
	
	return {
		tabs = TabsInForceModule,
		bind = function(p1, p2)
			-- upvalues: config1 (ref), Signal2 (copy)
			config1 = p2
			Signal2(p1)
		end,
		write = function(p1)
			-- upvalues: config1 (ref)
			config1 = p1
		end,
		shown = function()
			-- upvalues: TabsInForceModule (copy)
			return TabsInForceModule.tabsEnabled(false)
		end
	}
end

DescribeFunction("createTabsInForce", function()
	-- upvalues: ItFunction (copy), setup (copy), config2 (copy), ExpectFunction (copy), config (copy), config1 (copy), SignalsModule (copy)
	ItFunction("signed-out path: reads at launch only; writes before a sign-in change nothing", function()
		-- upvalues: setup (upval), config2 (upval), ExpectFunction (upval), config (upval)
		local SetupResult = setup()
		SetupResult.write(config2)
		ExpectFunction(SetupResult.shown()).toEqual(config)
	end)
	ItFunction("reset after the local player change: the user's policy at the reset; a later write changes nothing", function()
		-- upvalues: setup (upval), config1 (upval), ExpectFunction (upval), config2 (upval)
		local SetupResult = setup()
		SetupResult.bind(42, config1)
		SetupResult.tabs.atSignIn(42)
		ExpectFunction(SetupResult.shown()).toEqual(config1)
		SetupResult.write(config2)
		ExpectFunction(SetupResult.shown()).toEqual(config1)
	end)
	ItFunction("reset before the local player change: the signed-out policy, then the user's at the move, then nothing", function()
		-- upvalues: setup (upval), ExpectFunction (upval), config (upval), config2 (upval), config1 (upval)
		local SetupResult = setup()
		SetupResult.tabs.atSignIn(42)
		ExpectFunction(SetupResult.shown()).toEqual(config)
		SetupResult.write(config2)
		ExpectFunction(SetupResult.shown()).toEqual(config)
		SetupResult.bind(42, config1)
		ExpectFunction(SetupResult.shown()).toEqual(config1)
		SetupResult.write(config2)
		ExpectFunction(SetupResult.shown()).toEqual(config1)
	end)
	ItFunction("a move to another user's key changes nothing", function()
		-- upvalues: setup (upval), config2 (upval), ExpectFunction (upval), config (upval)
		local SetupResult = setup()
		SetupResult.tabs.atSignIn(42)
		SetupResult.bind(7, config2)
		ExpectFunction(SetupResult.shown()).toEqual(config)
	end)
	ItFunction("reruns no reader when a read gives the same tab set", function()
		-- upvalues: setup (upval), SignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.tabs.atSignIn(42)
		local Count = 0
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: SetupResult (copy), Count (ref)
			SetupResult.tabs.tabsEnabled(p1)
			Count += 1
		end)
		SetupResult.bind(42, { home = true, chat = false })
		ExpectFunction(Count).toBe(1)
		Effect()
	end)
	ItFunction("a move after the user left changes nothing", function()
		-- upvalues: setup (upval), config1 (upval), ExpectFunction (upval), config (upval)
		local SetupResult = setup()
		SetupResult.tabs.atSignIn(42)
		SetupResult.tabs.atUserLeft()
		SetupResult.bind(42, config1)
		ExpectFunction(SetupResult.shown()).toEqual(config)
	end)
end)