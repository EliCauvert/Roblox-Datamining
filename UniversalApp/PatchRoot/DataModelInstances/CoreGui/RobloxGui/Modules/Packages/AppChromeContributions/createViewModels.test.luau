local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local CreateViewModelsModule = require(Parent.AppChromeContributions.createViewModels)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local HeaderKeyOfModule = require(Parent.AppShell.headerKeyOf)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(JestGlobalsModule.afterEach)

local function setup()
	-- upvalues: Callback (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), CreateViewModelParentModule (copy), CreateViewModelsModule (copy), HeaderKeyOfModule (copy)
	local CallbackResult, CallbackResult2 = Callback()
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "HomeContainer" },
		containers = {
			HomeContainer = {
				initial = "Home",
				views = {
					{ route = "Home", labelKey = "Feature.Home.Label.ForYou" },
					{ route = "Games", labelKey = "Feature.Home.Label.Charts" }
				}
			}
		},
		pages = { AppLayoutsModule.page("Details") }
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
	
	return AppShellModule, CreateViewModelsModule({
		viewModelParent = ViewModelParentModule,
		shell = AppShellModule,
		activeHeaderKey = function(p1)
			-- upvalues: HeaderKeyOfModule (upval), AppShellModule (copy)
			return HeaderKeyOfModule(AppShellModule.state.contexts(p1), AppShellModule.active(p1).activePage.key)
		end,
		barVisibleOf = function()
			return function(): boolean
				return true
			end
		end,
		headerFitOf = function()
			return {
				formOf = function(): string
					return "icon"
				end
			}
		end,
		headerRatioOf = function()
			return function(): number
				return 1
			end
		end
	}), AppShellModule.active(false).context.pageStack[1].key, function()
		-- upvalues: ViewModelParentModule2 (copy), AppShellModule (copy)
		ViewModelParentModule2()
		AppShellModule.destroy()
	end
end

DescribeFunction("createViewModels", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("gives each shown bar its `search`", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local _, SetupResult2, SetupResult3, SetupResult4 = setup()
		local SetupResultResult = SetupResult2(SetupResult3)
		ExpectFunction(SetupResultResult.search(false)).toBeDefined()
		ExpectFunction(SetupResult2(SetupResult3)).toBe(SetupResultResult)
		SetupResult4()
	end)
	ItFunction("keeps the covered container's ViewModels through a push and pop; the pushed page has its own search", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup()
		local SetupResultResult = SetupResult2(SetupResult3)
		local SearchResult = SetupResultResult.search(false)
		SetupResult.navigation.navigate("Details")
		local SetupResultResult1 = SetupResult2(SetupResult.active(false).activePage.key)
		ExpectFunction(SetupResultResult1.search(false)).never.toBeNil()
		ExpectFunction(SetupResultResult1.search(false)).never.toBe(SearchResult)
		ExpectFunction(SetupResultResult.search(false)).toBe(SearchResult)
		SetupResult.navigation.goBack()
		ExpectFunction(SetupResultResult1.search(false)).toBeNil()
		ExpectFunction(SetupResultResult.search(false)).toBe(SearchResult)
		SetupResult4()
	end)
end)