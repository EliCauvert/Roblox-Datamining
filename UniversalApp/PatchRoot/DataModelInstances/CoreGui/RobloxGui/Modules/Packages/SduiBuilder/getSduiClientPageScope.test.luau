local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local JestGlobalsModule = require(SduiBuilder.Parent.Dev.JestGlobals)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local GetSduiClientPageScopeModule = require(SduiBuilder.getSduiClientPageScope)
local Count = 0

local function _(p1): string
	-- upvalues: Count (ref)
	Count += 1
	
	return `{p1}_{Count}`
end

DescribeFunction("getSduiClientPageScope", function()
	-- upvalues: DescribeFunction (copy), ItFunction (copy), Count (ref), GetSduiClientPageScopeModule (copy), ExpectFunction (copy)
	DescribeFunction("getSignal", function()
		-- upvalues: ItFunction (upval), Count (upval), GetSduiClientPageScopeModule (upval), ExpectFunction (upval)
		ItFunction("SHOULD create a signal on first call and return the same signal on second call", function()
			-- upvalues: Count (upval), GetSduiClientPageScopeModule (upval), ExpectFunction (upval)
			Count += 1
			local SduiClientPageScopeModule = GetSduiClientPageScopeModule(`testPage_{Count}`)
			ExpectFunction((SduiClientPageScopeModule.getSignal("fieldA"))).toBe((SduiClientPageScopeModule.getSignal("fieldA")))
		end)
		ItFunction("SHOULD return nil by default for a new signal", function()
			-- upvalues: Count (upval), GetSduiClientPageScopeModule (upval), ExpectFunction (upval)
			Count += 1
			ExpectFunction((GetSduiClientPageScopeModule(`testPage_{Count}`).getSignal("fieldA")(false))).toBeNil()
		end)
		ItFunction("SHOULD return different scopes for different config keys", function()
			-- upvalues: Count (upval), GetSduiClientPageScopeModule (upval), ExpectFunction (upval)
			Count += 1
			local PageName: string = `page_{Count}`
			Count += 1
			ExpectFunction((GetSduiClientPageScopeModule(PageName).getSignal("fieldX"))).never.toBe((GetSduiClientPageScopeModule(`page_{Count}`).getSignal("fieldX")))
		end)
	end)
	DescribeFunction("set and get", function()
		-- upvalues: ItFunction (upval), Count (upval), GetSduiClientPageScopeModule (upval), ExpectFunction (upval)
		ItFunction("SHOULD return the value after set", function()
			-- upvalues: Count (upval), GetSduiClientPageScopeModule (upval), ExpectFunction (upval)
			Count += 1
			local SduiClientPageScopeModule = GetSduiClientPageScopeModule(`testPage_{Count}`)
			SduiClientPageScopeModule.set("fieldA", "hello")
			ExpectFunction(SduiClientPageScopeModule.get("fieldA")).toBe("hello")
		end)
	end)
	DescribeFunction("per-configKey isolation", function()
		-- upvalues: ItFunction (upval), Count (upval), GetSduiClientPageScopeModule (upval), ExpectFunction (upval)
		ItFunction("SHOULD isolate values between different config keys", function()
			-- upvalues: Count (upval), GetSduiClientPageScopeModule (upval), ExpectFunction (upval)
			Count += 1
			local PageName: string = `page_{Count}`
			Count += 1
			local PageName1: string = `page_{Count}`
			local SduiClientPageScopeModule = GetSduiClientPageScopeModule(PageName)
			local SduiClientPageScopeModule1 = GetSduiClientPageScopeModule(PageName1)
			SduiClientPageScopeModule.set("fieldX", "valueA")
			SduiClientPageScopeModule1.set("fieldX", "valueB")
			ExpectFunction(SduiClientPageScopeModule.get("fieldX")).toBe("valueA")
			ExpectFunction(SduiClientPageScopeModule1.get("fieldX")).toBe("valueB")
		end)
	end)
	DescribeFunction("signal reactivity", function()
		-- upvalues: ItFunction (upval), Count (upval), GetSduiClientPageScopeModule (upval), ExpectFunction (upval)
		ItFunction("SHOULD reflect updated value through getSignal after set", function()
			-- upvalues: Count (upval), GetSduiClientPageScopeModule (upval), ExpectFunction (upval)
			Count += 1
			local SduiClientPageScopeModule = GetSduiClientPageScopeModule(`testPage_{Count}`)
			SduiClientPageScopeModule.set("fieldA", "initial")
			local FieldASignal = SduiClientPageScopeModule.getSignal("fieldA")
			ExpectFunction(FieldASignal(false)).toBe("initial")
			SduiClientPageScopeModule.set("fieldA", "updated")
			ExpectFunction(FieldASignal(false)).toBe("updated")
		end)
	end)
	DescribeFunction("snapshot read (get)", function()
		-- upvalues: ItFunction (upval), Count (upval), GetSduiClientPageScopeModule (upval), ExpectFunction (upval)
		ItFunction("SHOULD handle non-string values", function()
			-- upvalues: Count (upval), GetSduiClientPageScopeModule (upval), ExpectFunction (upval)
			Count += 1
			local SduiClientPageScopeModule = GetSduiClientPageScopeModule(`testPage_{Count}`)
			SduiClientPageScopeModule.set("boolField", true)
			ExpectFunction(SduiClientPageScopeModule.get("boolField")).toBe(true)
			SduiClientPageScopeModule.set("numField", 3.14)
			ExpectFunction(SduiClientPageScopeModule.get("numField")).toBe(3.14)
			local config = { key = "val" }
			SduiClientPageScopeModule.set("tableField", config)
			ExpectFunction(SduiClientPageScopeModule.get("tableField")).toBe(config)
		end)
	end)
end)