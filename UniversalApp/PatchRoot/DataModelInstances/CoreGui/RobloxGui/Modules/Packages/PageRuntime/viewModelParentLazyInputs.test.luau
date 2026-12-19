local Parent = script:FindFirstAncestor("PageRuntime").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local SignalsModule = require(Parent.Signals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback1 = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
local Count = 0
local Callback = nil
local Definition = {
	name = "Item",
	viewModel = function(p1)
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
			disposed = function()
				-- upvalues: Flag (ref)
				return Flag
			end
		}
	end,
	key = function(p1)
		return p1.id
	end
}

local function identityOf(p1)
	return p1.id
end

local function setup(Lazy)
	-- upvalues: Callback1 (copy), Count (ref), Callback (ref), SignalsModule (copy), CreateViewModelParentModule (copy), identityOf (copy), Definition (copy)
	Callback1()
	Count = 0
	Callback = nil
	local t = {}
	local t1 = {}
	local Signal, Signal2 = SignalsModule.createSignal({ { id = "first" }, { id = "second" }, { id = "third" } })
	local Signal1, Signal2_1 = SignalsModule.createSignal(0)
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	local Children, Children2 = ViewModelParentModule.createChildren(Signal, {
		identity = identityOf,
		definition = Definition,
		inputs = function(p1)
			-- upvalues: t (copy)
			t[p1.id] = (t[p1.id] or 0) + 1
			
			return if p1.isHidden then nil else p1
		end,
		lazy = Lazy,
		attached = if Lazy == nil then nil else function(p1, p2): boolean
			-- upvalues: Signal1 (copy), t1 (copy)
			Signal1(p2)
			
			return t1[p1] == true
		end
	})
	
	return Children, Children2, function(Key, p1)
		-- upvalues: t1 (copy), Signal2_1 (copy), Signal1 (copy)
		t1[Key] = p1
		Signal2_1(Signal1(false) + 1)
	end, Signal2, t, ViewModelParentModule2
end

DescribeFunction("createChildren lazy inputs", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), Count (ref), Callback1 (copy), SignalsModule (copy), CreateViewModelParentModule (copy), identityOf (copy), Definition (copy), Callback (ref)
	ItFunction("SHOULD build the inputs of an entry only WHEN its child is created", function()
		-- upvalues: setup (upval), ExpectFunction (upval), Count (upval)
		local OnRead, OnRead2, OnRead3, _, OnRead5 = setup("onRead")
		OnRead(false)
		ExpectFunction(OnRead5).toEqual({})
		ExpectFunction(Count).toBe(0)
		OnRead3("second", true)
		ExpectFunction(#OnRead(false)).toBe(1)
		ExpectFunction(OnRead5).toEqual({ second = 1 })
		ExpectFunction(OnRead2("third")).never.toBeNil()
		ExpectFunction(OnRead2("third")).never.toBeNil()
		ExpectFunction(OnRead5).toEqual({ second = 1, third = 1 })
		ExpectFunction(Count).toBe(2)
	end)
	ItFunction("SHOULD build the inputs of the kept children again, and of no other entry, WHEN the source changes", function()
		-- upvalues: setup (upval), ExpectFunction (upval), Count (upval)
		local OnAttach, _, OnAttach3, OnAttach4, OnAttach5 = setup("onAttach")
		OnAttach3("first", true)
		OnAttach(false)
		ExpectFunction(OnAttach5).toEqual({ first = 1 })
		OnAttach4({ { id = "first" }, { id = "second" }, { id = "third" } })
		OnAttach(false)
		ExpectFunction(OnAttach5).toEqual({ first = 2 })
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("SHOULD build the inputs of every entry WHEN the list is not lazy", function()
		-- upvalues: setup (upval), ExpectFunction (upval), Count (upval)
		local SetupResult, _, _, _, SetupResult5 = setup(nil)
		SetupResult(false)
		ExpectFunction(SetupResult5).toEqual({ first = 1, second = 1, third = 1 })
		ExpectFunction(Count).toBe(3)
	end)
	ItFunction("SHOULD create no child for an entry whose inputs are nil, in a lazy list and an eager one", function()
		-- upvalues: Callback1 (upval), SignalsModule (upval), CreateViewModelParentModule (upval), identityOf (upval), Definition (upval), ExpectFunction (upval)
		for _, value in { { lazy = "onRead" }, { lazy = nil } } do
			local Lazy = value.lazy
			Callback1()
			local Children, Children2 = CreateViewModelParentModule().createChildren(SignalsModule.createSignal({ { id = "first", isHidden = true }, { id = "second" } }), {
				identity = identityOf,
				definition = Definition,
				inputs = function(p1)
					return if p1.isHidden then nil else p1
				end,
				lazy = Lazy,
				attached = if Lazy == nil then nil else function(): boolean
					return true
				end
			})
			ExpectFunction(#Children(false)).toBe(1)
			ExpectFunction(Children2("first")).toBeNil()
			ExpectFunction(Children2("second")).never.toBeNil()
		end
	end)
	ItFunction("SHOULD dispose a kept child WHEN its inputs turn nil, and build it again WHEN they return", function()
		-- upvalues: setup (upval), ExpectFunction (upval), Count (upval)
		local OnAttach, _, OnAttach3, OnAttach4 = setup("onAttach")
		OnAttach3("first", true)
		local ViewModel = OnAttach(false)[1].viewModel
		ExpectFunction(Count).toBe(1)
		OnAttach4({
			{ id = "first", isHidden = true },
			{ id = "second" },
			{ id = "third" }
		})
		ExpectFunction(#OnAttach(false)).toBe(0)
		ExpectFunction(ViewModel.disposed()).toBe(true)
		OnAttach4({ { id = "first" }, { id = "second" }, { id = "third" } })
		ExpectFunction(#OnAttach(false)).toBe(1)
		ExpectFunction(OnAttach(false)[1].viewModel).never.toBe(ViewModel)
		ExpectFunction(Count).toBe(2)
	end)
	ItFunction("SHOULD keep a child WHEN the source is written while the child is created", function()
		-- upvalues: setup (upval), Callback (upval), ExpectFunction (upval), Count (upval)
		local OnAttach, _, OnAttach3, OnAttach4 = setup("onAttach")
		
		Callback = function()
			-- upvalues: Callback (upval), OnAttach4 (copy)
			Callback = nil
			OnAttach4({ { id = "first" }, { id = "second" }, { id = "third" } })
		end
		
		OnAttach3("first", true)
		local ViewModel = OnAttach(false)[1].viewModel
		OnAttach(false)
		ExpectFunction(Count).toBe(1)
		ExpectFunction(ViewModel.disposed()).toBe(false)
		ExpectFunction(OnAttach(false)[1].viewModel).toBe(ViewModel)
	end)
end)