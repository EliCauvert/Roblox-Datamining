local JestGlobalsModule = require(script:FindFirstAncestor("AdaptivityDev").Parent.Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local CreateTestSafeAreaModule = require(script.Parent.createTestSafeArea)
DescribeFunction("createTestSafeArea", function()
	-- upvalues: ItFunction (copy), CreateTestSafeAreaModule (copy), ExpectFunction (copy)
	ItFunction("starts at none, reads a set preset and resets", function()
		-- upvalues: CreateTestSafeAreaModule (upval), ExpectFunction (upval)
		local TestSafeAreaModule = CreateTestSafeAreaModule()
		ExpectFunction(TestSafeAreaModule.get(false)).toEqual({
			left = 0,
			top = 0,
			right = 0,
			bottom = 0,
			coreUiTop = 0
		})
		TestSafeAreaModule.set(TestSafeAreaModule.presets.notch)
		ExpectFunction(TestSafeAreaModule.get(false).top).toBe(47)
		TestSafeAreaModule.set(TestSafeAreaModule.presets.notchLandscape)
		ExpectFunction(TestSafeAreaModule.get(false).left).toBe(47)
		TestSafeAreaModule.reset()
		ExpectFunction(TestSafeAreaModule.get(false)).toEqual(TestSafeAreaModule.presets.none)
	end)
end)