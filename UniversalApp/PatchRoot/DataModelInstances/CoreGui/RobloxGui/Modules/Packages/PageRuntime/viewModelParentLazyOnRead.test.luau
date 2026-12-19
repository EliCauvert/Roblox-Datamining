local Parent = script:FindFirstAncestor("PageRuntime").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local SignalsModule = require(Parent.Signals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback1 = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
local Callback = nil
local Count = 0

local function Item(p1)
	-- upvalues: Count (ref), Callback (ref)
	Count += 1
	local Flag = false
	p1.scope.onDispose(function()
		-- upvalues: Flag (ref)
		Flag = true
	end)
	
	if Callback ~= nil then
		Callback()
	end
	return {
		attached = p1.attached,
		disposed = function()
			-- upvalues: Flag (ref)
			return Flag
		end
	}
end

local Definition = {
	name = "Item",
	viewModel = Item,
	key = function(p1)
		return p1.id
	end
}

local function identityOf(p1)
	return p1.id
end

local function inputsOf(p1)
	return p1
end

local function setup(p1)
	-- upvalues: Callback1 (copy), Count (ref), Callback (ref), SignalsModule (copy), CreateViewModelParentModule (copy), identityOf (copy), Definition (copy), inputsOf (copy)
	Callback1()
	Count = 0
	Callback = nil
	local Signal = SignalsModule.createSignal({ { id = "first" }, { id = "second" } })
	local Signal1, Signal2 = SignalsModule.createSignal(false)
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	local Children, Children2 = ViewModelParentModule.createChildren(Signal, {
		identity = identityOf,
		definition = Definition,
		inputs = inputsOf,
		lazy = if p1 then "onRead" else "onAttach",
		attached = function(_, p2)
			-- upvalues: Signal1 (copy)
			return Signal1(p2)
		end
	})
	
	return Children, Children2, Signal2, ViewModelParentModule2
end

DescribeFunction("createChildren lazy onRead", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), Count (ref), SignalsModule (copy), Callback (ref), Callback1 (copy), Item (copy), Definition (copy), CreateViewModelParentModule (copy), identityOf (copy), inputsOf (copy)
	ItFunction("SHOULD NOT build the child WHEN the lookup is read and the list is lazy onAttach", function()
		-- upvalues: setup (upval), ExpectFunction (upval), Count (upval)
		local _, SetupResult2 = setup(false)
		ExpectFunction(SetupResult2("first")).toBeNil()
		ExpectFunction(Count).toBe(0)
	end)
	ItFunction("SHOULD build the child on the first lookup, detached, and keep the same one WHEN the gate opens", function()
		-- upvalues: setup (upval), ExpectFunction (upval), Count (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup(true)
		local First = SetupResult2("first")
		ExpectFunction(First).never.toBeNil()
		ExpectFunction(First.attached(false)).toBe(false)
		ExpectFunction(SetupResult2("first")).toBe(First)
		ExpectFunction(Count).toBe(1)
		ExpectFunction(#SetupResult(false)).toBe(0)
		SetupResult3(true)
		ExpectFunction(#SetupResult(false)).toBe(2)
		ExpectFunction(SetupResult2("first")).toBe(First)
		ExpectFunction(First.attached(false)).toBe(true)
		ExpectFunction(Count).toBe(2)
	end)
	ItFunction("SHOULD notify no subscriber of the list WHEN the lookup builds a child", function()
		-- upvalues: setup (upval), SignalsModule (upval), ExpectFunction (upval), Count (upval)
		local SetupResult, SetupResult2 = setup(true)
		local Count1 = 0
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: SetupResult (copy), Count1 (ref)
			SetupResult(p1)
			Count1 += 1
		end)
		local Count2: number = Count1
		SetupResult2("first")
		ExpectFunction(Count).toBe(1)
		ExpectFunction(Count1).toBe(Count2)
		Effect()
	end)
	ItFunction("SHOULD build nothing WHEN the lookup is read during a reconcile", function()
		-- upvalues: setup (upval), Callback (upval), ExpectFunction (upval), Count (upval)
		local _, SetupResult2, SetupResult3 = setup(true)
		local Count1 = 0
		
		Callback = function()
			-- upvalues: SetupResult2 (copy), Count1 (ref)
			if SetupResult2("second") ~= nil then
				Count1 += 1
			end
		end
		
		SetupResult3(true)
		ExpectFunction(Count).toBe(2)
		ExpectFunction(Count1).toBe(0)
	end)
	ItFunction("SHOULD build nothing WHEN the lookup is read after the parent is disposed", function()
		-- upvalues: setup (upval), ExpectFunction (upval), Count (upval)
		local _, SetupResult2, _, SetupResult4 = setup(true)
		SetupResult4()
		ExpectFunction(SetupResult2("first")).toBeNil()
		ExpectFunction(Count).toBe(0)
	end)
	ItFunction("SHOULD dispose the built child WHEN its parent is disposed", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local _, SetupResult2, _, SetupResult4 = setup(true)
		local First = SetupResult2("first")
		ExpectFunction(First.disposed()).toBe(false)
		SetupResult4()
		ExpectFunction(First.disposed()).toBe(true)
	end)
	ItFunction("SHOULD return nil and build nothing WHEN the lookup is read for an identity absent from the source", function()
		-- upvalues: setup (upval), ExpectFunction (upval), Count (upval)
		local _, SetupResult2 = setup(true)
		ExpectFunction(SetupResult2("missing")).toBeNil()
		ExpectFunction(Count).toBe(0)
	end)
	ItFunction("SHOULD replace the lookup-built child WHEN the entry's definition changes before the gate opens", function()
		-- upvalues: Callback1 (upval), Count (upval), Callback (upval), Item (upval), Definition (upval), SignalsModule (upval), CreateViewModelParentModule (upval), identityOf (upval), inputsOf (upval), ExpectFunction (upval)
		Callback1()
		Count = 0
		Callback = nil
		local config = { name = "Other", viewModel = Item, key = Definition.key }
		local Signal, Signal2 = SignalsModule.createSignal({ { id = "first" } })
		local Signal1, Signal2_1 = SignalsModule.createSignal(false)
		local Children, Children2 = CreateViewModelParentModule().createChildren(Signal, {
			lazy = "onRead",
			identity = identityOf,
			definition = function(_)
				-- upvalues: Signal1 (copy), config (copy), Definition (upval)
				return if Signal1(false) then config else Definition
			end,
			inputs = inputsOf,
			attached = function(): boolean
				return false
			end
		})
		local First = Children2("first")
		ExpectFunction(First).never.toBeNil()
		Signal2_1(true)
		Signal2({ { id = "first" } })
		Children(false)
		local First1 = Children2("first")
		ExpectFunction(First1).never.toBeNil()
		ExpectFunction(First1).never.toBe(First)
		ExpectFunction(First.disposed()).toBe(true)
		ExpectFunction(First1.disposed()).toBe(false)
		ExpectFunction(Count).toBe(2)
	end)
end)