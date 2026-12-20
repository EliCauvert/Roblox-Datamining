local JestGlobalsModule = require(script:FindFirstAncestor("HostDev").Parent.Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(script.Parent.allOnHostFlags)
local DefaultHostFlagsModule = require(script.Parent.defaultHostFlags)
local HostConstantsModule = require(script.Parent.hostConstants)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.describe("allOnHostFlags", function()
	-- upvalues: ItFunction (copy), DefaultHostFlagsModule (copy), AllOnHostFlagsModule (copy), HostConstantsModule (copy), ExpectFunction (copy)
	ItFunction("turns every boolean on but the host constants, and keeps config values and the input", function()
		-- upvalues: DefaultHostFlagsModule (upval), AllOnHostFlagsModule (upval), HostConstantsModule (upval), ExpectFunction (upval)
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		local AllOnHostFlagsModuleResult = AllOnHostFlagsModule(DefaultHostFlagsModuleResult)
		
		for i, value in DefaultHostFlagsModuleResult do
			if type(value) == "boolean" and not table.find(HostConstantsModule, i) then
				ExpectFunction(AllOnHostFlagsModuleResult[i]).toBe(true)
			else
				ExpectFunction(AllOnHostFlagsModuleResult[i]).toBe(value)
			end
		end
		ExpectFunction(AllOnHostFlagsModuleResult.FFlagLuaAppEnableWindowsHandheldScale).toBe(false)
		ExpectFunction(AllOnHostFlagsModuleResult.FFlagSduiReactionsComponent).toBe(true)
		ExpectFunction(AllOnHostFlagsModuleResult.FFlagDebugLuaArgCheck).toBe(true)
		ExpectFunction(DefaultHostFlagsModuleResult.FFlagDebugLuaArgCheck).toBe(false)
	end)
end)