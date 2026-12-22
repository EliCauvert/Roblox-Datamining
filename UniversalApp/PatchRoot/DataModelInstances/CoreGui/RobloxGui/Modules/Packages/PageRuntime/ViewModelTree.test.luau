local Parent = script:FindFirstAncestor("PageRuntime").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local APPVIEWMODELROOTModule = require(Parent.PageRuntime.APP_VIEW_MODEL_ROOT)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local CreatePageViewModelModule = require(Parent.PageRuntime.createPageViewModel)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local ViewModelTreeModule = require(Parent.PageRuntime.ViewModelTree)
local GetFunction = ViewModelTreeModule.get
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local SignalsModule = require(Parent.Signals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function createTile(p1)
	-- upvalues: SignalsModule (copy)
	return {
		label = SignalsModule.createComputed(function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).label
		end)
	}
end

local function names(Children)
	local List = {}
	
	for _, child in Children do
		table.insert(List, `{child.name}/{child.key}`)
	end
	return List
end

local config = {
	name = "Tile",
	viewModel = createTile,
	key = function(p1)
		return p1.id
	end
}
local config1 = { name = "Tile", viewModel = createTile }
DescribeFunction("ViewModel tree", function()
	-- upvalues: ItFunction (copy), Callback (copy), CreatePageFunction (copy), JsonAdapterModule (copy), CreatePageViewModelModule (copy), SignalsModule (copy), config (copy), config1 (copy), GetFunction (copy), ExpectFunction (copy), names (copy), CreateViewModelParentModule (copy), APPVIEWMODELROOTModule (copy), ViewModelTreeModule (copy)
	ItFunction("walks a page ViewModel and its component ViewModels, and drops a disposed one", function()
		-- upvalues: Callback (upval), CreatePageFunction (upval), JsonAdapterModule (upval), CreatePageViewModelModule (upval), SignalsModule (upval), config (upval), config1 (upval), GetFunction (upval), ExpectFunction (upval), names (upval)
		Callback()
		local Page = CreatePageFunction({
			definition = table.freeze({ name = "Games", title = "Games" }),
			adapter = JsonAdapterModule
		})
		local Child = nil
		local Callback1: (any) -> () = nil
		local Callback2: (any) -> () = nil
		local PageViewModelModule, PageViewModelModule2 = CreatePageViewModelModule({
			entryKey = "entry-1",
			resource = Page,
			create = function(p1)
				-- upvalues: SignalsModule (upval), Callback1 (ref), Callback2 (ref), Child (ref), config (upval), config1 (upval)
				local Signal, Signal2 = SignalsModule.createSignal({ id = "a", label = "A" })
				Callback1 = Signal2
				local Signal1, Signal2_1 = SignalsModule.createSignal({ id = "b", label = "B" })
				Callback2 = Signal2_1
				Child = p1.createChild(config, Signal)
				p1.createOptionalChild(config1, Signal1)
				
				return {}
			end
		})
		local GetResult = GetFunction()
		local Entry1 = GetResult.roots()["entry-1"]
		ExpectFunction(Entry1.viewModel).toBe(PageViewModelModule)
		ExpectFunction(#Entry1.children).toBe(2)
		ExpectFunction(Entry1.children[1].key).toBe("a")
		local Entry1_1 = GetResult.find("entry-1", { "a" })
		ExpectFunction(Entry1_1.viewModel).toBe(Child(false))
		Callback1({ id = "a", label = "A2" })
		ExpectFunction(Entry1_1.viewModel.label(false)).toBe("A2")
		local ChangedResult = GetResult.changed(false)
		Callback2(nil)
		ExpectFunction(GetResult.changed(false)).never.toBe(ChangedResult)
		ExpectFunction((names(Entry1.children))).toEqual({ "Tile/a" })
		PageViewModelModule2()
		ExpectFunction(GetResult.roots()["entry-1"]).toBeNil()
	end)
	ItFunction("puts an parent outside any route entry under the app root", function()
		-- upvalues: Callback (upval), CreateViewModelParentModule (upval), APPVIEWMODELROOTModule (upval), SignalsModule (upval), config1 (upval), GetFunction (upval), ExpectFunction (upval)
		Callback()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = APPVIEWMODELROOTModule })
		local Child = ViewModelParentModule.createChild(config1, (SignalsModule.createSignal({ id = "x", label = "X" })))
		local GetResult = GetFunction()
		ExpectFunction(GetResult.roots()[APPVIEWMODELROOTModule].children[1].viewModel).toBe(Child(false))
		ViewModelParentModule2()
		ExpectFunction(GetResult.roots()[APPVIEWMODELROOTModule]).toBeNil()
	end)
	ItFunction("forgets a component ViewModel's records when it is disposed", function()
		-- upvalues: Callback (upval), CreateViewModelParentModule (upval), APPVIEWMODELROOTModule (upval), SignalsModule (upval), config1 (upval), ExpectFunction (upval), ViewModelTreeModule (upval)
		Callback()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = APPVIEWMODELROOTModule })
		local v1 = ViewModelParentModule.createChild(config1, (SignalsModule.createSignal({ id = "x", label = "X" })))(false)
		ExpectFunction(ViewModelTreeModule.entryStateOf(v1)).never.toBeNil()
		ViewModelParentModule2()
		ExpectFunction(ViewModelTreeModule.entryStateOf(v1)).toBeNil()
	end)
	ItFunction("forgets a page ViewModel's records when its entry is disposed", function()
		-- upvalues: Callback (upval), CreatePageFunction (upval), JsonAdapterModule (upval), CreatePageViewModelModule (upval), ExpectFunction (upval), ViewModelTreeModule (upval)
		Callback()
		local PageViewModelModule, PageViewModelModule2 = CreatePageViewModelModule({
			entryKey = "entry-2",
			resource = CreatePageFunction({
				definition = table.freeze({ name = "Games", title = "Games" }),
				adapter = JsonAdapterModule
			}),
			create = function()
				return {}
			end
		})
		ExpectFunction(ViewModelTreeModule.entryStateOf(PageViewModelModule)).never.toBeNil()
		PageViewModelModule2()
		ExpectFunction(ViewModelTreeModule.entryStateOf(PageViewModelModule)).toBeNil()
	end)
end)