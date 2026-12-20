local JestGlobalsModule = require(script:FindFirstAncestor("SduiBuilder").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local SduiParseHelpersModule = require(script.Parent.SduiParseHelpers)
DescribeFunction("stringifyValue cycle detection", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), SduiParseHelpersModule (copy)
	ItFunction("should return true with a cycle of three nodes", function()
		-- upvalues: ExpectFunction (upval), SduiParseHelpersModule (upval)
		local A1 = { a1 = "a1" }
		local Loop = { secondNode = { b1 = "b1", a1 = A1 } }
		A1.loop = Loop
		ExpectFunction(SduiParseHelpersModule.stringifyValue(Loop)).toBe("table-with-cycle")
	end)
	ItFunction("should return false with no cycle", function()
		-- upvalues: ExpectFunction (upval), SduiParseHelpersModule (upval)
		ExpectFunction(SduiParseHelpersModule.stringifyValue({
			firstNode = "a",
			secondNode = { thirdNode = { notALoop = "not" } }
		})).never.toBe("table-with-cycle")
	end)
end)
DescribeFunction("stringifyValue", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), SduiParseHelpersModule (copy)
	ItFunction("should return a string for a table with a cycle", function()
		-- upvalues: ExpectFunction (upval), SduiParseHelpersModule (upval)
		local A1 = { a1 = "a1" }
		local Loop = { secondNode = { b1 = "b1", a1 = A1 } }
		A1.loop = Loop
		ExpectFunction(SduiParseHelpersModule.stringifyValue(Loop)).toBe("table-with-cycle")
	end)
	ItFunction("should return string for a table with no cycle", function()
		-- upvalues: ExpectFunction (upval), SduiParseHelpersModule (upval)
		ExpectFunction(SduiParseHelpersModule.stringifyValue({
			firstNode = "a",
			secondNode = { thirdNode = { notALoop = "not" } }
		})).toContain("notALoop = not")
	end)
	ItFunction("should return string for a number", function()
		-- upvalues: ExpectFunction (upval), SduiParseHelpersModule (upval)
		ExpectFunction(SduiParseHelpersModule.stringifyValue(123)).toBe("123")
	end)
	ItFunction("should return string for nil", function()
		-- upvalues: ExpectFunction (upval), SduiParseHelpersModule (upval)
		ExpectFunction(SduiParseHelpersModule.stringifyValue(nil)).toBe("nil")
	end)
	ItFunction("should return string for function", function()
		-- upvalues: ExpectFunction (upval), SduiParseHelpersModule (upval)
		ExpectFunction(SduiParseHelpersModule.stringifyValue(function(): number
			return 3
		end)).toContain("function")
	end)
end)