local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local List = nil
Jest.mock(script.Parent.reportShellError, function()
	-- upvalues: Jest (copy), List (ref)
	local RequireActualResult = Jest.requireActual(script.Parent.reportShellError)
	
	return function(p1, p2)
		-- upvalues: List (upval), RequireActualResult (copy)
		if List then
			table.insert(List, p1)
			
			return
		else
			RequireActualResult(p1, p2)
		end
	end
end)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local ValidateNavigationStructureModule = require(script.Parent.Generated.validateNavigationStructure)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local Destroys = {}
AfterEachFunction(function()
	-- upvalues: Destroys (copy), List (ref)
	for i = #Destroys, 1, -1 do
		Destroys[i]()
	end
	table.clear(Destroys)
	List = nil
end)

local function setupTree(Containers, Pages)
	-- upvalues: List (ref), Callback (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), Destroys (copy)
	local t = {}
	List = t
	local CallbackResult, CallbackResult2 = Callback(nil)
	local ShellTestStructureModuleResult = ShellTestStructureModule({ bar = { "Chat" }, containers = Containers, pages = Pages })
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	table.insert(Destroys, AppShellModule.destroy)
	
	return AppShellModule, t, CallbackResult
end

local function names(p1)
	local List = {}
	
	for _, value in p1.state.pageStack(false) do
		table.insert(List, value.name)
	end
	return List
end

