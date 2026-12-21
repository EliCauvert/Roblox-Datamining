local React = script:FindFirstAncestor("React")
local Parent = React.Parent.Parent.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local MeasureMountModule = require(Parent.Dev.PageRuntimeDev.View.React.measureMount)
local CreateSduiNodeModule = require(Parent.SduiRenderer.createSduiNode)
local ChildNodeFunction = CreateSduiNodeModule.childNode
local InputsMappingFunction = CreateSduiNodeModule.inputsMapping
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local SduiNodeModule = require(React.SduiNode)
local GetSduiComponentViewsModule = require(React.getSduiComponentViews)
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
local Frame = {}

local function Probe(p1)
	-- upvalues: Frame (ref)
	Frame = p1
	
	return nil
end

local InputsResult = nil
local Signal, Signal2 = SignalsModule.createSignal(false)
local Component = {
	name = "Tile",
	viewModel = function(p1)
		-- upvalues: SignalsModule (copy), InputsResult (ref), Signal (copy)
		return {
			title = SignalsModule.createComputed(function(p2)
				-- upvalues: InputsResult (upval), p1 (copy)
				InputsResult = p1.inputs(p2)
				
				return InputsResult.title
			end),
			isBadgeShown = Signal
		}
	end
}

local function installHost()
	-- upvalues: Callback (copy), GetSduiNodeDefinitionsModule (copy), GetSduiComponentViewsModule (copy), Probe (copy), InputsMappingFunction (copy), Component (copy), ChildNodeFunction (copy), SignalsModule (copy)
	local CallbackResult = Callback()
	local SduiNodeDefinitionsModule = GetSduiNodeDefinitionsModule()
	local SduiComponentViewsModule = GetSduiComponentViewsModule()
	SduiNodeDefinitionsModule.register("Probe", function()
		return {}
	end)
	SduiComponentViewsModule.register("Probe", function()
		-- upvalues: Probe (upval)
		return { component = Probe }
	end)
	SduiComponentViewsModule.register("Tile", function()
		-- upvalues: Probe (upval)
		return { component = Probe }
	end)
	SduiNodeDefinitionsModule.register("Tile", function()
		-- upvalues: InputsMappingFunction (upval), Component (upval), ChildNodeFunction (upval), SignalsModule (upval)
		return {
			mapping = InputsMappingFunction({
				component = Component,
				inputs = function(p1, p2)
					return { title = p1.props(p2).title }
				end,
				nodeProps = { footerComponent = "footer" },
				listNodeProps = { items = "children" },
				create = function()
					-- upvalues: ChildNodeFunction (upval), SignalsModule (upval)
					return {
						slotNodes = function(p1, p2, Callback)
							-- upvalues: ChildNodeFunction (upval), SignalsModule (upval)
							return {
								badge = ChildNodeFunction(p1, SignalsModule.createComputed(function(p3)
									-- upvalues: Callback (copy), p2 (copy)
									local CallbackResult = Callback(p3)
									
									return if CallbackResult == nil or not CallbackResult.isBadgeShown(p3) then nil else {
										debugName = "Tile.Badge",
										config = p2.props(p3).badgeConfig,
										sduiContext = p2.sduiContext(p3)
									}
								end))
							}
						end
					}
				end
			})
		}
	end)
	
	return CallbackResult
end

