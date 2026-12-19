local Parent = script:FindFirstAncestor("Data").Parent
local IdentityTransitionFunction = require(Parent.Data.observeIdentity).identityTransition
local ObserveIdentityFunction = require(Parent.Data.observeIdentity).observeIdentity
local CreateFakeHostModule = require(Parent.Dev.HostDev.createFakeHost)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function observeChanges(p1)
	-- upvalues: CreateFakeHostModule (copy), ObserveIdentityFunction (copy)
	local FakeHostModule = CreateFakeHostModule()
	FakeHostModule.set.userId(nil)
	local Tbl = {}
	local ObserveIdentityResult: () -> () = ObserveIdentityFunction(FakeHostModule.identity, p1, {
		fence = function()
			-- upvalues: Tbl (copy)
			table.insert(Tbl, "fence")
		end,
		clear = function()
			-- upvalues: Tbl (copy)
			table.insert(Tbl, "clear")
		end,
		fenced = function()
			-- upvalues: Tbl (copy)
			table.insert(Tbl, "fenced")
		end
	})
	local List = {}
	
	local function _(p2)
		-- upvalues: Tbl (copy), FakeHostModule (copy), List (copy)
		table.clear(Tbl)
		FakeHostModule.set.userId(p2)
		table.insert(List, table.clone(Tbl))
	end
	
	table.clear(Tbl)
	FakeHostModule.set.userId(1)
	table.insert(List, table.clone(Tbl))
	table.clear(Tbl)
	FakeHostModule.set.userId(2)
	table.insert(List, table.clone(Tbl))
	table.clear(Tbl)
	FakeHostModule.set.userId(nil)
	table.insert(List, table.clone(Tbl))
	ObserveIdentityResult()
	
	return List
end

DescribeFunction("observeIdentity", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), observeChanges (copy), IdentityTransitionFunction (copy)
	ItFunction("clear: nothing on nil to a user, fence and clear on a switch and on sign-out", function()
		-- upvalues: ExpectFunction (upval), observeChanges (upval)
		ExpectFunction((observeChanges("clear"))).toEqual({
			{},
			{ "fence", "clear", "fenced" },
			{ "fence", "clear", "fenced" }
		})
	end)
	ItFunction("keep: fences on every change and never clears", function()
		-- upvalues: ExpectFunction (upval), observeChanges (upval)
		ExpectFunction((observeChanges("keep"))).toEqual({
			{ "fence", "fenced" },
			{ "fence", "fenced" },
			{ "fence", "fenced" }
		})
	end)
	ItFunction("identityTransition gives the same answer, and none for no change", function()
		-- upvalues: ExpectFunction (upval), IdentityTransitionFunction (upval)
		ExpectFunction(IdentityTransitionFunction("clear", nil, 1)).toBe("none")
		ExpectFunction(IdentityTransitionFunction("clear", 1, 2)).toBe("fenceAndClear")
		ExpectFunction(IdentityTransitionFunction("clear", 1, nil)).toBe("fenceAndClear")
		ExpectFunction(IdentityTransitionFunction("keep", nil, 1)).toBe("fence")
		ExpectFunction(IdentityTransitionFunction("keep", 1, 1)).toBe("none")
	end)
end)