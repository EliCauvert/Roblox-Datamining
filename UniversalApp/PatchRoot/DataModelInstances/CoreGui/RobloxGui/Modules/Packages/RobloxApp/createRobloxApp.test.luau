local Parent = script:FindFirstAncestor("RobloxApp").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local List = {}
local GetServiceFunction = game.GetService
Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
	-- upvalues: GetServiceFunction (copy), List (copy)
	if p1 == "HttpService" then
		local HttpService = GetServiceFunction(game, "HttpService")
		
		return (setmetatable({
			RequestInternal = function(_, p2)
				-- upvalues: List (upval)
				table.insert(List, `{p2.Method} {p2.Url}`)
				
				return {
					Start = function() end,
					Cancel = function() end
				}
			end
		}, {
			__index = function(_, p2)
				-- upvalues: HttpService (copy)
				local HttpServiceEntry = HttpService[p2]
				
				return if type(HttpServiceEntry) == "function" then function(_, ...)
					-- upvalues: HttpServiceEntry (copy), HttpService (upval)
					return HttpServiceEntry(HttpService, ...)
				end else HttpServiceEntry
			end
		}))
	elseif p1 == "MemStorageService" then
		local MemStorageService = GetServiceFunction(game, "MemStorageService")
		local Json = GetServiceFunction(game, "HttpService"):JSONEncode({
			SearchBar = true,
			Notifications = true,
			UseGridPageLayout = true,
			CanViewBuild = true,
			CanSeeChatTab2 = true,
			MomentsFeatureList = { "moments_access" }
		})
		
		return {
			GetItem = function(_, Text: string)
				-- upvalues: Json (copy), MemStorageService (copy)
				return if string.match(Text, "^GUAC:%-?%d+:app%-policy$") then Json else MemStorageService:GetItem(Text)
			end
		}
	else
		return GetServiceFunction(game, p1)
	end
end)
Jest.mock(Parent.RobloxAppHost.Flags, function()
	-- upvalues: Jest (copy), Parent (copy)
	local Copy = table.clone((Jest.requireActual(Parent.RobloxAppHost.Flags)))
	Copy.FFlagAppNavMyStatsTab3 = true
	Copy.FFlagArgoEnableMoments = true
	Copy.FFlagEnableIsChartsInSubTab = false
	
	return table.freeze(Copy)
end)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local DevPagesRootModule = require(Parent.DevPages.DevPagesRoot)
local DevPagesSubtabsModule = require(Parent.DevPages.DevPagesSubtabs)
local FlagsModule = require(Parent.RobloxAppHost.Flags)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local RobloxAppModule = require(Parent.RobloxApp.RobloxApp)
local AwaitFontsPreloadedModule = require(Parent.Dev.LayoutCoreDev.awaitFontsPreloaded)
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)

local function createRobloxApp()
	-- upvalues: RobloxAppModule (copy), Parent (copy), GetRuntimeHostFunction (copy), AwaitFontsPreloadedModule (copy), WaitUntilModule (copy)
	local RobloxApp = RobloxAppModule.createRobloxApp({
		registry = require(Parent.Pages.PagesRoot),
		pageStrings = require(Parent.Pages.PagesStrings)
	})
	local RuntimeHost = GetRuntimeHostFunction()
	AwaitFontsPreloadedModule(RuntimeHost.getDisplayStore(), RuntimeHost)
	local TheBuildThrew = assert(RobloxApp.app, "the build threw")
	WaitUntilModule(function(): boolean
		-- upvalues: TheBuildThrew (copy)
		return TheBuildThrew.shell.active(false).activePage.name ~= "Startup"
	end, "the shell leaves Startup once the fonts are loaded")
	
	return { app = TheBuildThrew, destroy = RobloxApp.destroy }
end

local function names(Shell)
	local List = {}
	
	for _, value in Shell.state.pageStack(false) do
		table.insert(List, value.name)
	end
	return List
end

