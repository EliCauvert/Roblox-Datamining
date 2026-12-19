local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local CreatePageMemoryModule = require(script.Parent.createPageMemory)
local ShellHealthTelemetryModule = require(script.Parent.Generated.ShellHealthTelemetry)
local Callback = FakeRuntimeHostsModule(AfterEach)

local function _(Name)
	return { key = `{Name}-1`, name = Name }
end

local function setup()
	-- upvalues: Callback (copy), CreatePageMemoryModule (copy), ShellHealthTelemetryModule (copy)
	local CallbackResult = Callback()
	local Flag = false
	local Callback1 = nil
	local PageMemoryModule = CreatePageMemoryModule({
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
		end,
		readMemory = function()
			return { luaHeapMB = 12, totalMemoryMB = 300 }
		end
	})
	
	return {
		changeTo = PageMemoryModule.changed,
		stop = PageMemoryModule.stop,
		show = function()
			-- upvalues: Flag (ref), Callback1 (ref)
			Flag = true
			
			if Callback1 then
				Callback1()
			end
		end,
		advance = CallbackResult.advance,
		sent = function()
			-- upvalues: CallbackResult (copy), ShellHealthTelemetryModule (upval)
			local List = {}
			
			for _, value in CallbackResult.recorded.telemetry do
				if value.config.eventName == ShellHealthTelemetryModule.eventNames.LuaAppPage_MemoryMB then
					local CustomFields = value.data and value.data.customFields
					table.insert(List, `{CustomFields and CustomFields.route}:{CustomFields and CustomFields.scope}:{value.value}`)
				end
			end
			return List
		end
	}
end

DescribeFunction("createPageMemory", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("samples both scopes when the page is drawn and every 30 s after, until a new page", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.changeTo({ key = "Home-1", name = "Home" })
		SetupResult.advance(40)
		ExpectFunction(SetupResult.sent()).toEqual({})
		SetupResult.show()
		ExpectFunction(SetupResult.sent()).toEqual({ "Home:luaHeap:12", "Home:total:300" })
		SetupResult.advance(30)
		ExpectFunction(#SetupResult.sent()).toBe(4)
		SetupResult.changeTo({ key = "Games-1", name = "Games" })
		SetupResult.advance(30)
		ExpectFunction(#SetupResult.sent()).toBe(4)
		SetupResult.show()
		ExpectFunction(SetupResult.sent()[5]).toBe("Games:luaHeap:12")
		SetupResult.stop()
		SetupResult.advance(60)
		ExpectFunction(#SetupResult.sent()).toBe(6)
	end)
end)