DescribeFunction("a pushed container's parent chain", function()
	-- upvalues: ItFunction (copy), setupTree (copy), AppLayoutsModule (copy), ExpectFunction (copy), ValidateNavigationStructureModule (copy), names (copy)
	ItFunction("ends with its container when the container declares no parent: the page under its subtab records no root", function()
		-- upvalues: setupTree (upval), AppLayoutsModule (upval), ExpectFunction (upval)
		local SetupTreeResult = setupTree({ Loose = { views = { "LooseTab" } } }, {
			AppLayoutsModule.page("Loose"),
			AppLayoutsModule.page("LooseTab"),
			AppLayoutsModule.page("UnderLoose", { parent = "LooseTab" })
		})
		ExpectFunction(SetupTreeResult.navigationStructure.index.parentRoots.UnderLoose).toBeNil()
		ExpectFunction(SetupTreeResult.navigationStructure.index.subtabContainers).toEqual({ LooseTab = "Loose" })
	end)
	ItFunction("builds the index lplat's navigationDefaults.index builds for the same structure", function()
		-- upvalues: setupTree (upval), AppLayoutsModule (upval), ExpectFunction (upval)
		local Index = setupTree({
			Hub = { views = { "My", "Add" } },
			Solo = { views = { "Lone" } },
			Loop = { views = { "Own" } }
		}, {
			AppLayoutsModule.page("Hub", { parent = "Chat" }), AppLayoutsModule.page("My"),
			AppLayoutsModule.page("Add"),
			AppLayoutsModule.page("Friend", { parent = "My" }),
			AppLayoutsModule.page("Solo"), AppLayoutsModule.page("Lone"),
			AppLayoutsModule.page("Deep", { parent = "Lone" }),
			AppLayoutsModule.page("Loop", { parent = "Own" }),
			AppLayoutsModule.page("Own"),
			AppLayoutsModule.page("Under", { parent = "Own" })
		}).navigationStructure.index
		ExpectFunction(Index.parentRoots).toEqual({ Hub = "Chat", My = "Chat", Add = "Chat", Friend = "Chat" })
		ExpectFunction(Index.parents).toEqual({ Chat = true, My = true, Lone = true, Own = true })
		ExpectFunction(Index.subtabContainers).toEqual({ My = "Hub", Add = "Hub", Lone = "Solo", Own = "Loop" })
	end)
	ItFunction("records a parentless container's subtab with its container, whether or not a page sits under it", function()
		-- upvalues: setupTree (upval), AppLayoutsModule (upval), ExpectFunction (upval)
		ExpectFunction(setupTree({ Solo = { views = { "Lone" } } }, {
			AppLayoutsModule.page("Solo"),
			AppLayoutsModule.page("Lone"),
			AppLayoutsModule.page("Deep", { parent = "Lone" })
		}).navigationStructure.index.subtabContainers).toEqual({ Lone = "Solo" })
	end)
	ItFunction("lets the validator refuse an override that drops a parentless container and seats a page under its subtab as that subtab's container", function()
		-- upvalues: setupTree (upval), AppLayoutsModule (upval), ExpectFunction (upval), ValidateNavigationStructureModule (upval)
		local NavigationStructure = setupTree({ Solo = { views = { "Lone" } } }, {
			AppLayoutsModule.page("Solo"),
			AppLayoutsModule.page("Lone"),
			AppLayoutsModule.page("Deep", { parent = "Lone" })
		}).navigationStructure
		local StructureResult = NavigationStructure.structure(false)
		ExpectFunction(ValidateNavigationStructureModule.validate(StructureResult, NavigationStructure.index).ok).toBe(true)
		local Copy = table.clone(StructureResult.containers)
		Copy.Deep = Copy.Solo
		Copy.Solo = nil
		local Copy1 = table.clone(StructureResult)
		Copy1.containers = Copy
		local ValidateResult = ValidateNavigationStructureModule.validate(Copy1, NavigationStructure.index)
		ExpectFunction(ValidateResult.ok).toBe(false)
		ExpectFunction(table.concat(ValidateResult.problems, "\n")).toContain("Lone is no longer a subtab of Solo")
	end)
	ItFunction("reports a container whose chain runs through its own subtab and stops there", function()
		-- upvalues: setupTree (upval), AppLayoutsModule (upval), ExpectFunction (upval)
		local SetupTreeResult, SetupTreeResult2 = setupTree({ Loop = { views = { "LoopTab" } } }, {
			AppLayoutsModule.page("Loop", { parent = "LoopTab" }),
			AppLayoutsModule.page("LoopTab"),
			AppLayoutsModule.page("UnderLoop", { parent = "LoopTab" })
		})
		ExpectFunction(SetupTreeResult.navigationStructure.index.parentRoots.UnderLoop).toBeNil()
		local Count = 0
		
		for _, value in SetupTreeResult2 do
			if string.find(tostring(value), "runs through its own subtab", 1, true) then
				Count += 1
			end
		end
		ExpectFunction(Count).toBeGreaterThan(0)
	end)
	ItFunction("opens a deep link under a parentless container's subtab over the initial Screen, as a link to the subtab does", function()
		-- upvalues: setupTree (upval), AppLayoutsModule (upval), ExpectFunction (upval), names (upval)
		local SetupTreeResult, _, SetupTreeResult3 = setupTree({ Loose = { views = { "LooseTab" } } }, {
			AppLayoutsModule.page("Loose"),
			AppLayoutsModule.page("LooseTab"),
			AppLayoutsModule.page("UnderLoose", { parent = "LooseTab" })
		})
		ExpectFunction(SetupTreeResult.commands.openDeepLink({ route = "LooseTab" })).toBe(true)
		ExpectFunction((names(SetupTreeResult))).toEqual({ "Chat", "Loose" })
		ExpectFunction(SetupTreeResult.commands.openDeepLink({ route = "UnderLoose" })).toBe(true)
		ExpectFunction((names(SetupTreeResult))).toEqual({ "Chat", "Loose", "UnderLoose" })
		SetupTreeResult.commands.goBack()
		SetupTreeResult.commands.goBack()
		ExpectFunction(SetupTreeResult3.navigation.currentRoute(false)).toBe("Chat")
	end)
	ItFunction("reports a cycle through another container's subtab by the containers it runs through, and stops before the repeat", function()
		-- upvalues: setupTree (upval), AppLayoutsModule (upval), ExpectFunction (upval), names (upval)
		local SetupTreeResult, SetupTreeResult2 = setupTree({
			Alpha = { views = { "AlphaTab" } },
			Beta = { views = { "BetaTab" } }
		}, {
			AppLayoutsModule.page("Alpha", { parent = "BetaTab" }),
			AppLayoutsModule.page("AlphaTab"),
			AppLayoutsModule.page("Beta", { parent = "AlphaTab" }),
			AppLayoutsModule.page("BetaTab"),
			AppLayoutsModule.page("UnderAlpha", { parent = "AlphaTab" })
		})
		ExpectFunction(SetupTreeResult.navigationStructure.index.parentRoots.UnderAlpha).toBeNil()
		ExpectFunction(SetupTreeResult.commands.openDeepLink({ route = "UnderAlpha" })).toBe(true)
		ExpectFunction((names(SetupTreeResult))).toEqual({ "Chat", "Beta", "Alpha", "UnderAlpha" })
		local Count = 0
		
		for _, value in SetupTreeResult2 do
			local Text = tostring(value)
			
			if string.find(Text, "run through each other's subtabs", 1, true) then
				Count += 1
				ExpectFunction(string.find(Text, "Alpha -> Beta -> Alpha", 1, true) ~= nil or string.find(Text, "Beta -> Alpha -> Beta", 1, true) ~= nil).toBe(true)
			end
			ExpectFunction(string.find(Text, "its own subtab", 1, true) == nil).toBe(true)
		end
		ExpectFunction(Count).toBeGreaterThan(0)
	end)
	ItFunction("reports a loop once, naming only the containers in it, a self-loop behind another container as its own", function()
		-- upvalues: setupTree (upval), AppLayoutsModule (upval), ExpectFunction (upval)
		local SetupTreeResult, SetupTreeResult2 = setupTree({
			Alpha = { views = { "AlphaTab" } },
			Beta = { views = { "BetaTab" } },
			Gamma = { views = { "GammaTab" } },
			Delta = { views = { "DeltaTab" } }
		}, {
			AppLayoutsModule.page("Alpha", { parent = "BetaTab" }),
			AppLayoutsModule.page("AlphaTab"),
			AppLayoutsModule.page("Beta", { parent = "AlphaTab" }),
			AppLayoutsModule.page("BetaTab"),
			AppLayoutsModule.page("UnderAlpha", { parent = "AlphaTab" }),
			AppLayoutsModule.page("UnderBeta", { parent = "BetaTab" }),
			AppLayoutsModule.page("Gamma", { parent = "DeltaTab" }),
			AppLayoutsModule.page("GammaTab"),
			AppLayoutsModule.page("Delta", { parent = "DeltaTab" }),
			AppLayoutsModule.page("DeltaTab"),
			AppLayoutsModule.page("UnderGamma", { parent = "GammaTab" })
		})
		ExpectFunction(SetupTreeResult.navigationStructure.index.parentRoots.UnderGamma).toBeNil()
		local List = {}
		local t = {}
		
		for _, value in SetupTreeResult2 do
			local Text = tostring(value)
			
			if t[Text] == nil then
				table.insert(List, Text)
			end
			t[Text] = (t[Text] or 0) + 1
		end
		for _, value1 in t do
			ExpectFunction(value1).toBe(2)
		end
		table.sort(List)
		ExpectFunction(List).toEqual({
			"Delta's parent chain runs through its own subtab; a page under it records no tree root",
			"the parent chains of Alpha -> Beta -> Alpha run through each other's subtabs; a page under them records no tree root"
		})
	end)
end)