local Parent = script:FindFirstAncestor("React").Parent.Parent.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local ItemIndexOfModule = require(Parent.Dev.ImpressionsDev.itemIndexOf)
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local GetSduiComponentViewsModule = require(Parent.SduiRenderer.View.React.getSduiComponentViews)
local ChildNodeFunction = require(Parent.SduiRenderer.createSduiNode).childNode
local SignalsModule = require(Parent.Signals)
local CreatePulseModule = require(Parent.Pulse.createPulse)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SduiCollectionItemFrameViewModule = require(Parent.SduiCollectionItemFrame.Components.SduiCollectionItemFrame.View.React.SduiCollectionItemFrameView)
local AttachImpressionsModule = require(Parent.Impressions.attachImpressions)
local CreateItemRecordsModule = require(Parent.SduiCollections.createItemRecords)
local CollectionService = game:GetService("CollectionService")
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (ref)
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List do
		value()
	end
	List = {}
end)

local function ViewProbe()
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.View, { Size = UDim2.fromOffset(10, 10) })
end

local Callback = FakeRuntimeHostsModule(AfterEachFunction)

local function installHost(...)
	-- upvalues: Callback (copy), GetSduiNodeDefinitionsModule (copy), GetSduiComponentViewsModule (copy), ViewProbe (copy)
	local CallbackResult = Callback(...)
	GetSduiNodeDefinitionsModule().register("View", function()
		return {}
	end)
	GetSduiComponentViewsModule().register("View", function()
		-- upvalues: ViewProbe (upval)
		return { component = ViewProbe }
	end)
	
	return CallbackResult
end

local function itemNode()
	-- upvalues: CreateViewModelParentModule (copy), List (ref), ChildNodeFunction (copy), SignalsModule (copy)
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	table.insert(List, ViewModelParentModule2)
	
	return (ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal({
		debugName = "item",
		config = {
			__isClientBinding = true,
			componentType = "View",
			props = {},
			analyticsContext = {}
		},
		sduiContext = {
			appPage = "Home",
			dependencies = {
				logger = { reportError = function() end }
			}
		}
	}))))
end

