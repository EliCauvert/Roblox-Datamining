local Parent = script:FindFirstAncestor("PageRuntime").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local SignalsModule = require(Parent.Signals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
local Count = 0

local function Item(p1)
	-- upvalues: Count (ref)
	Count += 1
	local Flag = false
	p1.scope.onDispose(function()
		-- upvalues: Flag (ref)
		Flag = true
	end)
	
	return {
		label = function()
			-- upvalues: p1 (copy)
			return p1.inputs(false).label
		end,
		disposed = function()
			-- upvalues: Flag (ref)
			return Flag
		end
	}
end

local Definition = { name = "Item", viewModel = Item }

local function makeEntries(p1)
	local List = {}
	
	for i = 1, p1 do
		table.insert(List, { label = `item {i}` })
	end
	return List
end

local function setup(p2, Lazy)
	-- upvalues: Callback (copy), Count (ref), SignalsModule (copy), makeEntries (copy), CreateViewModelParentModule (copy), Definition (copy)
	Callback()
	Count = 0
	local t = {}
	local Count1 = 0
	local Signal, Signal2 = SignalsModule.createSignal(0)
	local Signal1, Signal2_1 = SignalsModule.createSignal(-1)
	local Signal3, Signal2_2 = SignalsModule.createSignal((makeEntries(p2)))
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	local Children, Children2 = ViewModelParentModule.createChildren(Signal3, {
		identity = "index",
		definition = Definition,
		inputs = function(p3, Key)
			-- upvalues: t (copy)
			t[Key] = (t[Key] or 0) + 1
			
			return if p3.isHidden then nil else p3
		end,
		lazy = Lazy,
		attachedAt = function(p3, p4): boolean
			-- upvalues: Count1 (ref), Signal (copy), Signal1 (copy)
			Count1 += 1
			
			return Signal(p4) <= p3 and p3 <= Signal1(p4)
		end
	})
	
	return Children, Children2, function(p3, p4)
		-- upvalues: Signal2 (copy), Signal2_1 (copy)
		Signal2(p3)
		Signal2_1(p4)
	end, Signal2_2, t, function()
		-- upvalues: Count1 (ref)
		return Count1
	end, ViewModelParentModule2
end

DescribeFunction("createChildren with identity index", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), Count (ref), makeEntries (copy), Callback (copy), CreateViewModelParentModule (copy), SignalsModule (copy), Definition (copy), Item (copy)
	ItFunction("SHOULD hold only the created children, by index, and build inputs for those only", function()
		-- upvalues: setup (upval), ExpectFunction (upval), Count (upval)
		local OnAttach, _, OnAttach3, _, OnAttach5 = setup(500, "onAttach")
		OnAttach(false)
		ExpectFunction(#OnAttach(false)).toBe(0)
		ExpectFunction(OnAttach5).toEqual({})
		OnAttach3(3, 5)
		local OnAttachResult = OnAttach(false)
		ExpectFunction(#OnAttachResult).toBe(3)
		ExpectFunction({
			OnAttachResult[1].identity,
			OnAttachResult[2].identity,
			OnAttachResult[3].identity
		}).toEqual({ "3", "4", "5" })
		ExpectFunction(OnAttachResult[1].viewModel.label()).toBe("item 3")
		ExpectFunction(OnAttach5).toEqual({ [3] = 1, [4] = 1, [5] = 1 })
		ExpectFunction(Count).toBe(3)
	end)
	ItFunction("SHOULD keep the created children and create only the one entering WHEN the window moves", function()
		-- upvalues: setup (upval), ExpectFunction (upval), Count (upval)
		local OnAttach, _, OnAttach3, _, OnAttach5 = setup(50, "onAttach")
		OnAttach3(1, 3)
		local OnAttachResult = OnAttach(false)
		OnAttach3(2, 4)
		local OnAttachResult1 = OnAttach(false)
		ExpectFunction(#OnAttachResult1).toBe(4)
		ExpectFunction(OnAttachResult1[1]).toBe(OnAttachResult[1])
		ExpectFunction(OnAttachResult1[4].identity).toBe("4")
		ExpectFunction(OnAttach5).toEqual({ [1] = 1, [2] = 1, [3] = 1, [4] = 1 })
		ExpectFunction(Count).toBe(4)
	end)
	ItFunction("SHOULD build the inputs of the created children again, and of no other entry, WHEN the entries change", function()
		-- upvalues: setup (upval), makeEntries (upval), ExpectFunction (upval), Count (upval)
		local OnAttach, _, OnAttach3, OnAttach4, OnAttach5 = setup(50, "onAttach")
		OnAttach3(2, 3)
		local OnAttachResult = OnAttach(false)
		OnAttach4((makeEntries(50)))
		OnAttach(false)
		ExpectFunction(OnAttach5).toEqual({ [2] = 2, [3] = 2 })
		ExpectFunction(OnAttach(false)[1]).toBe(OnAttachResult[1])
		ExpectFunction(Count).toBe(2)
	end)
	ItFunction("SHOULD give a kept child its entry's new inputs, and dispose one whose index passes the count or inputs go nil", function()
		-- upvalues: setup (upval), ExpectFunction (upval), makeEntries (upval)
		local OnAttach, _, OnAttach3, OnAttach4 = setup(10, "onAttach")
		OnAttach3(1, 4)
		local OnAttachResult = OnAttach(false)
		ExpectFunction(#OnAttachResult).toBe(4)
		local Entries = makeEntries(10)
		Entries[1] = { label = "renamed" }
		Entries[2] = { label = "hidden", isHidden = true }
		OnAttach4(Entries)
		local OnAttachResult1 = OnAttach(false)
		ExpectFunction(#OnAttachResult1).toBe(3)
		ExpectFunction(OnAttachResult1[1]).toBe(OnAttachResult[1])
		ExpectFunction(OnAttachResult1[1].viewModel.label()).toBe("renamed")
		ExpectFunction(OnAttachResult[2].viewModel.disposed()).toBe(true)
		OnAttach4((makeEntries(3)))
		ExpectFunction(#OnAttach(false)).toBe(3)
		ExpectFunction(OnAttachResult[4].viewModel.disposed()).toBe(true)
	end)
	ItFunction("SHOULD build the child of a looked-up index before the gate opens WHEN the list is onRead, once", function()
		-- upvalues: setup (upval), ExpectFunction (upval), Count (upval)
		local OnRead, OnRead2, _, _, OnRead5 = setup(50, "onRead")
		OnRead(false)
		ExpectFunction(OnRead2("7")).never.toBeNil()
		ExpectFunction(OnRead2("7")).never.toBeNil()
		ExpectFunction(OnRead2("99")).toBeNil()
		ExpectFunction(OnRead5[7]).toBe(1)
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("SHOULD build the inputs of an in-window entry with no child once per source, not on every reconcile", function()
		-- upvalues: setup (upval), makeEntries (upval), ExpectFunction (upval)
		local OnAttach, _, OnAttach3, OnAttach4, OnAttach5 = setup(10, "onAttach")
		local Entries = makeEntries(10)
		Entries[3] = { label = "hidden", isHidden = true }
		OnAttach4(Entries)
		OnAttach3(1, 4)
		OnAttach(false)
		OnAttach3(2, 5)
		OnAttach(false)
		OnAttach3(1, 6)
		OnAttach(false)
		ExpectFunction(OnAttach5[3]).toBe(1)
		OnAttach4(table.clone(Entries))
		OnAttach(false)
		ExpectFunction(OnAttach5[3]).toBe(2)
	end)
	ItFunction("SHOULD report a list with attached or mounts, which an index list does not honor, rather than ignore them", function()
		-- upvalues: Callback (upval), CreateViewModelParentModule (upval), SignalsModule (upval), makeEntries (upval), Definition (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		ViewModelParentModule.createChildren(SignalsModule.createSignal((makeEntries(2))), {
			identity = "index",
			lazy = "onAttach",
			definition = Definition,
			inputs = function(p2)
				return p2
			end,
			attached = function(): boolean
				return false
			end
		})(false)
		local TakeReportedErrorsResult = CallbackResult.takeReportedErrors()
		ExpectFunction(#TakeReportedErrorsResult).toBe(1)
		ExpectFunction(TakeReportedErrorsResult[1]).toContain("index")
		ViewModelParentModule2()
	end)
	ItFunction("SHOULD report a throwing inputs once and still create the later items, not retry it on every reconcile", function()
		-- upvalues: Callback (upval), CreateViewModelParentModule (upval), SignalsModule (upval), makeEntries (upval), Definition (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local Signal, Signal2 = SignalsModule.createSignal(1)
		local Signal1 = SignalsModule.createSignal((makeEntries(4)))
		local Count = 0
		local Children: (any) -> () = ViewModelParentModule.createChildren(Signal1, {
			identity = "index",
			lazy = "onAttach",
			definition = Definition,
			inputs = function(p2, p3)
				-- upvalues: Count (ref)
				if p3 == 2 then
					Count += 1
					error("inputs boom")
				end
				return p2
			end,
			attachedAt = function(p2, p3): boolean
				-- upvalues: Signal (copy)
				return Signal(p3) <= p2
			end
		})
		ExpectFunction(#Children(false)).toBe(3)
		Signal2(0)
		Children(false)
		ExpectFunction(Count).toBe(1)
		ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
		ViewModelParentModule2()
	end)
	ItFunction("SHOULD report a throwing source, not throw it to the reader", function()
		-- upvalues: Callback (upval), CreateViewModelParentModule (upval), SignalsModule (upval), Definition (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local Children = ViewModelParentModule.createChildren(SignalsModule.createComputed(function()
			error("source boom")
		end), {
			identity = "index",
			lazy = "onAttach",
			definition = Definition,
			inputs = function(p2)
				return p2
			end,
			attachedAt = function(): boolean
				return true
			end
		})
		ExpectFunction(function()
			-- upvalues: Children (copy)
			Children(false)
		end).never.toThrow()
		ExpectFunction(#CallbackResult.takeReportedErrors()).toBeGreaterThan(0)
		ViewModelParentModule2()
	end)
	ItFunction("SHOULD build a replaced child's inputs once, and never give the old child the new child's inputs", function()
		-- upvalues: Callback (upval), CreateViewModelParentModule (upval), SignalsModule (upval), makeEntries (upval), Item (upval), ExpectFunction (upval)
		Callback()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local Signal, Signal2 = SignalsModule.createSignal((makeEntries(2)))
		local Count = 0
		local Children = ViewModelParentModule.createChildren(Signal, {
			identity = "index",
			lazy = "onAttach",
			definition = {
				name = "KeyedItem",
				viewModel = Item,
				key = function(p2)
					return p2.label
				end
			},
			inputs = function(p2, p3)
				-- upvalues: Count (ref)
				if p3 == 1 then
					Count += 1
				end
				return p2
			end,
			attachedAt = function(): boolean
				return true
			end
		})
		local ViewModel = Children(false)[1].viewModel
		ExpectFunction(Count).toBe(1)
		local Entries = makeEntries(2)
		Entries[1] = { label = "replacement" }
		Signal2(Entries)
		local ChildrenResult = Children(false)
		ExpectFunction(ChildrenResult[1].viewModel).never.toBe(ViewModel)
		ExpectFunction(Count).toBe(2)
		ExpectFunction(ViewModel.label()).toBe("item 1")
		ExpectFunction(ChildrenResult[1].viewModel.label()).toBe("replacement")
		ViewModelParentModule2()
	end)
	ItFunction("SHOULD report every throwing inputs of one reconcile, not only the last", function()
		-- upvalues: Callback (upval), CreateViewModelParentModule (upval), SignalsModule (upval), makeEntries (upval), Definition (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		ExpectFunction(#ViewModelParentModule.createChildren(SignalsModule.createSignal((makeEntries(4))), {
			identity = "index",
			lazy = "onAttach",
			definition = Definition,
			inputs = function(p2, p3)
				if p3 == 1 or p3 == 3 then
					error(`inputs boom {p3}`)
				end
				return p2
			end,
			attachedAt = function(): boolean
				return true
			end
		})(false)).toBe(2)
		local Joined = table.concat(CallbackResult.takeReportedErrors(), "\n")
		ExpectFunction(Joined).toContain("inputs boom 1")
		ExpectFunction(Joined).toContain("inputs boom 3")
		ViewModelParentModule2()
	end)
end)