local Parent = script:FindFirstAncestor("TemplateConformance").Parent
local DevPagesModule = require(Parent.DevPages.DevPages)
local PageFrameModule = require(Parent.PageRuntime.View.React.PageFrame)
local SignalsModule = require(Parent.Signals)
local CreateEntryViewModelModule = require(Parent.PageRuntime.createEntryViewModel)
local CreateMountedKeysModule = require(Parent.PageRuntime.createMountedKeys)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local GetFunction = require(Parent.PageRuntime.ViewModelTree).get
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local PageOfModule = require(Parent.PageRuntime.pageOf)
local TestFieldReadersModule = require(Parent.Dev.PageRuntimeDev.testFieldReaders)
local FoundationModule = require(Parent.Foundation)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local RecordedFixturesModule = require(Parent.RobloxAppHost.recordedFixtures)
local GetSduiComponentViewsModule = require(Parent.SduiRenderer.View.React.getSduiComponentViews)
local GetSduiListRowsRegistryModule = require(Parent.SduiPage.List.getSduiListRowsRegistry)
local SduiListRowCasesModule = require(script.Parent.Parent.SduiListRowCases)
local SduiMapperRowModule = require(Parent.SduiPage.List.View.React.SduiMapperRow)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEachFunction)
local Callback1 = require(Parent.Dev.HostDev.createSettleWithAct)(ReactTestingLibraryModule.act)
local List = {}

local function _(p1)
	-- upvalues: CreateTestRobloxAppHostModule (copy), List (copy)
	local TestRobloxAppHostModule, TestRobloxAppHostModule2 = CreateTestRobloxAppHostModule(p1)
	table.insert(List, TestRobloxAppHostModule2)
	
	return TestRobloxAppHostModule
end

local List1 = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List1 (copy), List (copy), RuntimeHostModule (copy)
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List1 do
		value()
	end
	table.clear(List1)
	
	for _, value1 in List do
		value1.stop()
	end
	table.clear(List)
	RuntimeHostModule.setRuntimeHost(nil)