DescribeFunction("SduiCollectionItem", function()
	-- upvalues: ItFunction (copy), installHost (copy), CreateViewModelParentModule (copy), List (ref), itemNode (copy), SignalsModule (copy), AttachImpressionsModule (copy), CreatePulseModule (copy), CreateItemRecordsModule (copy), TypedReactModule (copy), SduiCollectionItemFrameViewModule (copy), ReactTestingLibraryModule (copy), FoundationModule (copy), CollectionService (copy), ExpectFunction (copy), ItemIndexOfModule (copy)
	ItFunction("SHOULD tag the item for impressions and untag it on unmount", function()
		-- upvalues: installHost (upval), CreateViewModelParentModule (upval), List (upval), itemNode (upval), SignalsModule (upval), AttachImpressionsModule (upval), CreatePulseModule (upval), CreateItemRecordsModule (upval), TypedReactModule (upval), SduiCollectionItemFrameViewModule (upval), ReactTestingLibraryModule (upval), FoundationModule (upval), CollectionService (upval), ExpectFunction (upval), ItemIndexOfModule (upval)
		installHost()
		local _, ViewModelParentModule2 = CreateViewModelParentModule()
		table.insert(List, ViewModelParentModule2)
		local ItemNodeResult = itemNode()
		local AttachImpressionsModuleResult = AttachImpressionsModule({
			scope = { onDispose = function() end },
			whileAttached = function(Callback: (any) -> ())
				Callback({ onDispose = function() end })
			end,
			isEntryActive = SignalsModule.createSignal(true)
		}, {
			entryKey = "entry-1",
			debugName = "Test.collection",
			contentBounds = SignalsModule.createSignal({ min = Vector2.zero, max = Vector2.new(1000, 800) })
		}, {
			dataVersion = "static",
			container = nil,
			scroller = "none",
			visibilityObserver = "none",
			impressionsTag = SignalsModule.createSignal("test_tag"),
			isTracking = SignalsModule.createSignal(true),
			area = SignalsModule.createSignal("screen"),
			requests = CreatePulseModule().pulse,
			send = function()
				return function() end
			end
		})
		local ItemRecordsModule = CreateItemRecordsModule({
			items = function()
				return { [3] = true }
			end,
			nodeByIdentity = function(p1)
				-- upvalues: ItemNodeResult (copy)
				return { ["3"] = ItemNodeResult(p1) }
			end
		})
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
			Subject = TypedReactModule.createElement(SduiCollectionItemFrameViewModule, {
				record = ItemRecordsModule.itemRecords(false).at(3),
				node = ItemRecordsModule.nodeOf(3, false),
				impressionStamp = AttachImpressionsModuleResult.stamp(false)
			})
		}))
		local TestTagTagged = CollectionService:GetTagged("test_tag")
		ExpectFunction(#TestTagTagged).toBe(1)
		local TestTagTaggedEntry = TestTagTagged[1]
		ExpectFunction(ItemIndexOfModule(TestTagTaggedEntry)).toBe(3)
		ExpectFunction(TestTagTaggedEntry.LayoutOrder).toBe(3)
		RenderResult.unmount()
		ExpectFunction(CollectionService:HasTag(TestTagTaggedEntry, "test_tag")).toBe(false)
	end)
	ItFunction("SHOULD report its instance, re-fire a new focusRef, and keep its tag through a composite change", function()
		-- upvalues: installHost (upval), CreateViewModelParentModule (upval), List (upval), itemNode (upval), SignalsModule (upval), AttachImpressionsModule (upval), CreatePulseModule (upval), CreateItemRecordsModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiCollectionItemFrameViewModule (upval), ReactTestingLibraryModule (upval), CollectionService (upval), ExpectFunction (upval), ItemIndexOfModule (upval)
		installHost()
		local _, ViewModelParentModule2 = CreateViewModelParentModule()
		table.insert(List, ViewModelParentModule2)
		local ItemNodeResult = itemNode()
		local AttachImpressionsModuleResult = AttachImpressionsModule({
			scope = { onDispose = function() end },
			whileAttached = function(Callback: (any) -> ())
				Callback({ onDispose = function() end })
			end,
			isEntryActive = SignalsModule.createSignal(true)
		}, {
			entryKey = "entry-1",
			debugName = "Test.collection",
			contentBounds = SignalsModule.createSignal({ min = Vector2.zero, max = Vector2.new(1000, 800) })
		}, {
			dataVersion = "static",
			container = nil,
			scroller = "none",
			visibilityObserver = "none",
			impressionsTag = SignalsModule.createSignal("test_tag"),
			isTracking = SignalsModule.createSignal(true),
			area = SignalsModule.createSignal("screen"),
			requests = CreatePulseModule().pulse,
			send = function()
				return function() end
			end
		})
		local List1 = {}
		local Signal, Signal2 = SignalsModule.createSignal({ [3] = "first" })
		local ItemRecordsModule = CreateItemRecordsModule({
			items = function()
				return { [3] = true }
			end,
			nodeByIdentity = function(p1)
				-- upvalues: ItemNodeResult (copy)
				return { ["3"] = ItemNodeResult(p1) }
			end,
			tags = Signal,
			onItemInstanceChanged = function(Index, p1)
				-- upvalues: List1 (copy)
				table.insert(List1, { index = Index, instance = p1 })
			end
		})
		local config = { first = {}, second = {} }
		
		local function _(p1)
			-- upvalues: config (copy)
			return function(p2)
				-- upvalues: config (upval), p1 (copy)
				table.insert(config[p1], p2)
			end
		end
		
		local v1 = "first"
		
		local function FocusRef(p1)
			-- upvalues: config (copy), v1 (copy)
			table.insert(config[v1], p1)
		end
		
		local v2 = "second"
		
		local function FocusRef1(p1)
			-- upvalues: config (copy), v2 (copy)
			table.insert(config[v2], p1)
		end
		
		local function element(FocusRef)
			-- upvalues: TypedReactModule (upval), FoundationModule (upval), SduiCollectionItemFrameViewModule (upval), ItemRecordsModule (copy), AttachImpressionsModuleResult (copy)
			return TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
				Subject = TypedReactModule.createElement(SduiCollectionItemFrameViewModule, {
					record = ItemRecordsModule.itemRecords(false).at(3),
					node = ItemRecordsModule.nodeOf(3, false),
					impressionStamp = AttachImpressionsModuleResult.stamp(false),
					focusRef = FocusRef
				})
			})
		end
		
		local RenderResult = ReactTestingLibraryModule.render(element(FocusRef))
		local TestTagTaggedEntry = CollectionService:GetTagged("test_tag")[1]
		ExpectFunction(TestTagTaggedEntry).never.toBeNil()
		ExpectFunction(List1).toEqual({ { index = 3, instance = TestTagTaggedEntry } })
		ExpectFunction(config.first).toEqual({ TestTagTaggedEntry })
		local Count = 0
		local Count1 = 0
		local Connection = CollectionService:GetInstanceRemovedSignal("test_tag"):Connect(function()
			-- upvalues: Count (ref)
			Count += 1
		end)
		local Connection1 = CollectionService:GetInstanceAddedSignal("test_tag"):Connect(function()
			-- upvalues: Count1 (ref)
			Count1 += 1
		end)
		table.insert(List, function()
			-- upvalues: Connection (copy), Connection1 (copy)
			Connection:Disconnect()
			Connection1:Disconnect()
		end)
		RenderResult.rerender(element(FocusRef1))
		ExpectFunction(config.second).toEqual({ TestTagTaggedEntry })
		Signal2({ [3] = "second" })
		RenderResult.rerender(element(FocusRef1))
		ExpectFunction(#List1 >= 3).toBe(true)
		ExpectFunction(List1[#List1]).toEqual({ index = 3, instance = TestTagTaggedEntry })
		ExpectFunction(config.second[#config.second]).toBe(TestTagTaggedEntry)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Count).toBe(0)
		ExpectFunction(Count1).toBe(0)
		ExpectFunction(CollectionService:HasTag(TestTagTaggedEntry, "test_tag")).toBe(true)
		ExpectFunction(ItemIndexOfModule(TestTagTaggedEntry)).toBe(3)
	end)
end)
DescribeFunction("SduiCollectionItemFrame cost", function()
	-- upvalues: ItFunction (copy), installHost (copy), CreateViewModelParentModule (copy), List (ref), itemNode (copy), CreateItemRecordsModule (copy), TypedReactModule (copy), CountNodesModule (copy), ReactTestingLibraryModule (copy), SduiCollectionItemFrameViewModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD make no signal, computed or subscription and at most lua-apps' 1 effect per mounted item", function()
		-- upvalues: installHost (upval), CreateViewModelParentModule (upval), List (upval), itemNode (upval), CreateItemRecordsModule (upval), TypedReactModule (upval), CountNodesModule (upval), ReactTestingLibraryModule (upval), SduiCollectionItemFrameViewModule (upval), ExpectFunction (upval)
		installHost()
		local _, ViewModelParentModule2 = CreateViewModelParentModule()
		table.insert(List, ViewModelParentModule2)
		local ItemNodeResult = itemNode()
		local AtResult = CreateItemRecordsModule({
			items = function()
				return { [3] = true }
			end,
			nodeByIdentity = function(p1)
				-- upvalues: ItemNodeResult (copy)
				return { ["3"] = ItemNodeResult(p1) }
			end
		}).itemRecords(false).at(3)
		local UseEffectFunction = TypedReactModule.useEffect
		local UseLayoutEffectFunction = TypedReactModule.useLayoutEffect
		local Count = 0
		
		function TypedReactModule.useEffect(...)
			-- upvalues: Count (ref), UseEffectFunction (copy)
			Count += 1
			
			return UseEffectFunction(...)
		end
		
		function TypedReactModule.useLayoutEffect(...)
			-- upvalues: Count (ref), UseLayoutEffectFunction (copy)
			Count += 1
			
			return UseLayoutEffectFunction(...)
		end
		
		local config = { signals = 0, computeds = 0, effects = 0 }
		local Success, Result = pcall(function()
			-- upvalues: config (ref), CountNodesModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), SduiCollectionItemFrameViewModule (upval), AtResult (copy)
			config = CountNodesModule(function()
				-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), SduiCollectionItemFrameViewModule (upval), AtResult (upval)
				ReactTestingLibraryModule.render(TypedReactModule.createElement(SduiCollectionItemFrameViewModule, { record = AtResult }))
			end)
		end)
		TypedReactModule.useEffect = UseEffectFunction
		TypedReactModule.useLayoutEffect = UseLayoutEffectFunction
		
		if not Success then
			error(Result, 0)
		end
		ExpectFunction(config.signals).toBeLessThanOrEqual(0)
		ExpectFunction(config.computeds).toBeLessThanOrEqual(0)
		ExpectFunction(config.effects).toBeLessThanOrEqual(0)
		ExpectFunction(Count).toBeLessThanOrEqual(1)
	end)
end)
DescribeFunction("useImpressionsFrame cost", function()
	-- upvalues: ItFunction (copy), Parent (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD give every untracked item the same ref", function()
		-- upvalues: Parent (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), ExpectFunction (upval)
		local UseImpressionsFrameModule = require(Parent.Impressions.View.React.useImpressionsFrame)
		local t = {}
		
		local function Probe(p1)
			-- upvalues: UseImpressionsFrameModule (copy), t (copy)
			t[p1.index] = UseImpressionsFrameModule(nil, p1.index, true)
			
			return nil
		end
		
		ReactTestingLibraryModule.render(TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
			First = TypedReactModule.createElement(Probe, { index = 1 }),
			Second = TypedReactModule.createElement(Probe, { index = 2 })
		}))
		ExpectFunction(t[1]).toBe(t[2])
		ExpectFunction(t[1]).never.toBeNil()
	end)
end)