local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local CreateBackTimeModule = require(script.Parent.createBackTime)
local ShellHealthTelemetryModule = require(script.Parent.Generated.ShellHealthTelemetry)
local Callback = FakeRuntimeHostsModule(AfterEach)

local function _(Name)
	return { key = `{Name}-1`, name = Name }
end

local function setup()
	-- upvalues: Callback (copy), CreateBackTimeModule (copy), ShellHealthTelemetryModule (copy)
	local CallbackResult = Callback()
	local Flag = false
	local Callback1 = nil
	local BackTimeModule = CreateBackTimeModule({
		isShown = function()
			-- upvalues: Flag (ref)
			return Flag
		end,
		clock = CallbackResult.clock,
		onFrame = function(p1)
			-- upvalues: Callback1 (ref)
			Callback1 = p1
			
			return function()
				-- upvalues: Callback1 (upval)
				Callback1 = nil
			end
		end
	})
	
	return {
		host = CallbackResult,
		home = { key = "Home-1", name = "Home" },
		stop = BackTimeModule.stop,
		changeTo = function(Home, p1)
			-- upvalues: BackTimeModule (copy)
			BackTimeModule.changed(Home, p1)
		end,
		show = function()
			-- upvalues: Flag (ref)
			Flag = true
		end,
		frame = function()
			-- upvalues: Callback1 (ref)
			if Callback1 then
				Callback1()
			end
		end,
		sent = function()
			-- upvalues: CallbackResult (copy), ShellHealthTelemetryModule (upval)
			local List = {}
			
			for _, value in CallbackResult.recorded.telemetry do
				if value.config.eventName == ShellHealthTelemetryModule.eventNames.LuaAppNavigation_BackTime then
					local Data = value.data
					local Route = Data and (Data.customFields and Data.customFields.route)
					table.insert(List, {
						value = value.value or 0,
						route = if type(Route) == "string" then Route else nil
					})
				end
			end
			return List
		end
	}
end

DescribeFunction("createBackTime", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("sends the milliseconds from a Back to the frame that draws the revealed page", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.changeTo(SetupResult.home, "back")
		SetupResult.host.advance(0.016)
		SetupResult.frame()
		ExpectFunction(SetupResult.sent()).toEqual({})
		SetupResult.host.advance(0.016)
		SetupResult.show()
		SetupResult.frame()
		ExpectFunction(SetupResult.sent()[1].route).toBe("Home")
		ExpectFunction((math.round(SetupResult.sent()[1].value))).toBe(32)
		SetupResult.frame()
		ExpectFunction(#SetupResult.sent()).toBe(1)
		SetupResult.stop()
	end)
	ItFunction("does not time a change another cause made", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.show()
		SetupResult.changeTo(SetupResult.home, "navigate")
		SetupResult.frame()
		ExpectFunction(SetupResult.sent()).toEqual({})
		SetupResult.stop()
	end)
end)