end)
DescribeFunction("SDUI List row recycle", function()
	-- upvalues: SduiListRowCasesModule (copy), ItFunction (copy), RuntimeHostModule (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), RecordedFixturesModule (copy), DevPagesModule (copy), CreateTestRobloxAppHostModule (copy), List (copy), Parent (copy), List1 (copy), GetSduiListRowsRegistryModule (copy), GetSduiComponentViewsModule (copy), TypedReactModule (copy), SduiMapperRowModule (copy), FoundationModule (copy), ReactTestingLibraryModule (copy), ExpectFunction (copy)
	for _, cas in SduiListRowCasesModule.cases do
		ItFunction(`{cas.componentType}: a recycled row keeps its ViewModel and its entry's state, and binds again`, function()
			-- upvalues: RuntimeHostModule (upval), AllOnHostFlagsModule (upval), DefaultHostFlagsModule (upval), RecordedFixturesModule (upval), DevPagesModule (upval), CreateTestRobloxAppHostModule (upval), List (upval), Parent (upval), cas (copy), List1 (upval), GetSduiListRowsRegistryModule (upval), GetSduiComponentViewsModule (upval), TypedReactModule (upval), SduiMapperRowModule (upval), FoundationModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
			local SetRuntimeHostFunction: (any) -> () = RuntimeHostModule.setRuntimeHost
			local TestRobloxAppHostModule, TestRobloxAppHostModule2 = CreateTestRobloxAppHostModule({
				flags = AllOnHostFlagsModule(DefaultHostFlagsModule()),
				fixtures = RecordedFixturesModule(DevPagesModule)
			})
			table.insert(List, TestRobloxAppHostModule2)
			SetRuntimeHostFunction(TestRobloxAppHostModule)
			local RegisterAppSduiModule: () -> () = require(Parent.AppSdui.View.React.registerAppSdui)
			
			if RegisterAppSduiModule then
				RegisterAppSduiModule()
			end
			local v1 = cas.load()()
			table.insert(List1, v1.dispose)
			local GetResult = GetSduiListRowsRegistryModule().get(cas.componentType)
			
			if GetResult == nil then
				error(`{cas.componentType}: no List rows mapper is registered (lplat.json sdui.components.{cas.componentType}.listRows)`)
			end
			local function _()
				-- upvalues: GetResult (copy), v1 (copy)
				return GetResult(nil, 1, nil, v1.entryRow, false).rows
			end
			
			local GetResult1 = GetSduiComponentViewsModule().get(cas.componentType)
			
			local _ = function(p1): boolean
				-- upvalues: GetResult1 (copy)
				return GetResult1 ~= nil and (GetResult1.listRowViews ~= nil and GetResult1.listRowViews[p1] ~= nil)
			end
			
			local function tree(Rows, Key)
				-- upvalues: TypedReactModule (upval), SduiMapperRowModule (upval), cas (upval), FoundationModule (upval)
				local Elements = {}
				
				for _, row in Rows do
					if row.kind ~= nil then
						Elements[if row.key == Key then `{row.key}~recycled` else tostring(row.key)] = TypedReactModule.createElement(SduiMapperRowModule, {
							componentType = cas.componentType,
							kind = row.kind,
							viewModel = row.view.viewModel
						})
					end
				end
				return TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, Elements)
			end
			
			local Rows = GetResult(nil, 1, nil, v1.entryRow, false).rows
			
			for _, row in Rows do
				local NoKind = row.kind == nil
				
				if not NoKind then
					local Kind = row.kind
					NoKind = GetResult1 ~= nil and (GetResult1.listRowViews ~= nil and GetResult1.listRowViews[Kind] ~= nil)
				end
				if not NoKind then
					error(`{cas.componentType}: row kind {row.kind} has no View in listRowViews`)
				end
			end
			local RenderResult = ReactTestingLibraryModule.render(tree(Rows, nil))
			local StateResult = v1.state()
			ReactTestingLibraryModule.act(function()
				-- upvalues: v1 (copy)
				v1.advance()
			end)
			local Rows1 = GetResult(nil, 1, nil, v1.entryRow, false).rows
			RenderResult.rerender(tree(Rows1, nil))
			local StateResult1 = v1.state()
			local v2 = false
			
			for i, value1 in StateResult1 do
				v2 = v2 or StateResult[i] ~= value1
			end
			ExpectFunction(v2).toBe(true)
			local t = {}
			local Count = 0
			
			for _, value in Rows1 do
				if value.kind ~= nil and not t[value.kind] then
					t[value.kind] = true
					Count += 1
					local ViewModel = value.view.viewModel
					RenderResult.rerender(tree(Rows1, value.key))
					RenderResult.rerender(tree(Rows1, nil))
					
					for _, row1 in GetResult(nil, 1, nil, v1.entryRow, false).rows do
						if row1.key == value.key then
							ExpectFunction(row1.view.viewModel).toBe(ViewModel)
						end
					end
					local StateResult2 = v1.state()
					
					for i1, value2 in StateResult1 do
						ExpectFunction(StateResult2[i1]).toBe(value2)
					end
				end
			end
			if Count == 0 then
				error(`{cas.componentType}: its fixture's entry mapped to no mapper rows (a row with a kind)`)
			end
		end)
	end
end)

local function findViewModelNode(Children, ViewModel)
	-- upvalues: findViewModelNode (copy)
	local ViewModelNode = nil
	for _, child in Children do
		if child.viewModel == ViewModel then
			return child
		end
		ViewModelNode = findViewModelNode(child.children, ViewModel)
		
		if ViewModelNode then
			return ViewModelNode
		end
	end
	return nil
end

