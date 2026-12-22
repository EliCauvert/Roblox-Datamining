local Parent = script:FindFirstAncestor("TemplateConformance").Parent
local TestEntriesModule = require(Parent.Dev.AppShellDev.View.React.testEntries)
local DevPagesModule = require(Parent.DevPages.DevPages)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ListCasesModule = require(script.Parent.Parent.ListCases)
local GetFunction = require(Parent.PageRuntime.ViewModelTree).get
local ListItemsOfModule = require(Parent.PageRuntime.listItemsOf)
local ListMountsOfModule = require(Parent.PageRuntime.listMountsOf)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local RecordedFixturesModule = require(Parent.RobloxAppHost.recordedFixtures)
local Callback1 = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = TestEntriesModule(AfterEachFunction)
local List = {}

local function _(p1)
	-- upvalues: CreateTestRobloxAppHostModule (copy), List (copy)
	local TestRobloxAppHostModule, TestRobloxAppHostModule2 = CreateTestRobloxAppHostModule(p1)
	table.insert(List, TestRobloxAppHostModule2)
	
	return TestRobloxAppHostModule
end

AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy), RuntimeHostModule (copy)
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List do
		value.stop()
	end
	table.clear(List)
	RuntimeHostModule.setRuntimeHost(nil)
end)

local function findNode(Children, Key)
	-- upvalues: findNode (copy)
	local Node = nil
	for _, child in Children do
		if child.key == Key then
			return child
		end
		Node = findNode(child.children, Key)
		
		if Node then
			return Node
		end
	end
	return nil
end

DescribeFunction("List page row retention", function()
	-- upvalues: ListCasesModule (copy), ItFunction (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), RecordedFixturesModule (copy), DevPagesModule (copy), CreateTestRobloxAppHostModule (copy), List (copy), RuntimeHostModule (copy), Callback (copy), ListItemsOfModule (copy), Callback1 (copy), ExpectFunction (copy), ListMountsOfModule (copy), GetFunction (copy), findNode (copy)
	for _, page in ListCasesModule.pages do
		ItFunction(`{page}: a recycled row keeps its ViewModel and re-binds it`, function()
			-- upvalues: AllOnHostFlagsModule (upval), DefaultHostFlagsModule (upval), RecordedFixturesModule (upval), DevPagesModule (upval), CreateTestRobloxAppHostModule (upval), List (upval), RuntimeHostModule (upval), page (copy), Callback (upval), ListItemsOfModule (upval), Callback1 (upval), ExpectFunction (upval), ListMountsOfModule (upval), GetFunction (upval), findNode (upval)
			local TestRobloxAppHostModule, TestRobloxAppHostModule2 = CreateTestRobloxAppHostModule({
				flags = AllOnHostFlagsModule(DefaultHostFlagsModule()),
				fixtures = RecordedFixturesModule(DevPagesModule)
			})
			table.insert(List, TestRobloxAppHostModule2)
			RuntimeHostModule.setRuntimeHost(TestRobloxAppHostModule)
			local CallbackResult = Callback((DevPagesModule[page].load()))
			local ListItemsOfModuleResult = ListItemsOfModule(CallbackResult.viewModel)
			Callback1(function()
				-- upvalues: ExpectFunction (upval), ListItemsOfModuleResult (copy)
				ExpectFunction(#ListItemsOfModuleResult(false)).toBeGreaterThan(0)
			end)
			local ListMountsOfModuleResult = ListMountsOfModule(CallbackResult.viewModel)
			
			if ListMountsOfModuleResult == nil then
				error(`{page}: its ViewModel has no listMounts (a List page keeps its rows by key)`)
			end
			local GetResult = GetFunction()
			local Key = nil
			
			local function row()
				-- upvalues: GetResult (copy), findNode (upval), Key (ref)
				local List = {}
				
				for _, value in GetResult.roots() do
					table.insert(List, value)
				end
				return (findNode(List, Key))
			end
			
			local v1 = nil
			
			for _, value in ListItemsOfModuleResult(false) do
				Key = value.key
				v1 = row()
				
				if v1 ~= nil and v1.attached ~= nil then break end
				v1 = nil
			end
			if v1 == nil or v1.attached == nil or Key == nil then
				error(`{page}: none of its {#ListItemsOfModuleResult(false)} rows has a node in the instance tree`)
			end
			local ViewModel = v1.viewModel
			local AttachedFunction = v1.attached
			ExpectFunction(AttachedFunction(false)).toBe(false)
			local MountResult: () -> () = ListMountsOfModuleResult.mount(Key)
			ExpectFunction(AttachedFunction(false)).toBe(true)
			MountResult()
			ExpectFunction(AttachedFunction(false)).toBe(false)
			ExpectFunction(row().viewModel).toBe(ViewModel)
			local MountResult1: () -> () = ListMountsOfModuleResult.mount(Key)
			ExpectFunction(row().viewModel).toBe(ViewModel)
			ExpectFunction(AttachedFunction(false)).toBe(true)
			MountResult1()
		end)
	end
end)