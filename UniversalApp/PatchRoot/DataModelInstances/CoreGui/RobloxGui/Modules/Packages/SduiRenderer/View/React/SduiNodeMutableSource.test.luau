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
local ChildNodeFunction = require(Parent.SduiRenderer.createSduiNode).childNode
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
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), ItFunction (copy), Callback (copy), GetSduiNodeDefinitionsModule (copy), GetSduiComponentViewsModule (copy), Probe (copy), CreateViewModelParentModule (copy), SignalsModule (copy), ChildNodeFunction (copy), TypedReactModule (copy), SduiNodeModule (copy), ExpectFunction (copy), t (ref), Count (ref)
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
end)