DescribeFunction("SDUI List row pooling", function()
	-- upvalues: SduiListRowCasesModule (copy), ItFunction (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), RecordedFixturesModule (copy), DevPagesModule (copy), CreateTestRobloxAppHostModule (copy), List (copy), RuntimeHostModule (copy), Parent (copy), CreateMountedKeysModule (copy), List1 (copy), GetSduiListRowsRegistryModule (copy), TypedReactModule (copy), SduiMapperRowModule (copy), SignalsModule (copy), CreatePageFunction (copy), JsonAdapterModule (copy), Callback (copy), CreateEntryViewModelModule (copy), TestFieldReadersModule (copy), ReactTestingLibraryModule (copy), FoundationModule (copy), PageFrameModule (copy), PageOfModule (copy), ExpectFunction (copy), Callback1 (copy), GetFunction (copy), findViewModelNode (copy)
	for _, cas in SduiListRowCasesModule.cases do
		ItFunction(`{cas.componentType}: a pooled row detaches its entry's ViewModel and keeps it and the entry's state; a same-key return attaches it again; a recreated ViewModel starts fresh`, function()
			-- upvalues: AllOnHostFlagsModule (upval), DefaultHostFlagsModule (upval), RecordedFixturesModule (upval), DevPagesModule (upval), CreateTestRobloxAppHostModule (upval), List (upval), RuntimeHostModule (upval), Parent (upval), CreateMountedKeysModule (upval), cas (copy), List1 (upval), GetSduiListRowsRegistryModule (upval), TypedReactModule (upval), SduiMapperRowModule (upval), SignalsModule (upval), CreatePageFunction (upval), JsonAdapterModule (upval), Callback (upval), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), ReactTestingLibraryModule (upval), FoundationModule (upval), PageFrameModule (upval), PageOfModule (upval), ExpectFunction (upval), Callback1 (upval), GetFunction (upval), findViewModelNode (upval)
			local TestRobloxAppHostModule, TestRobloxAppHostModule2 = CreateTestRobloxAppHostModule({
				flags = AllOnHostFlagsModule(DefaultHostFlagsModule()),
				fixtures = RecordedFixturesModule(DevPagesModule)
			})
			table.insert(List, TestRobloxAppHostModule2)
			RuntimeHostModule.setRuntimeHost(TestRobloxAppHostModule)
			local RegisterAppSduiModule: () -> () = require(Parent.AppSdui.View.React.registerAppSdui)
			
			if RegisterAppSduiModule then
				RegisterAppSduiModule()
			end
			local MountedKeysModule = CreateMountedKeysModule()
			local t = {}
			local ListMounts = {
				mount = function(Text: string)
					-- upvalues: MountedKeysModule (copy), t (copy)
					local MountResult = MountedKeysModule.mount(Text)
					local Entry = if string.sub(Text, 1, 6) == "entry:" then MountedKeysModule.mount("entry") else nil
					t[Text] = (t[Text] or 0) + 1
					local Flag = false
					
					return function()
						-- upvalues: Flag (ref), t (upval), Text (copy), MountResult (copy), Entry (copy)
						if Flag then return end
						Flag = true
						t[Text] -= 1
						
						if t[Text] == 0 then
							t[Text] = nil
						end
						MountResult()
						
						if Entry ~= nil then
							Entry()
						end
					end
				end,
				attached = MountedKeysModule.attached
			}
			
			local function isEntryAttached(p1)
				-- upvalues: MountedKeysModule (copy)
				return MountedKeysModule.attached("entry", p1)
			end
			
			local LoadResult = cas.load()
			local Result = LoadResult({ attached = isEntryAttached })
			table.insert(List1, function()
				-- upvalues: Result (ref)
				Result.dispose()
			end)
			local GetResult = GetSduiListRowsRegistryModule().get(cas.componentType)
			
			if GetResult == nil then
				error(`{cas.componentType}: no List rows mapper is registered (lplat.json sdui.components.{cas.componentType}.listRows)`)
			end
			local Tbl = {}
			
			local function listItemsOf(p1)
				-- upvalues: Tbl (copy), GetResult (copy), Result (ref)
				local List = {}
				table.clear(Tbl)
				
				if p1 then
					for _, row in GetResult(nil, 1, nil, Result.entryRow, false).rows do
						if row.kind ~= nil then
							local EntryName: string = `entry:{row.key}`
							Tbl[EntryName] = row
							table.insert(List, {
								key = EntryName,
								estimatedHeight = row.estimatedHeight,
								spacingBefore = row.spacingBefore
							})
						end
					end
				end
				for i = 1, 120 do
					table.insert(List, { estimatedHeight = 40, key = `filler{i}` })
				end
				return List
			end
			
			local Tbl1 = {}
			
			local function Row(p2)
				-- upvalues: Tbl (copy), TypedReactModule (upval), Tbl1 (copy), SduiMapperRowModule (upval), cas (upval)
				local Key = p2.item.key
				local Entry = Tbl[Key]
				
				if Entry == nil then
					return TypedReactModule.createElement("Frame", {
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						Size = UDim2.new(1, 0, 0, 40)
					})
				else
					Tbl1[Key] = (Tbl1[Key] or 0) + 1
					
					return TypedReactModule.createElement(SduiMapperRowModule, {
						componentType = cas.componentType,
						kind = Entry.kind,
						viewModel = Entry.view.viewModel
					})
				end
			end
			
			local Signal, Signal2 = SignalsModule.createSignal((listItemsOf(true)))
			local Page = CreatePageFunction({
				definition = table.freeze({
					name = "SduiListRowPool",
					layout = { content = "list", composition = "none" }
				}),
				adapter = JsonAdapterModule
			})
			local CallbackResult = Callback({
				createEntryViewModel = function(Entry, ShellContext)
					-- upvalues: CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), Page (copy), SignalsModule (upval), Signal (copy), ListMounts (copy)
					return CreateEntryViewModelModule({
						fieldReaders = TestFieldReadersModule,
						entry = Entry,
						shellContext = ShellContext,
						resource = Page,
						create = function()
							-- upvalues: SignalsModule (upval), Signal (upval), ListMounts (upval)
							return {
								listItems = SignalsModule.createComputed(function(p2)
									-- upvalues: Signal (upval)
									return Signal(p2)
								end),
								listMounts = ListMounts
							}
						end
					})
				end
			})
			ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
				Host = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(700, 500) }, {
					Page = TypedReactModule.createElement(PageFrameModule, {
						fieldReaders = TestFieldReadersModule,
						entry = CallbackResult.entry,
						resource = Page,
						row = Row,
						viewModel = CallbackResult.viewModel
					})
				})
			}))
			local ScrollStore = PageOfModule(CallbackResult.viewModel).scrollStore
			
			local function _(Y)
				-- upvalues: ReactTestingLibraryModule (upval), ScrollStore (copy)
				ReactTestingLibraryModule.act(function()
					-- upvalues: ScrollStore (upval), Y (copy)
					ScrollStore.getScrollingFrame(false).CanvasPosition = Vector2.new(0, Y)
				end)
			end
			
			local _ = function()
				-- upvalues: ScrollStore (copy), ReactTestingLibraryModule (upval)
				local ScrollingFrame = ScrollStore.getScrollingFrame(false)
				local Largest = math.max(0, ScrollingFrame.AbsoluteCanvasSize.Y - ScrollingFrame.AbsoluteWindowSize.Y)
				ReactTestingLibraryModule.act(function()
					-- upvalues: ScrollStore (upval), Largest (copy)
					ScrollStore.getScrollingFrame(false).CanvasPosition = Vector2.new(0, Largest)
				end)
			end
			
			local _ = function(): number
				-- upvalues: Tbl (copy), t (copy)
				local Count = 0
				
				for i in Tbl do
					if t[i] ~= nil then
						Count += 1
					end
				end
				return Count
			end
			
			local function expectStateIs(StateResult)
				-- upvalues: Result (ref), ExpectFunction (upval)
				local StateResult1 = Result.state()
				
				for i, value in StateResult do
					ExpectFunction(StateResult1[i]).toBe(value)
				end
			end
			
			Callback1(function()
				-- upvalues: ExpectFunction (upval), ScrollStore (copy), isEntryAttached (copy)
				ExpectFunction(ScrollStore.getScrollingFrame(false)).never.toBeNil()
				ExpectFunction(isEntryAttached(false)).toBe(true)
			end)
			local ComponentResult = Result.entryRow.view.node.component()
			local List2 = {}
			
			for _, value in GetFunction().roots() do
				table.insert(List2, value)
			end
			local ViewModelNode = findViewModelNode(List2, ComponentResult)
			
			if ViewModelNode == nil or ViewModelNode.attached == nil then
				error(`{cas.componentType}: its entry's ViewModel has no node in the instance tree`)
			end
			local AttachedFunction = ViewModelNode.attached
			ExpectFunction(AttachedFunction(false)).toBe(true)
			local StateResult = Result.state()
			ReactTestingLibraryModule.act(function()
				-- upvalues: Result (ref), Signal2 (copy), listItemsOf (copy)
				Result.advance()
				Signal2((listItemsOf(true)))
			end)
			Callback1(function()
				-- upvalues: ExpectFunction (upval), isEntryAttached (copy)
				ExpectFunction(isEntryAttached(false)).toBe(true)
			end)
			local StateResult1 = Result.state()
			local v3 = false
			
			for i, value1 in StateResult1 do
				v3 = v3 or StateResult[i] ~= value1
			end
			ExpectFunction(v3).toBe(true)
			local ViewModels = {}
			
			for i1, value2 in Tbl do
				ViewModels[i1] = value2.view.viewModel
			end
			local ScrollingFrame = ScrollStore.getScrollingFrame(false)
			local Largest = math.max(0, ScrollingFrame.AbsoluteCanvasSize.Y - ScrollingFrame.AbsoluteWindowSize.Y)
			ReactTestingLibraryModule.act(function()
				-- upvalues: ScrollStore (copy), Largest (copy)
				ScrollStore.getScrollingFrame(false).CanvasPosition = Vector2.new(0, Largest)
			end)
			Callback1(function()
				-- upvalues: ExpectFunction (upval), isEntryAttached (copy)
				ExpectFunction(isEntryAttached(false)).toBe(false)
			end)
			local Count = 0
			
			for i2 in Tbl do
				if t[i2] ~= nil then
					Count += 1
				end
			end
			ExpectFunction(Count).toBe(0)
			ExpectFunction(AttachedFunction(false)).toBe(false)
			expectStateIs(StateResult1)
			local Copy = table.clone(Tbl1)
			local Y = 0
			ReactTestingLibraryModule.act(function()
				-- upvalues: ScrollStore (copy), Y (copy)
				ScrollStore.getScrollingFrame(false).CanvasPosition = Vector2.new(0, Y)
			end)
			Callback1(function()
				-- upvalues: ExpectFunction (upval), isEntryAttached (copy)
				ExpectFunction(isEntryAttached(false)).toBe(true)
			end)
			ExpectFunction(AttachedFunction(false)).toBe(true)
			ExpectFunction(Result.entryRow.view.node.component()).toBe(ComponentResult)
			
			for _, row in GetResult(nil, 1, nil, Result.entryRow, false).rows do
				local EntryName: string = `entry:{row.key}`
				
				if ViewModels[EntryName] ~= nil then
					ExpectFunction(row.view.viewModel).toBe(ViewModels[EntryName])
				end
				ExpectFunction(Tbl1[EntryName] or 0).toBeLessThanOrEqual((Copy[EntryName] or 0) + 1)
			end
			expectStateIs(StateResult1)
			local ScrollingFrame1 = ScrollStore.getScrollingFrame(false)
			local Largest1 = math.max(0, ScrollingFrame1.AbsoluteCanvasSize.Y - ScrollingFrame1.AbsoluteWindowSize.Y)
			ReactTestingLibraryModule.act(function()
				-- upvalues: ScrollStore (copy), Largest1 (copy)
				ScrollStore.getScrollingFrame(false).CanvasPosition = Vector2.new(0, Largest1)
			end)
			Callback1(function()
				-- upvalues: ExpectFunction (upval), isEntryAttached (copy)
				ExpectFunction(isEntryAttached(false)).toBe(false)
			end)
			ExpectFunction(function()
				-- upvalues: ReactTestingLibraryModule (upval), Signal2 (copy), listItemsOf (copy), Callback1 (upval), ExpectFunction (upval), isEntryAttached (copy)
				ReactTestingLibraryModule.act(function()
					-- upvalues: Signal2 (upval), listItemsOf (upval)
					Signal2((listItemsOf(false)))
				end)
				Callback1(function()
					-- upvalues: ExpectFunction (upval), isEntryAttached (upval)
					ExpectFunction(isEntryAttached(false)).toBe(false)
				end)
			end).never.toThrow()
			Result.dispose()
			Result = LoadResult({ attached = isEntryAttached })
			ExpectFunction(Result.entryRow.view.node.component()).never.toBe(ComponentResult)
			ReactTestingLibraryModule.act(function()
				-- upvalues: Signal2 (copy), listItemsOf (copy)
				Signal2((listItemsOf(true)))
			end)
			local Y1 = 0
			ReactTestingLibraryModule.act(function()
				-- upvalues: ScrollStore (copy), Y1 (copy)
				ScrollStore.getScrollingFrame(false).CanvasPosition = Vector2.new(0, Y1)
			end)
			Callback1(function()
				-- upvalues: ExpectFunction (upval), isEntryAttached (copy)
				ExpectFunction(isEntryAttached(false)).toBe(true)
			end)
			local StateResult2 = Result.state()
			
			for i3, value3 in StateResult1 do
				if StateResult[i3] ~= value3 then
					ExpectFunction(StateResult2[i3]).toBe(StateResult[i3])
				end
			end
		end)
	end
end)