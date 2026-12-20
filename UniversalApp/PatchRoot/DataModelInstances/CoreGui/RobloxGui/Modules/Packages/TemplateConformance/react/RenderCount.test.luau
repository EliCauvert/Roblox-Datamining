local Parent = script:FindFirstAncestor("TemplateConformance").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local v1 = require(Parent.Dev.AppShellDev.View.React.createRenderCounter)()
Jest.mock(Parent.Pages.Pages, function()
	-- upvalues: v1 (copy), Jest (copy), Parent (copy)
	return v1.wrapRegistry((Jest.requireActual(Parent.Pages.Pages)))
end)
local CreateAppModule = require(Parent.UniversalAppRoot.createApp)
local AppModule = require(Parent.UniversalAppRoot.View.React.App)
local CreateTransientRequestsModule = require(Parent.AppShell.createTransientRequests)
local AwaitFontsPreloadedModule = require(Parent.Dev.LayoutCoreDev.awaitFontsPreloaded)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local RouteCasesModule = require(script.Parent.Parent.RouteCases)
local FoundationModule = require(Parent.Foundation)
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local ViewCasesModule = require(script.Parent.Parent.ViewCases)
local ActFunction = ReactTestingLibraryModule.act
local _Vector2 = Vector2.new(700, 360)
local ShowDialogResults = {}
local Apps = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), Apps (copy), ShowDialogResults (copy)
	ReactTestingLibraryModule.cleanup()
	
	for _, app in Apps do
		app.destroy()
	end
	table.clear(Apps)
	table.clear(ShowDialogResults)
end)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local function mountVisited()
	-- upvalues: Callback (copy), _Vector2 (copy), CreateTransientRequestsModule (copy), RuntimeHostModule (copy), AwaitFontsPreloadedModule (copy), CreateAppModule (copy), Parent (copy), Apps (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), AppModule (copy), ActFunction (copy), RouteCasesModule (copy), ViewCasesModule (copy), WaitUntilModule (copy), v1 (copy)
	Callback({ viewport = _Vector2 }, { createTransientRequests = CreateTransientRequestsModule })
	local RuntimeHost = RuntimeHostModule.getRuntimeHost()
	AwaitFontsPreloadedModule(RuntimeHost.getDisplayStore(), RuntimeHost)
	local AppModule1 = CreateAppModule({
		registry = require(Parent.Pages.PagesRoot),
		pageStrings = require(Parent.Pages.PagesStrings)
	})
	table.insert(Apps, AppModule1)
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Root = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(_Vector2.X, _Vector2.Y) }, {
			App = TypedReactModule.createElement(AppModule, { app = AppModule1 })
		})
	}))
	ActFunction(function()
		-- upvalues: RouteCasesModule (upval), AppModule1 (copy), ViewCasesModule (upval)
		for _, cas in RouteCasesModule.cases do
			if cas.open == "switch" then
				AppModule1.shell.commands.navigate(cas.route, cas.routeParameters)
			end
		end
		for _, container in ViewCasesModule.containers do
			for _, subtab in container.subtabs do
				AppModule1.shell.commands.navigate(subtab, container.routeParameters)
			end
		end
		AppModule1.shell.commands.navigate(RouteCasesModule.initial)
	end)
	WaitUntilModule(function(): boolean
		-- upvalues: v1 (upval), RouteCasesModule (upval)
		local t = {}
		
		for _, value in v1.mounted() do
			t[value] = true
		end
		for _, cas in RouteCasesModule.cases do
			if cas.open == "switch" and not t[cas.route] then
				return false
			end
		end
		return true
	end, "every visited Screen root is mounted")
	
	return { app = AppModule1, result = RenderResult }
end

local function surfacesOf(p1)
	local t = {}
	p1.queryAllByTestId(function(Text: string, p2): boolean
		-- upvalues: t (copy)
		if string.sub(Text, 1, 8) == "Surface-" then
			local Entry = t[Text] or {}
			t[Text] = Entry
			table.insert(Entry, p2)
		end
		return false
	end, {})
	
	return t
end

local function surfaceOf(p1, Name): string
	local List = {}
	
	for _, value in p1[`Surface-{Name}`] or {} do
		table.insert(List, `{value.Visible}/{value.ZIndex}`)
	end
	return table.concat(List, ",")
end

