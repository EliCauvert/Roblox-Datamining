local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local CreateGateModule = require(Squads.createGate)
local Callback = FakeRuntimeHostsModule(AfterEach)
local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
DefaultHostFlagsModuleResult.isSquadEnabled = true
DescribeFunction("createGate", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), CreateGateModule (copy), Callback (copy), DefaultHostFlagsModuleResult (copy), SignalsModule (copy)
	ItFunction("policy default: CanAccessParty (unset allows, false refuses, true allows)", function()
		-- upvalues: ExpectFunction (upval), CreateGateModule (upval), Callback (upval), DefaultHostFlagsModuleResult (upval)
		ExpectFunction(CreateGateModule(Callback({ flags = DefaultHostFlagsModuleResult }))(false)).toBe(true)
		ExpectFunction(CreateGateModule(Callback({
			flags = DefaultHostFlagsModuleResult,
			policies = { CanAccessParty = true }
		}))(false)).toBe(true)
		ExpectFunction(CreateGateModule(Callback({
			flags = DefaultHostFlagsModuleResult,
			policies = { CanAccessParty = false }
		}))(false)).toBe(false)
	end)
	ItFunction("closes when CanAccessParty is set to false, and opens when it is set true", function()
		-- upvalues: Callback (upval), DefaultHostFlagsModuleResult (upval), CreateGateModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback({
			flags = DefaultHostFlagsModuleResult,
			policies = { CanAccessParty = true }
		})
		local GateModule = CreateGateModule(CallbackResult)
		local List = {}
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: List (copy), GateModule (copy)
			table.insert(List, GateModule(p1))
		end)
		ExpectFunction(List[#List]).toBe(true)
		CallbackResult.set.policies({ CanAccessParty = false })
		ExpectFunction(List[#List]).toBe(false)
		CallbackResult.set.policies({ CanAccessParty = true })
		ExpectFunction(List[#List]).toBe(true)
		Effect()
	end)
end)