local list = {
	{
		"HomeContainer",
		"CommonUI.Features.Label.Home",
		"House",
		"CommonUI.Features.Label.Home",
		{
			"userInfo",
			"search",
			"buyRobux",
			"notifications",
			"splitPane"
		},
		"robloxLogo"
	},
	{
		"Moments",
		"CommonUI.Features.Label.Moments",
		"Moments",
		"CommonUI.Features.Label.Moments",
		{},
		nil
	},
	{
		"AvatarExperienceRoot",
		"CommonUI.Features.Label.Me",
		"CirclePerson",
		"CommonUI.Features.Label.Me",
		{},
		nil
	},
	{
		"Build",
		"CommonUI.Features.NavBar.Build",
		"Nebula",
		"CommonUI.Features.NavBar.Build",
		{},
		nil
	},
	{
		"Chat",
		"CommonUI.Features.Label.Chat",
		"SpeechBubbleAlignCenter",
		"CommonUI.Features.Label.Chat",
		{},
		nil
	}
}
AfterEachFunction(function()
	-- upvalues: SetRuntimeHostFunction (copy)
	SetRuntimeHostFunction(nil)
end)
DescribeFunction("createRobloxApp", function()
	-- upvalues: ItFunction (copy), createRobloxApp (copy), GetRuntimeHostFunction (copy), ExpectFunction (copy), List (copy), list (copy), FlagsModule (copy), DevPagesRootModule (copy), DevPagesSubtabsModule (copy), CreateAppShellModule (copy), names (copy)
	ItFunction("builds the production app over its own fresh host, on the For you view of Home", function()
		-- upvalues: createRobloxApp (upval), GetRuntimeHostFunction (upval), ExpectFunction (upval)
		local RobloxApp = createRobloxApp()
		ExpectFunction(GetRuntimeHostFunction().navigation).toBe(RobloxApp.app.shell.navigation)
		ExpectFunction(RobloxApp.app.shell.active(false).activePage.name).toBe("Home")
		ExpectFunction(RobloxApp.app.shell.navigationStructure.structure(false).initial).toBe("HomeContainer")
		ExpectFunction(RobloxApp.app.chrome.headerBarOf(RobloxApp.app.chrome.activeHeaderKey(false))(false).titleKey).toBe("CommonUI.Features.Label.Home")
		RobloxApp.destroy()
	end)
	ItFunction("sends its host's requests through RequestInternal, with no fixture serving", function()
		-- upvalues: createRobloxApp (upval), List (upval), GetRuntimeHostFunction (upval), ExpectFunction (upval)
		local RobloxApp = createRobloxApp()
		table.clear(List)
		GetRuntimeHostFunction().transport.request({ method = "GET", url = "https://apis.roblox.com/probe" }, function() end)
		ExpectFunction(List).toEqual({ "GET https://apis.roblox.com/probe" })
		RobloxApp.destroy()
	end)
	ItFunction("has lua-apps' tabs in order with labels, icons, titles, actions, the flyout drawer and no More", function()
		-- upvalues: createRobloxApp (upval), list (upval), FlagsModule (upval), ExpectFunction (upval)
		local RobloxApp = createRobloxApp()
		local StructureResult = RobloxApp.app.shell.navigationStructure.structure(false)
		local List = {}
		
		for _, value in RobloxApp.app.chrome.navItems(false) do
			table.insert(List, value.route)
		end
		local List1 = {}
		
		for _, value1 in list do
			table.insert(List1, value1[1])
		end
		if FlagsModule.FFlagMeTabRightOfPartyBottomNav then
			table.insert(List1, (assert(table.remove(List1, 3), "the Avatar tab")))
		end
		for i, value2 in list do
			local BarEntry = StructureResult.bar[i]
			ExpectFunction(BarEntry.route).toBe(value2[1])
			ExpectFunction(BarEntry.labelKey).toBe(value2[2])
			ExpectFunction(BarEntry.icon).toBe(value2[3])
			local Header = assert(RobloxApp.app.shell.registry.get(BarEntry.route), "the tab's page is registered").options.header
			ExpectFunction(Header.titleKey).toBe(value2[4])
			local Ids = {}
			local Actions = Header.actions or {}
			for _, action in Actions do
				table.insert(Ids, action.id)
			end
			ExpectFunction(Ids).toEqual(value2[5])
			ExpectFunction(Header.titleWidget).toBe(value2[6])
			ExpectFunction(Header.leadingAction).toBe("navigationDrawer")
		end
		ExpectFunction(List).toEqual(List1)
		local Drawer = RobloxApp.app.shell.registry.drawer
		ExpectFunction(Drawer and Drawer.name).toBe("FlyoutSidePanel")
		
		for _, value3 in StructureResult.bar do
			ExpectFunction(value3.route).never.toBe("More")
		end
		RobloxApp.destroy()
	end)
	ItFunction("has the views For you then Charts under Home, with Home's header on both", function()
		-- upvalues: createRobloxApp (upval), ExpectFunction (upval)
		local RobloxApp = createRobloxApp()
		local Containers = RobloxApp.app.shell.navigationStructure.structure(false).containers
		local List = {}
		
		for container in Containers do
			table.insert(List, container)
		end
		table.sort(List)
		ExpectFunction(List).toEqual({ "HomeContainer", "SearchResultsContainer" })
		local HomeContainer = Containers.HomeContainer
		ExpectFunction(HomeContainer.initial).toBe("Home")
		local List1 = {}
		
		for _, subtab in HomeContainer.subtabs do
			table.insert(List1, `{subtab.route}:{subtab.labelKey}`)
		end
		ExpectFunction(List1).toEqual({
			"Home:CommonUI.Features.Label.ForYou",
			"Games:CommonUI.Features.Label.Charts"
		})
		
		for _, value in { "Home", "Games" } do
			RobloxApp.app.shell.commands.pressSubtab(value)
			ExpectFunction(RobloxApp.app.shell.active(false).activePage.name).toBe(value)
			local v1 = RobloxApp.app.chrome.headerBarOf(RobloxApp.app.chrome.activeHeaderKey(false))(false)
			ExpectFunction(v1.titleKey).toBe("CommonUI.Features.Label.Home")
			local List2 = {}
			
			for _, action in v1.actions do
				table.insert(List2, if type(action) == "table" then action.id else action)
			end
			for _, value1 in { "splitPane", "userInfo" } do
				local FoundIndex: number? = table.find(List2, value1)
				
				if FoundIndex then
					table.remove(List2, FoundIndex)
				end
			end
			ExpectFunction(List2).toEqual({ "search", "buyRobux", "notifications" })
			ExpectFunction(v1.titleWidget).toBe("robloxLogo")
		end
		RobloxApp.destroy()
	end)
	ItFunction("resolves no title widget on Moments, which shows its title text", function()
		-- upvalues: createRobloxApp (upval), ExpectFunction (upval)
		local RobloxApp = createRobloxApp()
		RobloxApp.app.shell.commands.pressTab("Moments")
		local v2 = RobloxApp.app.chrome.headerBarOf(RobloxApp.app.chrome.activeHeaderKey(false))(false)
		ExpectFunction(v2.titleKey).toBe("CommonUI.Features.Label.Moments")
		ExpectFunction(v2.titleWidget).toBeNil()
		RobloxApp.destroy()
	end)
	ItFunction("shares no host, shell or tab with another build or with the demo app's registry", function()
		-- upvalues: createRobloxApp (upval), GetRuntimeHostFunction (upval), ExpectFunction (upval), DevPagesRootModule (upval), DevPagesSubtabsModule (upval), CreateAppShellModule (upval), names (upval)
		local RobloxApp = createRobloxApp()
		local RuntimeHost = GetRuntimeHostFunction()
		local RobloxApp1 = createRobloxApp()
		ExpectFunction(GetRuntimeHostFunction()).never.toBe(RuntimeHost)
		ExpectFunction(RobloxApp1.app.shell).never.toBe(RobloxApp.app.shell)
		RobloxApp.destroy()
		local NewDevPagesRoot = DevPagesRootModule.create()
		local t = {}
		
		for _, value in RobloxApp1.app.shell.navigationStructure.structure(false).bar do
			t[value.route] = true
		end
		local NavigationStructure = DevPagesRootModule.createNavigationStructure(DevPagesSubtabsModule.noPatches)
		
		for _, value1 in NavigationStructure.bar do
			ExpectFunction(t[value1.route]).toBeNil()
		end
		ExpectFunction(NavigationStructure.initial).toBe("DemoList")
		ExpectFunction(NewDevPagesRoot.drawer and NewDevPagesRoot.drawer.name).toBe("MockNavigationDrawer")
		local AppShellModule = CreateAppShellModule({
			registry = NewDevPagesRoot,
			navigationStructure = NavigationStructure,
			display = GetRuntimeHostFunction().getDisplayStore()
		})
		AppShellModule.commands.pressTab("MockRootDetail")
		RobloxApp1.app.shell.commands.pressTab("Moments")
		ExpectFunction((names(AppShellModule))).toEqual({ "MockRootDetail" })
		ExpectFunction((names(RobloxApp1.app.shell))).toEqual({ "Moments" })
		AppShellModule.destroy()
		RobloxApp1.destroy()
	end)
end)