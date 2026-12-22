local React = script:FindFirstAncestor("React")
local Parent = React.Parent.Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.jest.isolateModules(function()
	-- upvalues: Parent (copy)
	require(Parent.SignalsReact)
end)
local SignalsReactUseMutableSource = game:SetFastFlagForTesting("SignalsReactUseMutableSource", true)
AfterAllFunction(function()
	-- upvalues: SignalsReactUseMutableSource (copy)
	game:SetFastFlagForTesting("SignalsReactUseMutableSource", SignalsReactUseMutableSource)
end)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CreateSduiNodeModule = require(Parent.SduiRenderer.createSduiNode)
local ChildNodeFunction = CreateSduiNodeModule.childNode
local SignalsModule = require(Parent.Signals)
local SduiNodeModule = require(React.SduiNode)
local GetSduiComponentViewsModule = require(React.getSduiComponentViews)
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEachFunction)
local t = {}
local Count = 0

local function Probe(p1)
	-- upvalues: t (ref), Count (ref)
	t = p1
	Count += 1
	
	return nil
end

local function _(Props, NestedComponentConfigs)
	return {
		componentType = "Probe",
		props = Props,
		nestedComponentConfigs = NestedComponentConfigs,
		analyticsContext = {}
	}
end

DescribeFunction("SduiNode on the mutable-source path", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), ItFunction (copy), Callback (copy), GetSduiNodeDefinitionsModule (copy), GetSduiComponentViewsModule (copy), Probe (copy), CreateViewModelParentModule (copy), SignalsModule (copy), ChildNodeFunction (copy), TypedReactModule (copy), SduiNodeModule (copy), ExpectFunction (copy), t (ref), Count (ref), CreateSduiNodeModule (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	ItFunction("draws a child once the leaf's config gains it, and draws nothing again for an unchanged value", function()
		-- upvalues: Callback (upval), GetSduiNodeDefinitionsModule (upval), GetSduiComponentViewsModule (upval), Probe (upval), CreateViewModelParentModule (upval), SignalsModule (upval), ChildNodeFunction (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), SduiNodeModule (upval), ExpectFunction (upval), t (upval), Count (upval)
		Callback()
		GetSduiNodeDefinitionsModule().register("Probe", function()
			return {}
		end)
		GetSduiComponentViewsModule().register("Probe", function()
			-- upvalues: Probe (upval)
			return { component = Probe }
		end)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local Signal, Signal2 = SignalsModule.createSignal({
			debugName = "root",
			config = {
				componentType = "Probe",
				nestedComponentConfigs = nil,
				props = { label = "a" },
				analyticsContext = {}
			},
			sduiContext = {
				appPage = "Home",
				dependencies = {
					logger = { reportError = function() end }
				}
			}
		})
		ReactTestingLibraryModule.render(TypedReactModule.createElement(SduiNodeModule, {
			node = ChildNodeFunction(ViewModelParentModule, Signal)(false)
		}))
		ExpectFunction(t.label).toBe("a")
		ExpectFunction(t.child).toBeNil()
		local Count1 = Count
		ReactTestingLibraryModule.act(function()
			-- upvalues: Signal (copy), Signal2 (copy)
			Signal2((table.freeze({
				debugName = "root",
				config = {
					componentType = "Probe",
					props = { label = "a" },
					nestedComponentConfigs = {
						child = {
							componentType = "Probe",
							nestedComponentConfigs = nil,
							props = { label = "c" },
							analyticsContext = {}
						}
					},
					analyticsContext = {}
				},
				sduiContext = Signal(false).sduiContext
			})))
		end)
		ExpectFunction(t.child).never.toBeNil()
		ExpectFunction(t.child.props.node.props(false).label).toBe("c")
		ReactTestingLibraryModule.act(function()
			-- upvalues: Signal (copy), Signal2 (copy)
			Signal2((table.freeze({
				debugName = "root",
				config = {
					componentType = "Probe",
					props = { label = "b" },
					nestedComponentConfigs = {
						child = {
							componentType = "Probe",
							nestedComponentConfigs = nil,
							props = { label = "c" },
							analyticsContext = {}
						}
					},
					analyticsContext = {}
				},
				sduiContext = Signal(false).sduiContext
			})))
		end)
		ExpectFunction(t.label).toBe("b")
		local Count2 = Count
		ReactTestingLibraryModule.act(function()
			-- upvalues: Signal (copy), Signal2 (copy)
			Signal2((table.clone((Signal(false)))))
		end)
		ExpectFunction(Count).toBe(Count2)
		ExpectFunction(Count1 < Count2).toBe(true)
		ViewModelParentModule2()
	end)
	ItFunction("redraws a view-only mapping that reads a second source only once it is ready", function()
		-- upvalues: Callback (upval), SignalsModule (upval), GetSduiNodeDefinitionsModule (upval), CreateSduiNodeModule (upval), GetSduiComponentViewsModule (upval), TypedReactModule (upval), CreateViewModelParentModule (upval), ChildNodeFunction (upval), ReactTestingLibraryModule (upval), SduiNodeModule (upval), ExpectFunction (upval)
		Callback()
		local v1 = nil
		local A, A2 = SignalsModule.createSignal("a")
		GetSduiNodeDefinitionsModule().register("Label", function()
			-- upvalues: CreateSduiNodeModule (upval), A (copy)
			return {
				mapping = CreateSduiNodeModule.viewMapping({
					inputs = function(p1, p2)
						-- upvalues: A (upval)
						return { title = p1.props(p2).title, extra = A(p2) }
					end
				})
			}
		end)
		GetSduiComponentViewsModule().register("Label", function()
			-- upvalues: TypedReactModule (upval), v1 (ref)
			return {
				component = TypedReactModule.memo(function(p1)
					-- upvalues: v1 (upval)
					v1 = p1
					
					return nil
				end)
			}
		end)
		local Signal, Signal2 = SignalsModule.createSignal({ data = "t" })
		local Signal1, Signal2_1 = SignalsModule.createSignal(true)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		ReactTestingLibraryModule.render(TypedReactModule.createElement(SduiNodeModule, {
			node = ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal({
				debugName = "root",
				config = {
					componentType = "Label",
					hasBindings = true,
					props = {},
					propSignals = { title = Signal },
					isFiltered = function(_, p1)
						-- upvalues: Signal1 (copy)
						return Signal1(p1)
					end,
					analyticsContext = {}
				},
				sduiContext = {
					appPage = "Home",
					dependencies = {
						logger = { reportError = function() end }
					}
				}
			})))(false)
		}))
		ExpectFunction(v1).toBeNil()
		ReactTestingLibraryModule.act(function()
			-- upvalues: Signal2_1 (copy)
			Signal2_1(false)
		end)
		ExpectFunction(v1.extra).toBe("a")
		ReactTestingLibraryModule.act(function()
			-- upvalues: A2 (copy)
			A2("b")
		end)
		ExpectFunction(v1.extra).toBe("b")
		ReactTestingLibraryModule.act(function()
			-- upvalues: Signal2 (copy)
			Signal2({ data = "u" })
		end)
		ExpectFunction(v1.title).toBe("u")
		ReactTestingLibraryModule.act(function()
			-- upvalues: A2 (copy)
			A2("c")
		end)
		ExpectFunction(v1.extra).toBe("c")
		ViewModelParentModule2()
	end)
	ItFunction("draws a static view-only node whose inputs are constant, handing the binding a source", function()
		-- upvalues: Callback (upval), GetSduiNodeDefinitionsModule (upval), CreateSduiNodeModule (upval), GetSduiComponentViewsModule (upval), TypedReactModule (upval), CreateViewModelParentModule (upval), ChildNodeFunction (upval), ReactTestingLibraryModule (upval), SduiNodeModule (upval), ExpectFunction (upval)
		Callback()
		local v1 = nil
		GetSduiNodeDefinitionsModule().register("StaticLabel", function()
			-- upvalues: CreateSduiNodeModule (upval)
			return {
				mapping = CreateSduiNodeModule.viewMapping({
					inputs = function(p1, p2)
						return { title = p1.props(p2).title, icon = { id = "x" } }
					end
				})
			}
		end)
		GetSduiComponentViewsModule().register("StaticLabel", function()
			-- upvalues: TypedReactModule (upval), v1 (ref)
			return {
				component = TypedReactModule.memo(function(p1)
					-- upvalues: v1 (upval)
					v1 = p1
					
					return nil
				end)
			}
		end)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local config = {
			debugName = "root",
			config = {
				componentType = "StaticLabel",
				props = { title = "t" },
				analyticsContext = {}
			},
			sduiContext = {
				appPage = "Home",
				dependencies = {
					logger = { reportError = function() end }
				}
			}
		}
		local Node = ChildNodeFunction(ViewModelParentModule, function()
			-- upvalues: config (copy)
			return config
		end)(false)
		local ViewResult = Node.view(false)
		ReactTestingLibraryModule.render(TypedReactModule.createElement(SduiNodeModule, { node = Node }))
		ExpectFunction(v1.title).toBe("t")
		ExpectFunction(Node.view(false)).toBe(ViewResult)
		ViewModelParentModule2()
	end)
end)