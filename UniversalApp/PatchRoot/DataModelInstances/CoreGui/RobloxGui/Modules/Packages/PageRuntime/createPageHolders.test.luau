local Parent = script:FindFirstAncestor("PageRuntime").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local CreatePageHoldersModule = require(script.Parent.createPageHolders)
local RunCleanupsModule = require(Parent.AppShell.runCleanups)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function testScope(p1)
	-- upvalues: RunCleanupsModule (copy)
	local List = {}
	
	return {
		onDispose = function(p2)
			-- upvalues: List (copy)
			table.insert(List, p2)
		end
	}, function()
		-- upvalues: RunCleanupsModule (upval), List (copy), p1 (copy)
		RunCleanupsModule(List, p1 or function() end)
	end
end

DescribeFunction("createPageHolders", function()
	-- upvalues: ItFunction (copy), SignalsModule (copy), CreatePageHoldersModule (copy), testScope (copy), ExpectFunction (copy)
	ItFunction("reloads on an identity reset while held, and not after the last holder goes", function()
		-- upvalues: SignalsModule (upval), CreatePageHoldersModule (upval), testScope (upval), ExpectFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal(0)
		local Count = 0
		local Page = CreatePageHoldersModule({
			name = "Page",
			generation = Signal,
			reload = function()
				-- upvalues: Count (ref)
				Count += 1
			end
		})
		local TestScopeResult, TestScopeResult2 = testScope()
		local TestScopeResult1, TestScopeResult2_1 = testScope()
		ExpectFunction(Page.hold("A", TestScopeResult)).toBe(true)
		ExpectFunction(Page.hold("B", TestScopeResult1)).toBe(true)
		ExpectFunction(Page.hold("A", TestScopeResult)).toBe(false)
		ExpectFunction(Page.front(false).key).toBe("B")
		Signal2(1)
		ExpectFunction(Count).toBe(1)
		TestScopeResult2_1()
		ExpectFunction(Page.front(false).key).toBe("A")
		ExpectFunction(Page.count(false)).toBe(1)
		TestScopeResult2()
		Signal2(2)
		ExpectFunction(Count).toBe(1)
		ExpectFunction(Page.front(false)).toBe(nil)
	end)
	ItFunction("runs every cleanup when one throws, and reports it", function()
		-- upvalues: testScope (upval), ExpectFunction (upval)
		local List = {}
		local TestScopeResult, TestScopeResult2 = testScope(function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end)
		local List1 = {}
		TestScopeResult.onDispose(function()
			-- upvalues: List1 (copy)
			table.insert(List1, "first")
		end)
		TestScopeResult.onDispose(function()
			error("boom", 0)
		end)
		TestScopeResult.onDispose(function()
			-- upvalues: List1 (copy)
			table.insert(List1, "last")
		end)
		TestScopeResult2()
		ExpectFunction(List1).toEqual({ "last", "first" })
		ExpectFunction(List).toEqual({ "boom" })
	end)
	ItFunction("releases a hold at once, once, and its scope ending later does nothing", function()
		-- upvalues: CreatePageHoldersModule (upval), SignalsModule (upval), testScope (upval), ExpectFunction (upval)
		local List = {}
		local Page = CreatePageHoldersModule({
			name = "Page",
			generation = SignalsModule.createSignal(0),
			reload = function() end,
			onReleased = function(p1)
				-- upvalues: List (copy)
				table.insert(List, p1)
			end
		})
		local TestScopeResult, TestScopeResult2 = testScope()
		Page.hold("A", TestScopeResult)
		ExpectFunction(Page.release("A")).toBe(true)
		ExpectFunction(Page.isHeld("A")).toBe(false)
		ExpectFunction(Page.release("A")).toBe(false)
		ExpectFunction(Page.release("never")).toBe(false)
		local TestScopeResult1, TestScopeResult2_1 = testScope()
		Page.hold("A", TestScopeResult1)
		TestScopeResult2()
		ExpectFunction(Page.isHeld("A")).toBe(true)
		ExpectFunction(Page.front(false).scope).toBe(TestScopeResult1)
		TestScopeResult2_1()
		ExpectFunction(Page.isHeld("A")).toBe(false)
		ExpectFunction(List).toEqual({ "A", "A" })
	end)
end)