local JestGlobalsModule = require(script:FindFirstAncestor("SduiCollections").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local CapItemHeightModule = require(script.Parent.capItemHeight)
DescribeFunction("capItemHeight", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), CapItemHeightModule (copy)
	ItFunction("SHOULD cap the height at maxItemHeight times the scale, and leave a lower height alone", function()
		-- upvalues: ExpectFunction (upval), CapItemHeightModule (upval)
		ExpectFunction(CapItemHeightModule(300, 200, 1)).toBe(200)
		ExpectFunction(CapItemHeightModule(300, 200, 1.5)).toBe(300)
		ExpectFunction(CapItemHeightModule(300, 200, 2)).toBe(300)
		ExpectFunction(CapItemHeightModule(500, 200, 2)).toBe(400)
	end)
	ItFunction("SHOULD leave the height unchanged without maxItemHeight", function()
		-- upvalues: ExpectFunction (upval), CapItemHeightModule (upval)
		ExpectFunction(CapItemHeightModule(300, nil, 2)).toBe(300)
	end)
end)