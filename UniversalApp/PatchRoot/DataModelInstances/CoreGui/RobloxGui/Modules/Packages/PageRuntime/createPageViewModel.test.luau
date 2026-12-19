local Parent = script:FindFirstAncestor("PageRuntime").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local CreatePageViewModelModule = require(Parent.PageRuntime.createPageViewModel)
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local SignalsModule = require(Parent.Signals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
local Frozen = table.freeze({ name = "static", title = "Static" })

local function createResource()
	-- upvalues: Callback (copy), CreatePageFunction (copy), Frozen (copy), JsonAdapterModule (copy)
	Callback()
	
	return CreatePageFunction({ definition = Frozen, adapter = JsonAdapterModule })
end

DescribeFunction("createPageViewModel", function()
	-- upvalues: ItFunction (copy), Callback (copy), CreatePageFunction (copy), Frozen (copy), JsonAdapterModule (copy), CreatePageViewModelModule (copy), ExpectFunction (copy), SignalsModule (copy), DescribeFunction (copy), createResource (copy)
	ItFunction("passes the resource and its data to the ViewModel", function()
		-- upvalues: Callback (upval), CreatePageFunction (upval), Frozen (upval), JsonAdapterModule (upval), CreatePageViewModelModule (upval), ExpectFunction (upval)
		Callback()
		local Page = CreatePageFunction({ definition = Frozen, adapter = JsonAdapterModule })
		local PageViewModelModule = CreatePageViewModelModule({
			resource = Page,
			create = function(Context)
				return { context = Context }
			end
		})
		ExpectFunction(PageViewModelModule.context.resource).toBe(Page)
		ExpectFunction(PageViewModelModule.context.data).toBe(Page.data)
	end)
	ItFunction("stops scope effects and runs cleanups once when disposed", function()
		-- upvalues: SignalsModule (upval), CreatePageViewModelModule (upval), Callback (upval), CreatePageFunction (upval), Frozen (upval), JsonAdapterModule (upval), ExpectFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal(0)
		local List = {}
		local Count = 0
		local t = {}
		Callback()
		t.resource = CreatePageFunction({ definition = Frozen, adapter = JsonAdapterModule })
		
		function t.create(p1)
			-- upvalues: List (copy), Signal (copy), Count (ref)
			p1.scope.effect(function(p2)
				-- upvalues: List (upval), Signal (upval)
				table.insert(List, Signal(p2))
			end)
			p1.scope.onDispose(function()
				-- upvalues: Count (upval)
				Count += 1
			end)
			
			return {}
		end
		
		local _, PageViewModelModule2 = CreatePageViewModelModule(t)
		Signal2(1)
		PageViewModelModule2()
		PageViewModelModule2()
		Signal2(2)
		ExpectFunction(List).toEqual({ 0, 1 })
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("disposes the scope of a factory that throws, then rethrows", function()
		-- upvalues: CreatePageViewModelModule (upval), Callback (upval), CreatePageFunction (upval), Frozen (upval), JsonAdapterModule (upval), ExpectFunction (upval)
		local Count = 0
		local Success, Result = pcall(function()
			-- upvalues: CreatePageViewModelModule (upval), Callback (upval), CreatePageFunction (upval), Frozen (upval), JsonAdapterModule (upval), Count (ref)
			local t = {}
			Callback()
			t.resource = CreatePageFunction({ definition = Frozen, adapter = JsonAdapterModule })
			
			function t.create(p1)
				-- upvalues: Count (upval)
				p1.scope.onDispose(function()
					-- upvalues: Count (upval)
					Count += 1
				end)
				error("factory failed", 0)
			end
			
			CreatePageViewModelModule(t)
		end)
		ExpectFunction(Success).toBe(false)
		ExpectFunction(Result).toBe("factory failed")
		ExpectFunction(Count).toBe(1)
	end)
	DescribeFunction("default target pending (an arrival phase, once per entry)", function()
		-- upvalues: SignalsModule (upval), createResource (upval), CreatePageViewModelModule (upval), ItFunction (upval), ExpectFunction (upval)
		local function setup(p1, p2)
			-- upvalues: SignalsModule (upval), createResource (upval), CreatePageViewModelModule (upval)
			local Tbl = {}
			local config = {
				Connect = function(_, Key)
					-- upvalues: Tbl (copy)
					Tbl[Key] = true
					
					return {
						Disconnect = function()
							-- upvalues: Tbl (upval), Key (copy)
							Tbl[Key] = nil
						end
					}
				end
			}
			local Pending = {}
			local Signal, Signal2 = SignalsModule.createSignal({})
			local Signal1, Signal2_1 = SignalsModule.createSignal(false)
			local Signal3, Signal2_2 = SignalsModule.createSignal(p2 == nil or p2)
			local FocusFrames = {
				defaults = Signal,
				layoutStep = function()
					-- upvalues: config (copy)
					return config
				end,
				shown = function(_, p3)
					-- upvalues: Signal1 (copy)
					return Signal1(p3)
				end,
				setPending = function(Key, p3)
					-- upvalues: Pending (copy)
					Pending[Key] = p3
					
					return function()
						-- upvalues: Pending (upval), Key (copy)
						Pending[Key] = nil
					end
				end
			}
			local Loading, Loading2 = SignalsModule.createSignal("Loading")
			local Copy = table.clone(createResource())
			Copy.uiStatus = Loading
			local _, PageViewModelModule2 = CreatePageViewModelModule({
				entryKey = "page",
				resource = Copy,
				focusFrames = FocusFrames,
				create = function(p3)
					-- upvalues: p1 (copy), Signal3 (copy)
					if p1 then
						p3.defaultFocus({
							self = true,
							ready = function(p4)
								-- upvalues: Signal3 (upval)
								return Signal3(p4)
							end
						})
					end
					return {}
				end
			})
			
			return {
				pending = Pending,
				dispose = PageViewModelModule2,
				setStatus = Loading2,
				setReady = Signal2_2,
				register = function(p3)
					-- upvalues: Signal2 (copy)
					Signal2(if p3 then { page = {} } else {})
				end,
				show = function()
					-- upvalues: Signal2_1 (copy)
					Signal2_1(true)
				end,
				layout = function()
					-- upvalues: Tbl (copy)
					for i in table.clone(Tbl) do
						i()
					end
				end
			}
		end
		
		ItFunction("is never pending for a page with no rule", function()
			-- upvalues: setup (copy), ExpectFunction (upval)
			local SetupResult = setup(false)
			ExpectFunction(SetupResult.pending.page(false)).toBe(false)
			SetupResult.dispose()
			ExpectFunction(SetupResult.pending.page).toBeNil()
		end)
		ItFunction("ends at the first registration of the target's ref, and a recycled ref never brings it back", function()
			-- upvalues: setup (copy), ExpectFunction (upval)
			local SetupResult = setup(true)
			ExpectFunction(SetupResult.pending.page(false)).toBe(true)
			SetupResult.register(true)
			ExpectFunction(SetupResult.pending.page(false)).toBe(false)
			SetupResult.register(false)
			ExpectFunction(SetupResult.pending.page(false)).toBe(false)
			SetupResult.register(true)
			ExpectFunction(SetupResult.pending.page(false)).toBe(false)
			SetupResult.dispose()
		end)
		ItFunction("holds while Loading whatever `shown` says: a skeleton is never a state to focus into", function()
			-- upvalues: setup (copy), ExpectFunction (upval)
			local SetupResult = setup(true)
			SetupResult.show()
			SetupResult.layout()
			ExpectFunction(SetupResult.pending.page(false)).toBe(true)
			SetupResult.setStatus("Resolved")
			ExpectFunction(SetupResult.pending.page(false)).toBe(true)
			SetupResult.layout()
			ExpectFunction(SetupResult.pending.page(false)).toBe(false)
			SetupResult.dispose()
		end)
		ItFunction("a Resolved page that is not shown yet keeps waiting, then ends at the first layout step once shown", function()
			-- upvalues: setup (copy), ExpectFunction (upval)
			local SetupResult = setup(true)
			SetupResult.setStatus("Resolved")
			SetupResult.layout()
			ExpectFunction(SetupResult.pending.page(false)).toBe(true)
			SetupResult.show()
			SetupResult.layout()
			ExpectFunction(SetupResult.pending.page(false)).toBe(false)
			SetupResult.register(true)
			SetupResult.register(false)
			ExpectFunction(SetupResult.pending.page(false)).toBe(false)
			SetupResult.dispose()
		end)
		ItFunction("a Failed page ends the same way (the fallback is the page root)", function()
			-- upvalues: setup (copy), ExpectFunction (upval)
			local SetupResult = setup(true, false)
			SetupResult.show()
			SetupResult.setStatus("Error")
			SetupResult.layout()
			ExpectFunction(SetupResult.pending.page(false)).toBe(false)
			SetupResult.dispose()
		end)
		ItFunction("the ref registering ends it at any time, even while Loading", function()
			-- upvalues: setup (copy), ExpectFunction (upval)
			local SetupResult = setup(true)
			SetupResult.register(true)
			ExpectFunction(SetupResult.pending.page(false)).toBe(false)
			SetupResult.dispose()
		end)
		ItFunction("starts a new phase for a new arrival (a new entry)", function()
			-- upvalues: setup (copy), ExpectFunction (upval)
			local SetupResult = setup(true)
			SetupResult.register(true)
			ExpectFunction(SetupResult.pending.page(false)).toBe(false)
			SetupResult.dispose()
			local SetupResult1 = setup(true)
			ExpectFunction(SetupResult1.pending.page(false)).toBe(true)
			SetupResult1.dispose()
		end)
	end)
end)