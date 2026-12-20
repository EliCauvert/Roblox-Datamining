local Parent = script:FindFirstAncestor("PageRuntime").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateMountedKeysModule = require(Parent.PageRuntime.createMountedKeys)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local GetFunction = require(Parent.PageRuntime.ViewModelTree).get
local SignalsModule = require(Parent.Signals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
local Definition = {
	name = "Row",
	viewModel = function(p1)
		-- upvalues: SignalsModule (copy)
		local Signal, Signal2 = SignalsModule.createSignal(0)
		local Flag = false
		p1.scope.onDispose(function()
			-- upvalues: Flag (ref)
			Flag = true
		end)
		
		return {
			attached = p1.attached,
			count = Signal,
			increment = function()
				-- upvalues: Signal2 (copy), Signal (copy)
				Signal2(Signal(false) + 1)
			end,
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
DescribeFunction("keyed row lifetime", function()
	-- upvalues: ItFunction (copy), Callback (copy), SignalsModule (copy), CreateViewModelParentModule (copy), CreateMountedKeysModule (copy), Definition (copy), GetFunction (copy), ExpectFunction (copy)
	ItFunction("keeps a recycled-away row's ViewModel detached, re-binds the same one, and disposes on drop and on entry end", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreateViewModelParentModule (upval), CreateMountedKeysModule (upval), Definition (upval), GetFunction (upval), ExpectFunction (upval)
		Callback()
		local Signal, Signal2 = SignalsModule.createSignal({ { id = "a" }, { id = "b" } })
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = "list-entry" })
		local MountedKeysModule = CreateMountedKeysModule()
		local _, Children2 = ViewModelParentModule.createChildren(Signal, {
			identity = function(p1)
				return p1.id
			end,
			definition = Definition,
			inputs = function(p1)
				return p1
			end,
			mounts = MountedKeysModule
		})
		local A = Children2("a")
		local GetResult = GetFunction()
		local AttachedFunction = GetResult.find("list-entry", { "a" }).attached
		ExpectFunction(AttachedFunction(false)).toBe(false)
		ExpectFunction(A.attached(false)).toBe(false)
		local A1: () -> () = MountedKeysModule.mount("a")
		ExpectFunction(A.attached(false)).toBe(true)
		A.increment()
		local A2: () -> () = MountedKeysModule.mount("a")
		A1()
		ExpectFunction(A.attached(false)).toBe(true)
		A2()
		ExpectFunction(A.attached(false)).toBe(false)
		ExpectFunction(AttachedFunction(false)).toBe(false)
		ExpectFunction(Children2("a")).toBe(A)
		ExpectFunction(A.disposed()).toBe(false)
		ExpectFunction(A.count(false)).toBe(1)
		local A3: () -> () = MountedKeysModule.mount("a")
		ExpectFunction(Children2("a")).toBe(A)
		ExpectFunction(A.attached(false)).toBe(true)
		ExpectFunction(AttachedFunction(false)).toBe(true)
		ExpectFunction(A.count(false)).toBe(1)
		A3()
		local B = Children2("b")
		Signal2({ { id = "a" } })
		ExpectFunction(B.disposed()).toBe(true)
		ExpectFunction(Children2("b")).toBeNil()
		ExpectFunction(GetResult.find("list-entry", { "b" })).toBeNil()
		ExpectFunction(A.disposed()).toBe(false)
		ViewModelParentModule2()
		ExpectFunction(A.disposed()).toBe(true)
	end)
end)