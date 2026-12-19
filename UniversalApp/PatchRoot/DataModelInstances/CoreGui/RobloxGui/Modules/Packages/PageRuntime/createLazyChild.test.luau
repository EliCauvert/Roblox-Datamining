local Parent = script:FindFirstAncestor("PageRuntime").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local SignalsModule = require(Parent.Signals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
local Count = 0
local config = {
	name = "Child",
	viewModel = function(p1)
		-- upvalues: Count (ref)
		Count += 1
		local Flag = false
		p1.scope.onDispose(function()
			-- upvalues: Flag (ref)
			Flag = true
		end)
		
		return {
			label = function(p2)
				-- upvalues: p1 (copy)
				return p1.inputs(p2).label
			end,
			disposed = function()
				-- upvalues: Flag (ref)
				return Flag
			end
		}
	end
}

local function _(p1)
	-- upvalues: Callback (copy), CreateViewModelParentModule (copy), CountNodesModule (copy), config (copy)
	Callback()
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	local Config = nil
	
	return Config, ViewModelParentModule2, (CountNodesModule(function()
		-- upvalues: ViewModelParentModule (copy), config (upval), p1 (copy), Config (ref)
		local LazyChild, LazyChild2 = ViewModelParentModule.createLazyChild(config, p1)
		Config = { child = LazyChild, use = LazyChild2 }
	end))
end

DescribeFunction("context.createLazyChild", function()
	-- upvalues: ItFunction (copy), SignalsModule (copy), Count (ref), Callback (copy), CreateViewModelParentModule (copy), CountNodesModule (copy), config (copy), ExpectFunction (copy)
	ItFunction("holds no node and builds nothing before the first use, nor for an untracked read", function()
		-- upvalues: SignalsModule (upval), Count (upval), Callback (upval), CreateViewModelParentModule (upval), CountNodesModule (upval), config (upval), ExpectFunction (upval)
		local Signal = SignalsModule.createSignal({ label = "a" })
		Count = 0
		Callback()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local Config = nil
		local Config1 = Config
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: ViewModelParentModule (copy), config (upval), Signal (copy), Config (ref)
			local LazyChild, LazyChild2 = ViewModelParentModule.createLazyChild(config, Signal)
			Config = { child = LazyChild, use = LazyChild2 }
		end)
		local CountNodesModuleResult1 = CountNodesModule(function()
			-- upvalues: ExpectFunction (upval), Config1 (copy)
			ExpectFunction(Config1.child(false)).toBeNil()
		end)
		ExpectFunction(CountNodesModuleResult).toEqual({ signals = 0, computeds = 0, effects = 0 })
		ExpectFunction(CountNodesModuleResult1).toEqual({ signals = 0, computeds = 0, effects = 0 })
		ExpectFunction(Count).toBe(0)
		ViewModelParentModule2()
	end)
	ItFunction("builds the child once on use, its inputs following the parent's; one computed for inputs that read a source", function()
		-- upvalues: SignalsModule (upval), Count (upval), Callback (upval), CreateViewModelParentModule (upval), CountNodesModule (upval), config (upval), ExpectFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal({ label = "a" })
		Count = 0
		Callback()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local Config = nil
		local _ = CountNodesModule(function()
			-- upvalues: ViewModelParentModule (copy), config (upval), Signal (copy), Config (ref)
			local LazyChild, LazyChild2 = ViewModelParentModule.createLazyChild(config, Signal)
			Config = { child = LazyChild, use = LazyChild2 }
		end)
		local Config1 = Config
		local Callback1: () -> () = ViewModelParentModule2
		local UseResult: () -> () = nil
		local UseResult1: () -> () = nil
		ExpectFunction((CountNodesModule(function()
			-- upvalues: UseResult (ref), Config1 (copy), UseResult1 (ref)
			UseResult = Config1.use()
			UseResult1 = Config1.use()
		end))).toEqual({ signals = 0, computeds = 1, effects = 0 })
		ExpectFunction(Count).toBe(1)
		local ChildResult = Config1.child(false)
		ExpectFunction(ChildResult.label(false)).toBe("a")
		Signal2({ label = "b" })
		ExpectFunction(ChildResult.label(false)).toBe("b")
		UseResult()
		UseResult()
		ExpectFunction(ChildResult.disposed()).toBe(false)
		UseResult1()
		ExpectFunction(ChildResult.disposed()).toBe(true)
		ExpectFunction(Config1.child(false)).toBeNil()
		local UseResult2: () -> () = Config1.use()
		ExpectFunction(Count).toBe(2)
		ExpectFunction(Config1.child(false)).never.toBe(ChildResult)
		UseResult2()
		Callback1()
	end)
	ItFunction("is disposed with its parent, and a use after that builds nothing", function()
		-- upvalues: Count (upval), Callback (upval), CreateViewModelParentModule (upval), CountNodesModule (upval), config (upval), ExpectFunction (upval)
		Count = 0
		
		local function v33()
			return { label = "constant" }
		end
		
		Callback()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local Config = nil
		local _ = CountNodesModule(function()
			-- upvalues: ViewModelParentModule (copy), config (upval), v33 (copy), Config (ref)
			local LazyChild, LazyChild2 = ViewModelParentModule.createLazyChild(config, v33)
			Config = { child = LazyChild, use = LazyChild2 }
		end)
		local Config1 = Config
		local UseResult: () -> () = Config1.use()
		local ChildResult = Config1.child(false)
		ViewModelParentModule2()
		ExpectFunction(ChildResult.disposed()).toBe(true)
		UseResult()
		Config1.use()
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("reads one source, made on its first tracked read, so a binding made before the build sees it", function()
		-- upvalues: Callback (upval), CreateViewModelParentModule (upval), CountNodesModule (upval), config (upval), SignalsModule (upval), ExpectFunction (upval)
		local function v41()
			return { label = "constant" }
		end
		
		Callback()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local Config = nil
		local _ = CountNodesModule(function()
			-- upvalues: ViewModelParentModule (copy), config (upval), v41 (copy), Config (ref)
			local LazyChild, LazyChild2 = ViewModelParentModule.createLazyChild(config, v41)
			Config = { child = LazyChild, use = LazyChild2 }
		end)
		local Config1 = Config
		local Callback1: () -> () = ViewModelParentModule2
		local Count = 0
		local Count1 = 0
		local ChildResult = nil
		local Effect: () -> () = nil
		ExpectFunction((CountNodesModule(function()
			-- upvalues: Effect (ref), SignalsModule (upval), Count (ref), Count1 (ref), ChildResult (ref), Config1 (copy)
			Effect = SignalsModule.createEffect(function(Callback)
				-- upvalues: Count (upval), Count1 (upval), ChildResult (upval), Config1 (upval)
				Count = 0
				Count1 += 1
				ChildResult = Config1.child(function(p1)
					-- upvalues: Count (upval), Callback (copy)
					Count += 1
					
					return Callback(p1)
				end)
			end)
		end))).toEqual({ signals = 1, computeds = 0, effects = 1 })
		ExpectFunction(Count).toBe(1)
		local UseResult: () -> () = Config1.use()
		task.wait()
		ExpectFunction(Count1).toBe(2)
		ExpectFunction(ChildResult).never.toBeNil()
		ExpectFunction(ChildResult).toBe(Config1.child(false))
		ExpectFunction(Count).toBe(1)
		UseResult()
		task.wait()
		ExpectFunction(Count1).toBe(3)
		ExpectFunction(ChildResult).toBeNil()
		Effect()
		Callback1()
	end)
end)