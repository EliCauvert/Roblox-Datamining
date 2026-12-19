local RobloxAppHost = script:FindFirstAncestor("RobloxAppHost")
local Parent = RobloxAppHost.Parent
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local CreateTestRobloxAppHostModule = require(RobloxAppHost.createTestRobloxAppHost)
DescribeFunction("RobloxAppHost createDisplayStore", function()
	-- upvalues: ItFunction (copy), CreateTestDisplayStoreModule (copy), CreateTestRobloxAppHostModule (copy), ExpectFunction (copy)
	ItFunction("returns the given store from getDisplayStore, once", function()
		-- upvalues: CreateTestDisplayStoreModule (upval), CreateTestRobloxAppHostModule (upval), ExpectFunction (upval)
		local TestDisplayStoreModule = CreateTestDisplayStoreModule({})
		local Count = 0
		local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({
			createDisplayStore = function()
				-- upvalues: Count (ref), TestDisplayStoreModule (copy)
				Count += 1
				
				return TestDisplayStoreModule
			end
		})
		ExpectFunction(TestRobloxAppHostModule.getDisplayStore()).toBe(TestDisplayStoreModule)
		ExpectFunction(TestRobloxAppHostModule.getDisplayStore()).toBe(TestDisplayStoreModule)
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("pins the viewport at the test display store's size when a test gives no store", function()
		-- upvalues: CreateTestRobloxAppHostModule (upval), ExpectFunction (upval)
		ExpectFunction(CreateTestRobloxAppHostModule().getDisplayStore().getViewportSize(false)).toEqual(Vector2.new(1280, 720))
	end)
end)