local function snapshot(p2)
	-- upvalues: surfacesOf (copy), v1 (copy), surfaceOf (copy)
	local t = {}
	local SurfacesOfResult = surfacesOf(p2)
	
	for i, Name in v1.mounted() do
		t[i] = {
			name = Name,
			renders = v1.renders(i),
			surface = surfaceOf(SurfacesOfResult, Name)
		}
	end
	return t
end

local function redrawn(p3, p4)
	-- upvalues: snapshot (copy), ActFunction (copy)
	local SnapshotResult = snapshot(p3.result)
	ActFunction(p4)
	local SnapshotResult1 = snapshot(p3.result)
	local List = {}
	
	for i, value in SnapshotResult do
		local SnapshotResultEntry = SnapshotResult1[i]
		
		if SnapshotResultEntry and SnapshotResultEntry.surface == value.surface and SnapshotResultEntry.renders ~= value.renders then
			table.insert(List, `{value.name} ({i}) drawn {SnapshotResultEntry.renders - value.renders} more time(s)`)
		end
	end
	table.sort(List)
	
	return List
end

local t = {}

for _, container in ViewCasesModule.containers do
	t[container.screen] = true
end
local function _(p5): boolean
	-- upvalues: v1 (copy)
	for _, value in v1.mounted() do
		if value == p5 then
			return true
		end
	end
	return false
end

local function open(App, p6)
	-- upvalues: ShowDialogResults (copy), RuntimeHostModule (copy)
	if p6.open == "dialog" then
		ShowDialogResults[App] = RuntimeHostModule.getRuntimeHost().showDialog({ route = p6.route, routeParameters = p6.routeParameters })
		
		return
	else
		App.shell.commands.navigate(p6.route, p6.routeParameters)
	end
end

local _ = function(p6, p7)
	-- upvalues: ShowDialogResults (copy)
	if p7.open == "dialog" then
		ShowDialogResults[p6]()
		
		return
	else
		p6.shell.commands.goBack()
	end
end

DescribeFunction("render on navigation", function()
	-- upvalues: RouteCasesModule (copy), ItFunction (copy), mountVisited (copy), ExpectFunction (copy), redrawn (copy), open (copy), v1 (copy), t (copy), ShowDialogResults (copy), ViewCasesModule (copy), ActFunction (copy)
	for _, cas in RouteCasesModule.cases do
		ItFunction(`{cas.route} ({cas.open}): opening and closing it draws no unchanged mounted page`, function()
			-- upvalues: mountVisited (upval), ExpectFunction (upval), redrawn (upval), open (upval), cas (copy), v1 (upval), t (upval), ShowDialogResults (upval)
			local MountVisitedResult = mountVisited()
			ExpectFunction((redrawn(MountVisitedResult, function()
				-- upvalues: open (upval), MountVisitedResult (copy), cas (upval)
				open(MountVisitedResult.app, cas)
			end))).toEqual({})
			local Route = cas.route
			local Flag = false
			
			for _, value in v1.mounted() do
				if value == Route then
					Flag = true
					break
				end
			end
			if not Flag then
				Flag = t[cas.route] == true
			end
			ExpectFunction(Flag).toBe(true)
			ExpectFunction((redrawn(MountVisitedResult, function()
				-- upvalues: MountVisitedResult (copy), cas (upval), ShowDialogResults (upval)
				local App = MountVisitedResult.app
				
				if cas.open == "dialog" then
					ShowDialogResults[App]()
					
					return
				else
					App.shell.commands.goBack()
				end
			end))).toEqual({})
		end)
	end
	for _, container in ViewCasesModule.containers do
		ItFunction(`{container.screen}: switching views draws no unchanged mounted page`, function()
			-- upvalues: mountVisited (upval), ActFunction (upval), container (copy), ExpectFunction (upval), redrawn (upval), v1 (upval)
			local MountVisitedResult = mountVisited()
			ActFunction(function()
				-- upvalues: MountVisitedResult (copy), container (upval)
				MountVisitedResult.app.shell.commands.navigate(container.screen, container.routeParameters)
			end)
			local Flag = nil
			
			for i = #container.subtabs, 1, -1 do
				local Subtab = container.subtabs[i]
				ExpectFunction((redrawn(MountVisitedResult, function()
					-- upvalues: MountVisitedResult (copy), Subtab (copy), container (upval)
					MountVisitedResult.app.shell.commands.navigate(Subtab, container.routeParameters)
				end))).toEqual({})
				Flag = false
				
				for _, value in v1.mounted() do
					if value == Subtab then
						Flag = true
						break
					end
				end
				ExpectFunction(Flag).toBe(true)
			end
		end)
	end
end)