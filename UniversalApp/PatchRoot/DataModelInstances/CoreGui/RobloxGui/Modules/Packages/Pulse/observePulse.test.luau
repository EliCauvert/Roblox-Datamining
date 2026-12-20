local Parent = script:FindFirstAncestor("Pulse").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreatePulseModule = require(Parent.Pulse.createPulse)
local ObservePulseModule = require(Parent.Pulse.observePulse)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.describe("observePulse", function()
	-- upvalues: ItFunction (copy), CreatePulseModule (copy), ObservePulseModule (copy), ExpectFunction (copy)
	ItFunction("runs once per emit and not on subscribe", function()
		-- upvalues: CreatePulseModule (upval), ObservePulseModule (upval), ExpectFunction (upval)
		local PulseModule = CreatePulseModule()
		local Count = 0
		local ObservePulseModuleResult: () -> () = ObservePulseModule(PulseModule.pulse, function()
			-- upvalues: Count (ref)
			Count += 1
		end)
		ExpectFunction(Count).toBe(0)
		PulseModule.emit()
		PulseModule.emit()
		ExpectFunction(Count).toBe(2)
		ObservePulseModuleResult()
		PulseModule.emit()
		ExpectFunction(Count).toBe(2)
	end)
	ItFunction("skips a listener disposed during an emit, and leaves the others", function()
		-- upvalues: CreatePulseModule (upval), ObservePulseModule (upval), ExpectFunction (upval)
		local PulseModule = CreatePulseModule()
		local List = {}
		
		local function v9() end
		
		ObservePulseModule(PulseModule.pulse, function()
			-- upvalues: List (copy), v9 (ref)
			table.insert(List, "first")
			v9()
		end)
		v9 = ObservePulseModule(PulseModule.pulse, function()
			-- upvalues: List (copy)
			table.insert(List, "second")
		end)
		ObservePulseModule(PulseModule.pulse, function()
			-- upvalues: List (copy)
			table.insert(List, "third")
		end)
		PulseModule.emit()
		PulseModule.emit()
		ExpectFunction(List).toEqual({ "first", "third", "first", "third" })
	end)
end)