local List = {}
DescribeFunction("SduiNode", function()
	-- upvalues: AfterEachFunction (copy), List (copy), ReactTestingLibraryModule (copy), ItFunction (copy), installHost (copy), CreateViewModelParentModule (copy), ChildNodeFunction (copy), SignalsModule (copy), TypedReactModule (copy), SduiNodeModule (copy), ExpectFunction (copy), Frame (ref), MeasureMountModule (copy), InputsResult (ref), Signal2 (copy), GetSduiNodeDefinitionsModule (copy), CreateSduiNodeModule (copy), GetSduiComponentViewsModule (copy), CountNodesModule (copy)
	AfterEachFunction(function()
		-- upvalues: List (upval), ReactTestingLibraryModule (upval)
		for _, value in List do
			value.stop()
		end
		table.clear(List)
		ReactTestingLibraryModule.cleanup()
	end)
	ItFunction("merges `props` over the node's props on the drawn element", function()
		-- upvalues: installHost (upval), CreateViewModelParentModule (upval), ChildNodeFunction (upval), SignalsModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), SduiNodeModule (upval), ExpectFunction (upval), Frame (upval)
		installHost()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		ReactTestingLibraryModule.render(TypedReactModule.createElement(SduiNodeModule, {
			node = ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal({
				debugName = "root",
				config = {
					componentType = "Probe",
					props = { label = "a", LayoutOrder = 1 },
					analyticsContext = {}
				},
				sduiContext = {
					appPage = "Home",
					dependencies = {
						logger = { reportError = function() end }
					}
				}
			})))(false),
			props = { LayoutOrder = 3 }
		}))
		ExpectFunction(Frame.label).toBe("a")
		ExpectFunction(Frame.LayoutOrder).toBe(3)
		ViewModelParentModule2()
	end)
	ItFunction("draws a leaf's props, adds the parent's props to what it draws, and never writes them into the node's own props", function()
		-- upvalues: installHost (upval), CreateViewModelParentModule (upval), ChildNodeFunction (upval), SignalsModule (upval), MeasureMountModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), SduiNodeModule (upval), List (upval), ExpectFunction (upval), Frame (upval)
		installHost()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local Node = ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal({
			debugName = "root",
			config = {
				componentType = "Probe",
				props = { label = "a" },
				analyticsContext = {}
			},
			sduiContext = {
				appPage = "Home",
				dependencies = {
					logger = { reportError = function() end }
				}
			}
		})))(false)
		local MeasureMountModuleResult = MeasureMountModule(function()
			-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), SduiNodeModule (upval), Node (copy)
			ReactTestingLibraryModule.render(TypedReactModule.createElement(SduiNodeModule, { node = Node }))
		end, { Probe = "Probe" })
		table.insert(List, MeasureMountModuleResult)
		local Probe = MeasureMountModuleResult.elementProps.Probe
		ExpectFunction(Frame.label).toBe("a")
		ExpectFunction(Frame.LayoutOrder).toBeNil()
		ReactTestingLibraryModule.render(TypedReactModule.createElement(SduiNodeModule, { node = Node, props = { LayoutOrder = 3 } }))
		local Probe1 = MeasureMountModuleResult.elementProps.Probe
		MeasureMountModuleResult.stop()
		ExpectFunction(Frame.label).toBe("a")
		ExpectFunction(Frame.LayoutOrder).toBe(3)
		ExpectFunction(Probe).toBe(Node.props(false))
		ExpectFunction(Probe1).never.toBe(Node.props(false))
		ExpectFunction(Node.props(false).LayoutOrder).toBeNil()
		ViewModelParentModule2()
	end)
	ItFunction("draws a mapped component's slot nodes as its View slots, none in its Inputs", function()
		-- upvalues: installHost (upval), CreateViewModelParentModule (upval), ChildNodeFunction (upval), SignalsModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), SduiNodeModule (upval), Frame (upval), ExpectFunction (upval), InputsResult (upval), Signal2 (upval)
		installHost()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local config = {
			componentType = "Probe",
			props = { label = "r" },
			analyticsContext = {}
		}
		local Node = ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal({
			debugName = "root",
			config = {
				componentType = "Tile",
				hasBindings = true,
				props = {
					title = "t",
					badgeConfig = {
						componentType = "Probe",
						props = { label = "b" },
						analyticsContext = {}
					}
				},
				nestedComponentConfigs = {
					footerComponent = {
						componentType = "Probe",
						props = { label = "f" },
						analyticsContext = {}
					}
				},
				propSignals = {
					items = SignalsModule.createSignal({ data = { config, config } })
				},
				nestedComponentConfigListPropSignalNames = { items = true },
				analyticsContext = {}
			},
			sduiContext = {
				appPage = "Home",
				dependencies = {
					logger = { reportError = function() end }
				}
			}
		})))(false)
		ReactTestingLibraryModule.render(TypedReactModule.createElement(SduiNodeModule, { node = Node }))
		ExpectFunction(Frame.viewModel.title(false)).toBe("t")
		ExpectFunction(InputsResult.footerComponent).toBeNil()
		ExpectFunction(Frame.footer.props.node).toBe(Node.nested("footerComponent", false))
		ExpectFunction(Frame.badge).toBeNil()
		local Count = 0
		
		for i, child in Frame.children do
			ExpectFunction(child.props.node.componentType).toBe("Probe")
			ExpectFunction(i).toMatch("^items_")
			Count += 1
		end
		ExpectFunction(Count).toBe(2)
		ReactTestingLibraryModule.act(function()
			-- upvalues: Signal2 (upval)
			Signal2(true)
		end)
		ExpectFunction(Frame.badge.props.node.props(false).label).toBe("b")
		ViewModelParentModule2()
	end)
	ItFunction("draws a view-only mapping's props and slot nodes with no ViewModel, rendering only when they change", function()
		-- upvalues: installHost (upval), GetSduiNodeDefinitionsModule (upval), CreateSduiNodeModule (upval), GetSduiComponentViewsModule (upval), TypedReactModule (upval), SignalsModule (upval), CreateViewModelParentModule (upval), ChildNodeFunction (upval), ReactTestingLibraryModule (upval), SduiNodeModule (upval), ExpectFunction (upval)
		installHost()
		local Count = 0
		local Frame = nil
		GetSduiNodeDefinitionsModule().register("Plain", function()
			-- upvalues: CreateSduiNodeModule (upval)
			return {
				mapping = CreateSduiNodeModule.viewMapping({
					inputs = function(p1, p2)
						return {
							title = p1.props(p2).title,
							padding = p1.props(p2).padding
						}
					end,
					nodeProps = { footerComponent = "footer" }
				})
			}
		end)
		GetSduiComponentViewsModule().register("Plain", function()
			-- upvalues: TypedReactModule (upval), Count (ref), Frame (ref)
			return {
				component = TypedReactModule.memo(function(p1)
					-- upvalues: Count (upval), Frame (upval)
					Count += 1
					Frame = p1
					
					return nil
				end)
			}
		end)
		local Signal, Signal2 = SignalsModule.createSignal({ data = "t" })
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local Node = ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal({
			debugName = "root",
			config = {
				componentType = "Plain",
				hasBindings = true,
				props = { padding = 4 },
				nestedComponentConfigs = {
					footerComponent = {
						componentType = "Probe",
						props = { label = "f" },
						analyticsContext = {}
					}
				},
				propSignals = { title = Signal },
				analyticsContext = {}
			},
			sduiContext = {
				appPage = "Home",
				dependencies = {
					logger = { reportError = function() end }
				}
			}
		})))(false)
		ReactTestingLibraryModule.render(TypedReactModule.createElement(SduiNodeModule, { node = Node }))
		ExpectFunction(Count).toBe(1)
		ExpectFunction(Frame.viewModel).toBeNil()
		ExpectFunction(Frame.padding).toBe(4)
		ExpectFunction(Frame.footer.props.node).toBe(Node.nested("footerComponent", false))
		ExpectFunction(Node.component(false)).toBeNil()
		ReactTestingLibraryModule.act(function()
			-- upvalues: Signal2 (copy)
			Signal2({ data = "t" })
		end)
		ExpectFunction(Count).toBe(1)
		ReactTestingLibraryModule.act(function()
			-- upvalues: Signal2 (copy)
			Signal2({ data = "u" })
		end)
		ExpectFunction(Count).toBe(2)
		ExpectFunction(Frame.title).toBe("u")
		ViewModelParentModule2()
	end)
	ItFunction("redraws a view-only mapping that reads a second source only once it is ready", function()
		-- upvalues: installHost (upval), SignalsModule (upval), GetSduiNodeDefinitionsModule (upval), CreateSduiNodeModule (upval), GetSduiComponentViewsModule (upval), TypedReactModule (upval), CreateViewModelParentModule (upval), ChildNodeFunction (upval), ReactTestingLibraryModule (upval), SduiNodeModule (upval), ExpectFunction (upval)
		installHost()
		local v1 = nil
		local Count = 0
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
			-- upvalues: TypedReactModule (upval), Count (ref), v1 (ref)
			return {
				component = TypedReactModule.memo(function(p1)
					-- upvalues: Count (upval), v1 (upval)
					Count += 1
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
		ExpectFunction(Count).toBe(0)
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
	ItFunction("draws a view-only mapping with no slots from the node's state alone: no view computed, nothing while filtered", function()
		-- upvalues: installHost (upval), GetSduiNodeDefinitionsModule (upval), CreateSduiNodeModule (upval), GetSduiComponentViewsModule (upval), TypedReactModule (upval), SignalsModule (upval), CreateViewModelParentModule (upval), ChildNodeFunction (upval), CountNodesModule (upval), ReactTestingLibraryModule (upval), SduiNodeModule (upval), ExpectFunction (upval)
		installHost()
		local Count = 0
		local v1 = nil
		GetSduiNodeDefinitionsModule().register("Label", function()
			-- upvalues: CreateSduiNodeModule (upval)
			return {
				mapping = CreateSduiNodeModule.viewMapping({
					inputs = function(p1, p2)
						return { title = p1.props(p2).title }
					end
				})
			}
		end)
		GetSduiComponentViewsModule().register("Label", function()
			-- upvalues: TypedReactModule (upval), Count (ref), v1 (ref)
			return {
				component = TypedReactModule.memo(function(p1)
					-- upvalues: Count (upval), v1 (upval)
					Count += 1
					v1 = p1
					
					return nil
				end)
			}
		end)
		local Signal, Signal2 = SignalsModule.createSignal({ data = "t" })
		local Signal1, Signal2_1 = SignalsModule.createSignal(false)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local Node = ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal({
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
		ExpectFunction(CountNodesModule(function()
			-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), SduiNodeModule (upval), Node (copy)
			ReactTestingLibraryModule.render(TypedReactModule.createElement(SduiNodeModule, { node = Node }))
		end).computeds).toBe(1)
		ExpectFunction(Count).toBe(1)
		ExpectFunction(v1.title).toBe("t")
		ReactTestingLibraryModule.act(function()
			-- upvalues: Signal2 (copy)
			Signal2({ data = "u" })
		end)
		ExpectFunction(Count).toBe(2)
		ExpectFunction(v1.title).toBe("u")
		ReactTestingLibraryModule.act(function()
			-- upvalues: Signal2_1 (copy)
			Signal2_1(true)
		end)
		ExpectFunction(Count).toBe(2)
		ExpectFunction(Node.view(false).viewProps).toBeNil()
		ReactTestingLibraryModule.act(function()
			-- upvalues: Signal2 (copy), Signal2_1 (copy)
			Signal2({ data = "v" })
			Signal2_1(false)
		end)
		ExpectFunction(Count).toBe(3)
		ExpectFunction(v1.title).toBe("v")
		ViewModelParentModule2()
	end)
	ItFunction("reads its definition from the node, not the definition registry, on every render", function()
		-- upvalues: installHost (upval), CreateViewModelParentModule (upval), ChildNodeFunction (upval), SignalsModule (upval), GetSduiNodeDefinitionsModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), SduiNodeModule (upval), ExpectFunction (upval), Frame (upval)
		installHost()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local Node = ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal({
			debugName = "root",
			config = {
				componentType = "Probe",
				props = { label = "a" },
				analyticsContext = {}
			},
			sduiContext = {
				appPage = "Home",
				dependencies = {
					logger = { reportError = function() end }
				}
			}
		})))(false)
		local Count = 0
		GetSduiNodeDefinitionsModule().register("Probe", function()
			-- upvalues: Count (ref)
			Count += 1
			
			return {}
		end)
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(SduiNodeModule, { node = Node }))
		ExpectFunction(Count).toBe(0)
		RenderResult.rerender(TypedReactModule.createElement(SduiNodeModule, { node = Node, props = { LayoutOrder = 3 } }))
		ExpectFunction(Frame.LayoutOrder).toBe(3)
		ExpectFunction(Count).toBe(0)
		ViewModelParentModule2()
	end)
	ItFunction("renders only the changed list child, and creates no node, when one child's config changes", function()
		-- upvalues: installHost (upval), GetSduiNodeDefinitionsModule (upval), GetSduiComponentViewsModule (upval), TypedReactModule (upval), SignalsModule (upval), CreateViewModelParentModule (upval), ChildNodeFunction (upval), ReactTestingLibraryModule (upval), SduiNodeModule (upval), ExpectFunction (upval), CountNodesModule (upval)
		installHost()
		local Count = 0
		local t = {}
		local SduiNodeDefinitionsModule = GetSduiNodeDefinitionsModule()
		local SduiComponentViewsModule = GetSduiComponentViewsModule()
		
		for _, value in { "List", "Cell" } do
			SduiNodeDefinitionsModule.register(value, function()
				return {}
			end)
		end
		SduiComponentViewsModule.register("List", function()
			-- upvalues: Count (ref), TypedReactModule (upval)
			return {
				component = function(p1)
					-- upvalues: Count (upval), TypedReactModule (upval)
					Count += 1
					
					return TypedReactModule.createElement("Frame", nil, p1.items)
				end
			}
		end)
		SduiComponentViewsModule.register("Cell", function()
			-- upvalues: t (copy)
			return {
				component = function(p1)
					-- upvalues: t (upval)
					t[p1.label] = (t[p1.label] or 0) + 1
					
					return nil
				end
			}
		end)
		
		local function cell(Label)
			return {
				componentType = "Cell",
				props = { label = Label },
				analyticsContext = {}
			}
		end
		
		local Data = {
			cell("first"),
			cell("second"),
			cell("third"),
			(cell("fourth"))
		}
		local Signal, Signal2 = SignalsModule.createSignal({ data = Data })
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		ReactTestingLibraryModule.render(TypedReactModule.createElement(SduiNodeModule, {
			node = ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal({
				debugName = "root",
				config = {
					componentType = "List",
					hasBindings = true,
					props = {},
					propSignals = { items = Signal },
					nestedComponentConfigListPropSignalNames = { items = true },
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
		ExpectFunction(Count).toBe(1)
		ExpectFunction(t).toEqual({ first = 1, second = 1, third = 1, fourth = 1 })
		local Copy = table.clone(Data)
		Copy[2] = cell("changed")
		ExpectFunction((CountNodesModule(function()
			-- upvalues: ReactTestingLibraryModule (upval), Signal2 (copy), Copy (copy)
			ReactTestingLibraryModule.act(function()
				-- upvalues: Signal2 (upval), Copy (upval)
				Signal2({ data = Copy })
			end)
		end))).toEqual({ computeds = 0, signals = 0, effects = 0 })
		ExpectFunction(Count).toBe(1)
		ExpectFunction(t).toEqual({
			first = 1,
			second = 1,
			changed = 1,
			third = 1,
			fourth = 1
		})
		ViewModelParentModule2()
	end)
end)
DescribeFunction("SduiNode unbound leaf cost", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), installHost (copy), CreateViewModelParentModule (copy), GetSduiComponentViewsModule (copy), GetSduiNodeDefinitionsModule (copy), SignalsModule (copy), CountNodesModule (copy), ChildNodeFunction (copy), SignalsReactModule (copy), TypedReactModule (copy), SduiNodeModule (copy), ExpectFunction (copy), ItFunction (copy), CreateSduiNodeModule (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	
	local function mountsLeaf(p1)
		-- upvalues: installHost (upval), CreateViewModelParentModule (upval), GetSduiComponentViewsModule (upval), GetSduiNodeDefinitionsModule (upval), SignalsModule (upval), CountNodesModule (upval), ChildNodeFunction (upval), SignalsReactModule (upval), TypedReactModule (upval), ReactTestingLibraryModule (upval), SduiNodeModule (upval), ExpectFunction (upval)
		installHost()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local Count = 0
		GetSduiComponentViewsModule().register("Leaf", function()
			-- upvalues: Count (ref)
			return {
				component = function()
					-- upvalues: Count (upval)
					Count += 1
					
					return nil
				end
			}
		end)
		GetSduiNodeDefinitionsModule().register("Leaf", p1)
		local Signal = SignalsModule.createSignal({
			debugName = "root",
			config = {
				componentType = "Leaf",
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
		local Node = nil
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: Node (ref), ChildNodeFunction (upval), ViewModelParentModule (copy), Signal (copy)
			Node = ChildNodeFunction(ViewModelParentModule, Signal)(false)
		end)
		local Count1 = 0
		local UseSignalStateFunction = SignalsReactModule.useSignalState
		
		function SignalsReactModule.useSignalState(...)
			-- upvalues: TypedReactModule (upval), Count1 (ref), UseSignalStateFunction (copy)
			local UseRefResult = TypedReactModule.useRef(false)
			
			if not UseRefResult.current then
				UseRefResult.current = true
				Count1 += 1
			end
			return UseSignalStateFunction(...)
		end
		
		local config = { signals = 0, computeds = 0, effects = 0 }
		local Success, Result = pcall(function()
			-- upvalues: config (ref), CountNodesModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), SduiNodeModule (upval), Node (ref)
			config = CountNodesModule(function()
				-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), SduiNodeModule (upval), Node (upval)
				ReactTestingLibraryModule.render(TypedReactModule.createElement(SduiNodeModule, { node = Node }))
			end)
		end)
		SignalsReactModule.useSignalState = UseSignalStateFunction
		
		if not Success then
			error(Result, 0)
		end
		ExpectFunction(CountNodesModuleResult.computeds + config.computeds).toBeLessThanOrEqual(1)
		ExpectFunction(CountNodesModuleResult.effects + config.effects).toBeLessThanOrEqual(1)
		ExpectFunction(Count1).toBe(1)
		ExpectFunction(Count).toBeLessThanOrEqual(1)
		ViewModelParentModule2()
	end
	
	ItFunction("SHOULD mount with at most 1 computed, 1 subscription and 1 render", function()
		-- upvalues: mountsLeaf (copy)
		mountsLeaf(function()
			return {}
		end)
	end)
	ItFunction("SHOULD mount a view-only mapping with no arguments at a leaf's cost: its props are the View's", function()
		-- upvalues: mountsLeaf (copy), CreateSduiNodeModule (upval)
		mountsLeaf(function()
			-- upvalues: CreateSduiNodeModule (upval)
			return { mapping = CreateSduiNodeModule.viewMapping({}) }
		end)
	end)
end)