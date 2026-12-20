local Parent = script:FindFirstAncestor("AppShell").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Tbl = {}
Jest.mock(script.Parent.reportShellError, function()
	-- upvalues: Tbl (copy)
	return function(p1)
		-- upvalues: Tbl (upval)
		table.insert(Tbl, p1)
	end
end)
local AppLayoutsModule = require(script.Parent.AppLayouts)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateTransientRequestsModule = require(script.Parent.createTransientRequests)
local TransientRequestsOfModule = require(script.Parent.transientRequestsOf)
local Callback = FakeRuntimeHostsModule(AfterEach)

local function presentNoCompanion()
	return function() end
end

local function setup(Enabled)
	-- upvalues: Tbl (copy), CreateTransientRequestsModule (copy), Callback (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy)
	table.clear(Tbl)
	local TransientRequestsModule = CreateTransientRequestsModule(Callback())
	local List = {}
	
	if Enabled ~= false then
		local ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = { "Home" },
			transients = {
				AppLayoutsModule.transient("Ask", { dialog = {} }),
				AppLayoutsModule.transient("Agreement", { isDismissible = false, dialog = {} }),
				AppLayoutsModule.transient("Pinned", { isAppWide = true, dialog = {} }),
				AppLayoutsModule.transient("LocalGate", { isDismissible = false, isAppWide = false, dialog = {} }),
				AppLayoutsModule.transient("Share", { sheet = {} }),
				AppLayoutsModule.transient("Wide", { isAppWide = true, sheet = {} }),
				AppLayoutsModule.transient("Call", { isAppWide = true, companion = {} }),
				AppLayoutsModule.transient("SecondCall", { isAppWide = true, companion = {} }),
				AppLayoutsModule.transient("LocalCall", { companion = {} })
			}
		})
		TransientRequestsModule.bindShell({
			registry = ShellTestStructureModuleResult.registry,
			closeWindow = function() end,
			navigationStructure = ShellTestStructureModuleResult.store,
			presentInContext = function(p1, RouteParameters)
				-- upvalues: List (copy)
				local config = {
					isClosed = false,
					route = p1.name,
					routeParameters = RouteParameters
				}
				table.insert(List, config)
				
				return function()
					-- upvalues: config (copy)
					config.isClosed = true
				end
			end,
			presentCompanion = function(p1, RouteParameters)
				-- upvalues: List (copy)
				local config = {
					isClosed = false,
					route = p1.name,
					routeParameters = RouteParameters
				}
				table.insert(List, config)
				
				return function()
					-- upvalues: config (copy)
					config.isClosed = true
				end
			end
		})
	end
	return TransientRequestsModule, List
end

local function dialog(Title, IsDismissible, IsAppWide)
	return {
		body = "",
		title = Title,
		actions = {
			{
				text = "ok",
				onActivated = function() end
			}
		},
		onDismiss = function() end,
		isDismissible = IsDismissible,
		isAppWide = IsAppWide
	}
end

local function dialogOf(p1)
	for _, value in p1.appLayer(false) do
		if value.element == "dialog" then
			return if value.route.name == "DataDialog" then value.routeParameters.title else value.route.name
		end
	end
	return nil
end

local function _(p2)
	for _, value in p2.appLayer(false) do
		if value.element == "sheet" then
			return value.route.name
		end
	end
	return nil
end

local _ = function(p3)
	local CurrentSnackbarResult = p3.currentSnackbar(false)
	
	return if CurrentSnackbarResult then CurrentSnackbarResult.title else nil
end

DescribeFunction("a page route as a Sheet or a Dialog", function()
	-- upvalues: Tbl (copy), CreateTransientRequestsModule (copy), Callback (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), presentNoCompanion (copy), ItFunction (copy), ExpectFunction (copy)
	local function loadGames()
		return {}
	end
	
	local function bindPages()
		-- upvalues: Tbl (upval), CreateTransientRequestsModule (upval), Callback (upval), ShellTestStructureModule (upval), AppLayoutsModule (upval), loadGames (copy), presentNoCompanion (upval)
		table.clear(Tbl)
		local TransientRequestsModule = CreateTransientRequestsModule(Callback())
		local List = {}
		local ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = { "Home" },
			pages = {
				AppLayoutsModule.page("Games", { header = { titleKey = "Games.Title", actions = {} } }, loadGames),
				AppLayoutsModule.page("Profile", {
					parameters = { userId = { type = "number", isRequired = true } }
				}, loadGames)
			},
			roles = {
				Games = { region = "content" },
				Profile = { region = "content" }
			}
		})
		TransientRequestsModule.bindShell({
			registry = ShellTestStructureModuleResult.registry,
			closeWindow = function() end,
			navigationStructure = ShellTestStructureModuleResult.store,
			presentCompanion = presentNoCompanion,
			presentInContext = function(p3)
				-- upvalues: List (copy)
				table.insert(List, p3)
				
				return function() end
			end
		})
		
		return TransientRequestsModule, List
	end
	
	ItFunction("presents the page in the call's element with Foundation's defaults, dismissible", function()
		-- upvalues: bindPages (copy), ExpectFunction (upval), loadGames (copy), Tbl (upval)
		local BindPagesResult = bindPages()
		BindPagesResult.showSheet("Games", nil, { isAppWide = true })
		BindPagesResult.showDialog({ route = "Games", isAppWide = true })
		local AppLayerResultEntry = BindPagesResult.appLayer(false)[1]
		local AppLayerResultEntry1 = BindPagesResult.appLayer(false)[2]
		ExpectFunction({
			AppLayerResultEntry.element,
			AppLayerResultEntry1.element
		}).toEqual({ "sheet", "dialog" })
		
		for _, value in { AppLayerResultEntry, AppLayerResultEntry1 } do
			ExpectFunction(value.route.kind).toBe("transient")
			ExpectFunction(value.route.name).toBe("Games")
			ExpectFunction(value.route.load).toBe(loadGames)
			ExpectFunction(value.route.options.header).toEqual({ titleKey = "Games.Title" })
			ExpectFunction(value.route.options.sheet).toBeNil()
			ExpectFunction(value.route.options.promotesTo).toBeNil()
			ExpectFunction(value.isDismissible).toBe(true)
		end
		BindPagesResult.closeByUser(AppLayerResultEntry1)
		BindPagesResult.closeByUser(AppLayerResultEntry)
		ExpectFunction(#BindPagesResult.appLayer(false)).toBe(0)
		ExpectFunction(Tbl).toEqual({})
	end)
	ItFunction("is page-owned unless the call is appWide, and rejects an unknown route", function()
		-- upvalues: bindPages (copy), ExpectFunction (upval), Tbl (upval)
		local BindPagesResult, BindPagesResult2 = bindPages()
		BindPagesResult.showSheet("Games")
		BindPagesResult.showDialog({ route = "Games" })
		ExpectFunction(#BindPagesResult2).toBe(2)
		ExpectFunction({ BindPagesResult2[1].element, BindPagesResult2[2].element }).toEqual({ "sheet", "dialog" })
		BindPagesResult.showSheet("Unknown")
		ExpectFunction(#BindPagesResult2).toBe(2)
		ExpectFunction(#Tbl).toBe(1)
	end)
	ItFunction("checks the route's declared parameters as navigate does: a bad call is logged and not shown, never thrown", function()
		-- upvalues: bindPages (copy), ExpectFunction (upval), Tbl (upval)
		local BindPagesResult, BindPagesResult2 = bindPages()
		BindPagesResult.showSheet("Profile", { userId = "x" })
		BindPagesResult.showDialog({ route = "Profile" })
		ExpectFunction(#BindPagesResult2).toBe(0)
		ExpectFunction(#Tbl).toBe(2)
		BindPagesResult.showSheet("Profile", { userId = 7 })
		ExpectFunction(#BindPagesResult2).toBe(1)
		ExpectFunction(#Tbl).toBe(2)
	end)
end)
DescribeFunction("close reasons", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), CreateTransientRequestsModule (copy), Callback (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), presentNoCompanion (copy)
	ItFunction("tells an app-layer request why it went: owner, user, deep link (open or waiting)", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local List = {}
		
		local function _(p3)
			-- upvalues: List (copy)
			return function(p4)
				-- upvalues: List (upval), p3 (copy)
				table.insert(List, `{p3}:{p4}`)
			end
		end
		
		local v1 = "owned"
		SetupResult.showDialog({
			route = "Pinned",
			onDismissed = function(p3)
				-- upvalues: List (copy), v1 (copy)
				table.insert(List, `{v1}:{p3}`)
			end
		})()
		local v2 = "user"
		SetupResult.showDialog({
			route = "Pinned",
			onDismissed = function(p3)
				-- upvalues: List (copy), v2 (copy)
				table.insert(List, `{v2}:{p3}`)
			end
		})
		SetupResult.closeByUser(SetupResult.appLayer(false)[1])
		local v3 = "open"
		SetupResult.showDialog({
			route = "Pinned",
			onDismissed = function(p3)
				-- upvalues: List (copy), v3 (copy)
				table.insert(List, `{v3}:{p3}`)
			end
		})
		local v4 = "waiting"
		SetupResult.showSheet("Wide", nil, {
			onDismissed = function(p3)
				-- upvalues: List (copy), v4 (copy)
				table.insert(List, `{v4}:{p3}`)
			end
		})
		SetupResult.closeAppNonGates()
		ExpectFunction(List).toEqual({
			"owned:owner",
			"user:user",
			"open:deepLink",
			"waiting:deepLink"
		})
	end)
	ItFunction("passes a page-owned request's onDismissed to the bound shell", function()
		-- upvalues: CreateTransientRequestsModule (upval), Callback (upval), ShellTestStructureModule (upval), AppLayoutsModule (upval), presentNoCompanion (upval), ExpectFunction (upval)
		local v1 = nil
		local TransientRequestsModule = CreateTransientRequestsModule(Callback())
		local ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = { "Home" },
			transients = { AppLayoutsModule.transient("Ask", { dialog = {} }) }
		})
		TransientRequestsModule.bindShell({
			registry = ShellTestStructureModuleResult.registry,
			closeWindow = function() end,
			navigationStructure = ShellTestStructureModuleResult.store,
			presentCompanion = presentNoCompanion,
			presentInContext = function(_, _, p3)
				-- upvalues: v1 (ref)
				v1 = p3
				
				return function() end
			end
		})
		
		local function onDismissed() end
		
		TransientRequestsModule.showDialog({ route = "Ask", onDismissed = onDismissed })
		ExpectFunction(v1).toBe(onDismissed)
	end)
end)
DescribeFunction("Snackbars", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("shows the first request and queues the rest first in first out", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		ExpectFunction(SetupResult.currentSnackbar(false)).toBeNil()
		SetupResult.showSnackbar({ title = "a" })
		SetupResult.showSnackbar({ title = "b" })
		SetupResult.showSnackbar({ title = "c" })
		local CurrentSnackbarResult = SetupResult.currentSnackbar(false)
		ExpectFunction(if CurrentSnackbarResult then CurrentSnackbarResult.title else nil).toBe("a")
		SetupResult.removeCurrentSnackbar()
		local CurrentSnackbarResult1 = SetupResult.currentSnackbar(false)
		ExpectFunction(if CurrentSnackbarResult1 then CurrentSnackbarResult1.title else nil).toBe("b")
		SetupResult.removeCurrentSnackbar()
		local CurrentSnackbarResult2 = SetupResult.currentSnackbar(false)
		ExpectFunction(if CurrentSnackbarResult2 then CurrentSnackbarResult2.title else nil).toBe("c")
		SetupResult.removeCurrentSnackbar()
		ExpectFunction(SetupResult.currentSnackbar(false)).toBeNil()
		SetupResult.removeCurrentSnackbar()
		ExpectFunction(SetupResult.currentSnackbar(false)).toBeNil()
	end)
	ItFunction("carries shouldShowCloseAffordance to the current Snackbar", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.showSnackbar({ title = "a", shouldShowCloseAffordance = true })
		ExpectFunction(SetupResult.currentSnackbar(false).shouldShowCloseAffordance).toBe(true)
	end)
	ItFunction("drops a request equal to the current one", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.showSnackbar({ title = "a", icon = "i", shouldDismissOnNavigate = true })
		SetupResult.showSnackbar({ title = "a", icon = "i", shouldDismissOnNavigate = true })
		SetupResult.removeCurrentSnackbar()
		ExpectFunction(SetupResult.currentSnackbar(false)).toBeNil()
	end)
	ItFunction("drops a request equal to a queued one", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.showSnackbar({ title = "a" })
		SetupResult.showSnackbar({ title = "b", icon = "i" })
		SetupResult.showSnackbar({ title = "b", icon = "i" })
		SetupResult.removeCurrentSnackbar()
		local CurrentSnackbarResult = SetupResult.currentSnackbar(false)
		ExpectFunction(if CurrentSnackbarResult then CurrentSnackbarResult.title else nil).toBe("b")
		SetupResult.removeCurrentSnackbar()
		ExpectFunction(SetupResult.currentSnackbar(false)).toBeNil()
	end)
	ItFunction("keeps requests that differ in any compared field", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.showSnackbar({ title = "a" })
		SetupResult.showSnackbar({ title = "b" })
		SetupResult.showSnackbar({ title = "a", icon = "i" })
		SetupResult.showSnackbar({ title = "a", shouldDismissOnNavigate = true })
		SetupResult.showSnackbar({ title = "a", isLocalized = true })
		local Count = 1
		SetupResult.removeCurrentSnackbar()
		while SetupResult.currentSnackbar(false) ~= nil do
			Count += 1
			SetupResult.removeCurrentSnackbar()
		end
		ExpectFunction(Count).toBe(5)
	end)
	ItFunction("ignores fields outside the comparison when deduping", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.showSnackbar({ title = "a" })
		SetupResult.showSnackbar({ title = "a", shouldSlideIn = true, dismissAfterSec = 5 })
		SetupResult.removeCurrentSnackbar()
		ExpectFunction(SetupResult.currentSnackbar(false)).toBeNil()
	end)
	ItFunction("shows an equal request again once the current one is removed", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.showSnackbar({ title = "a" })
		local CurrentSnackbarResult = SetupResult.currentSnackbar(false)
		SetupResult.removeCurrentSnackbar()
		SetupResult.showSnackbar({ title = "a" })
		local CurrentSnackbarResult1 = SetupResult.currentSnackbar(false)
		ExpectFunction(CurrentSnackbarResult1).never.toBeNil()
		ExpectFunction(CurrentSnackbarResult1).never.toBe(CurrentSnackbarResult)
		ExpectFunction(CurrentSnackbarResult1.sequenceNumber).toBeGreaterThan(CurrentSnackbarResult.sequenceNumber)
	end)
	ItFunction("counts every show call in sequenceNumber, dropped duplicates included", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.showSnackbar({ title = "a" })
		SetupResult.showSnackbar({ title = "a" })
		SetupResult.showSnackbar({ title = "a" })
		SetupResult.showSnackbar({ title = "b" })
		ExpectFunction(SetupResult.currentSnackbar(false).sequenceNumber).toBe(0)
		SetupResult.removeCurrentSnackbar()
		ExpectFunction(SetupResult.currentSnackbar(false).sequenceNumber).toBe(3)
	end)
	ItFunction("keeps the caller's fields on the current Snackbar", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local config = {
			title = "a",
			icon = "i",
			shouldDismissOnNavigate = true,
			shouldSlideIn = true
		}
		SetupResult.showSnackbar(config)
		local CurrentSnackbarResult = SetupResult.currentSnackbar(false)
		ExpectFunction(CurrentSnackbarResult.title).toBe("a")
		ExpectFunction(CurrentSnackbarResult.icon).toBe("i")
		ExpectFunction(CurrentSnackbarResult.shouldDismissOnNavigate).toBe(true)
		ExpectFunction(CurrentSnackbarResult.shouldSlideIn).toBe(true)
		ExpectFunction(config.sequenceNumber).toBeNil()
	end)
end)
DescribeFunction("resolveLayer", function()
	-- upvalues: ItFunction (copy), setup (copy), dialog (copy), ExpectFunction (copy), dialogOf (copy), Tbl (copy), CreateTransientRequestsModule (copy), Callback (copy)
	ItFunction("puts a dismissible Dialog or Sheet in the page's layer by default", function()
		-- upvalues: setup (upval), dialog (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.showDialog((dialog("a")))
		SetupResult.showDialog({ route = "Ask", routeParameters = { id = 1 } })
		SetupResult.showSheet("Share", { id = 2 })
		ExpectFunction(SetupResult.appLayer(false)).toEqual({})
		ExpectFunction(#SetupResult2).toBe(3)
		ExpectFunction(SetupResult2[1].route).toBe("DataDialog")
		ExpectFunction(SetupResult2[1].routeParameters.title).toBe("a")
		ExpectFunction(SetupResult2[2].routeParameters).toEqual({ id = 1 })
		ExpectFunction(SetupResult2[3].route).toBe("Share")
	end)
	ItFunction("puts a gate in the app layer when nothing sets appWide", function()
		-- upvalues: setup (upval), dialog (upval), ExpectFunction (upval), dialogOf (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.showDialog((dialog("gate", false)))
		ExpectFunction((dialogOf(SetupResult))).toBe("gate")
		SetupResult.showDialog({ route = "Agreement" })
		ExpectFunction((dialogOf(SetupResult))).toBe("gate")
		ExpectFunction(#SetupResult2).toBe(0)
	end)
	ItFunction("follows an explicit appWide either way, a gate's too", function()
		-- upvalues: setup (upval), ExpectFunction (upval), dialog (upval), dialogOf (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.showSheet("Share", nil, { isAppWide = true })
		local Name = nil
		
		for _, value in SetupResult.appLayer(false) do
			if value.element == "sheet" then
				Name = value.route.name
				break
			end
		end
		ExpectFunction(Name).toBe("Share")
		SetupResult.showDialog((dialog("wide", nil, true)))
		ExpectFunction((dialogOf(SetupResult))).toBe("wide")
		SetupResult.showDialog((dialog("local gate", false, false)))
		ExpectFunction(#SetupResult2).toBe(1)
	end)
	ItFunction("shows a Snackbar app-wide with no shell bound", function()
		-- upvalues: Tbl (upval), CreateTransientRequestsModule (upval), Callback (upval), ExpectFunction (upval)
		table.clear(Tbl)
		local TransientRequestsModule = CreateTransientRequestsModule(Callback())
		TransientRequestsModule.showSnackbar({ title = "a" })
		ExpectFunction(TransientRequestsModule.currentSnackbar(false).title).toBe("a")
	end)
end)
DescribeFunction("option merge", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), dialogOf (copy)
	ItFunction("uses the route's declared appWide when the call sets none", function()
		-- upvalues: setup (upval), ExpectFunction (upval), dialogOf (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.showSheet("Wide")
		SetupResult.showDialog({ route = "Pinned" })
		ExpectFunction((dialogOf(SetupResult))).toBe("Pinned")
		local Name = nil
		
		for _, value in SetupResult.appLayer(false) do
			if value.element == "sheet" then
				Name = value.route.name
				break
			end
		end
		ExpectFunction(Name).toBe("Wide")
		SetupResult.showDialog({ route = "LocalGate" })
		ExpectFunction(#SetupResult2).toBe(1)
		ExpectFunction(SetupResult2[1].route).toBe("LocalGate")
	end)
	ItFunction("lets the call's appWide win over the route's both ways", function()
		-- upvalues: setup (upval), ExpectFunction (upval), dialogOf (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.showDialog({ route = "Pinned", isAppWide = false })
		SetupResult.showSheet("Wide", nil, { isAppWide = false })
		ExpectFunction(SetupResult.appLayer(false)).toEqual({})
		ExpectFunction(#SetupResult2).toBe(2)
		SetupResult.showDialog({ route = "LocalGate", isAppWide = true })
		ExpectFunction((dialogOf(SetupResult))).toBe("LocalGate")
	end)
end)
DescribeFunction("cost", function()
	-- upvalues: ItFunction (copy), setup (copy), SignalsModule (copy), CountNodesModule (copy), dialog (copy), ExpectFunction (copy)
	ItFunction("SHOULD create at most lua-apps' 2 effects per request and publish at most its 1 list per close", function()
		-- upvalues: setup (upval), SignalsModule (upval), CountNodesModule (upval), dialog (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local AppLayerResults = {}
		local Effect: () -> () = SignalsModule.createEffect(function(p3)
			-- upvalues: AppLayerResults (copy), SetupResult (copy)
			table.insert(AppLayerResults, SetupResult.appLayer(p3))
		end)
		local ShowDialogResult: () -> () = nil
		ExpectFunction(CountNodesModule(function()
			-- upvalues: ShowDialogResult (ref), SetupResult (copy), dialog (upval)
			ShowDialogResult = SetupResult.showDialog((dialog("a", nil, true)))
		end).effects).toBeLessThanOrEqual(2)
		local CountAppLayerResults = #AppLayerResults
		ShowDialogResult()
		ExpectFunction(#AppLayerResults - CountAppLayerResults).toBeLessThanOrEqual(1)
		Effect()
	end)
	ItFunction("SHOULD give every show call without parameters the same frozen empty parameters", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.showSheet("Wide", nil, { isAppWide = true })
		local RouteParameters = SetupResult.appLayer(false)[1].routeParameters
		SetupResult.showSheet("Wide", nil, { isAppWide = true })
		ExpectFunction(RouteParameters).toBe(SetupResult.appLayer(false)[1].routeParameters)
		ExpectFunction(table.isfrozen(RouteParameters)).toBe(true)
	end)
end)
DescribeFunction("app layer", function()
	-- upvalues: ItFunction (copy), setup (copy), dialog (copy), ExpectFunction (copy), dialogOf (copy), Tbl (copy), CreateTransientRequestsModule (copy), Callback (copy), TransientRequestsOfModule (copy)
	ItFunction("draws a Dialog over the open Sheet (NAV-041)", function()
		-- upvalues: setup (upval), dialog (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.showSheet("Share", nil, { isAppWide = true })
		SetupResult.showDialog((dialog("a", nil, true)))
		local AppLayerResult = SetupResult.appLayer(false)
		ExpectFunction(AppLayerResult[1].element).toBe("sheet")
		ExpectFunction(AppLayerResult[2].element).toBe("dialog")
		SetupResult.closeAppNonGates()
		ExpectFunction(SetupResult.appLayer(false)).toEqual({})
	end)
	ItFunction("shows a second Dialog only once the first resolves (Dialog -> Dialog, NAV-040)", function()
		-- upvalues: setup (upval), dialog (upval), ExpectFunction (upval), dialogOf (upval)
		local SetupResult = setup()
		local ShowDialogResult: () -> () = SetupResult.showDialog((dialog("a", nil, true)))
		SetupResult.showDialog({ route = "Pinned" })
		ExpectFunction((dialogOf(SetupResult))).toBe("a")
		ExpectFunction(#SetupResult.appLayer(false)).toBe(1)
		ShowDialogResult()
		ExpectFunction((dialogOf(SetupResult))).toBe("Pinned")
	end)
	ItFunction("shows a Sheet only once the open Dialog resolves (Dialog -> Sheet, NAV-040)", function()
		-- upvalues: setup (upval), dialog (upval), ExpectFunction (upval), dialogOf (upval)
		local SetupResult = setup()
		SetupResult.showDialog((dialog("a", nil, true)))
		SetupResult.showSheet("Wide")
		local Name = nil
		
		for _, value in SetupResult.appLayer(false) do
			if value.element == "sheet" then
				Name = value.route.name
				break
			end
		end
		ExpectFunction(Name).toBeNil()
		SetupResult.closeByUser(SetupResult.appLayer(false)[1])
		ExpectFunction((dialogOf(SetupResult))).toBeNil()
		local Name1 = nil
		
		for _, value1 in SetupResult.appLayer(false) do
			if value1.element == "sheet" then
				Name1 = value1.route.name
				break
			end
		end
		ExpectFunction(Name1).toBe("Wide")
	end)
	ItFunction("shows a second Sheet only once the first resolves (Sheet -> Sheet, NAV-040)", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.showSheet("Wide")
		SetupResult.showSheet("Share", nil, { isAppWide = true })
		local Name = nil
		
		for _, value in SetupResult.appLayer(false) do
			if value.element == "sheet" then
				Name = value.route.name
				break
			end
		end
		ExpectFunction(Name).toBe("Wide")
		SetupResult.closeByUser(SetupResult.appLayer(false)[1])
		local Name1 = nil
		
		for _, value1 in SetupResult.appLayer(false) do
			if value1.element == "sheet" then
				Name1 = value1.route.name
				break
			end
		end
		ExpectFunction(Name1).toBe("Share")
	end)
	ItFunction("drains the queue in order, each entry shown as soon as the ones before it allow", function()
		-- upvalues: setup (upval), dialog (upval), ExpectFunction (upval), dialogOf (upval)
		local SetupResult = setup()
		SetupResult.showSheet("Wide")
		SetupResult.showSheet("Share", nil, { isAppWide = true })
		SetupResult.showDialog((dialog("a", nil, true)))
		SetupResult.showDialog({ route = "Pinned" })
		local Name = nil
		
		for _, value in SetupResult.appLayer(false) do
			if value.element == "sheet" then
				Name = value.route.name
				break
			end
		end
		ExpectFunction(Name).toBe("Wide")
		ExpectFunction((dialogOf(SetupResult))).toBeNil()
		SetupResult.closeByUser(SetupResult.appLayer(false)[1])
		local Name1 = nil
		
		for _, value1 in SetupResult.appLayer(false) do
			if value1.element == "sheet" then
				Name1 = value1.route.name
				break
			end
		end
		ExpectFunction(Name1).toBe("Share")
		ExpectFunction((dialogOf(SetupResult))).toBe("a")
		SetupResult.closeByUser(SetupResult.appLayer(false)[2])
		local Name2 = nil
		
		for _, value2 in SetupResult.appLayer(false) do
			if value2.element == "sheet" then
				Name2 = value2.route.name
				break
			end
		end
		ExpectFunction(Name2).toBe("Share")
		ExpectFunction((dialogOf(SetupResult))).toBe("Pinned")
	end)
	ItFunction("queues Dialogs behind a gate first in first out, each shown when the one before closes", function()
		-- upvalues: setup (upval), dialog (upval), ExpectFunction (upval), dialogOf (upval)
		local SetupResult = setup()
		local ShowDialogResult: () -> () = SetupResult.showDialog((dialog("gate", false)))
		SetupResult.showDialog((dialog("a", nil, true)))
		SetupResult.showDialog({
			route = "Ask",
			isAppWide = true,
			routeParameters = { id = 1 }
		})
		SetupResult.showSheet("Share", nil, { isAppWide = true })
		ExpectFunction((dialogOf(SetupResult))).toBe("gate")
		local Name = nil
		
		for _, value in SetupResult.appLayer(false) do
			if value.element == "sheet" then
				Name = value.route.name
				break
			end
		end
		ExpectFunction(Name).toBeNil()
		ShowDialogResult()
		ExpectFunction((dialogOf(SetupResult))).toBe("a")
		SetupResult.closeByUser(SetupResult.appLayer(false)[1])
		ExpectFunction((dialogOf(SetupResult))).toBe("Ask")
		local AppLayerResultEntry = SetupResult.appLayer(false)[1]
		ExpectFunction(AppLayerResultEntry.routeParameters).toEqual({ id = 1 })
		AppLayerResultEntry.close()
		ExpectFunction((dialogOf(SetupResult))).toBeNil()
		local Name1 = nil
		
		for _, value1 in SetupResult.appLayer(false) do
			if value1.element == "sheet" then
				Name1 = value1.route.name
				break
			end
		end
		ExpectFunction(Name1).toBe("Share")
	end)
	ItFunction("queues a gate behind an open Dialog and shows it once that one resolves", function()
		-- upvalues: setup (upval), dialog (upval), ExpectFunction (upval), dialogOf (upval)
		local SetupResult = setup()
		SetupResult.showDialog((dialog("a", nil, true)))
		SetupResult.showDialog((dialog("gate", false)))
		ExpectFunction((dialogOf(SetupResult))).toBe("a")
		SetupResult.closeByUser(SetupResult.appLayer(false)[1])
		ExpectFunction((dialogOf(SetupResult))).toBe("gate")
	end)
	ItFunction("refuses the user's close for a gate and always takes the owner's", function()
		-- upvalues: setup (upval), dialog (upval), ExpectFunction (upval), dialogOf (upval)
		local SetupResult = setup()
		local ShowDialogResult: () -> () = SetupResult.showDialog((dialog("gate", false)))
		SetupResult.closeByUser(SetupResult.appLayer(false)[1])
		ExpectFunction((dialogOf(SetupResult))).toBe("gate")
		ShowDialogResult()
		ExpectFunction((dialogOf(SetupResult))).toBeNil()
		SetupResult.showDialog({ route = "Agreement" })
		local AppLayerResultEntry = SetupResult.appLayer(false)[1]
		ExpectFunction(AppLayerResultEntry.isDismissible).toBe(false)
		SetupResult.closeByUser(AppLayerResultEntry)
		ExpectFunction((dialogOf(SetupResult))).toBe("Agreement")
		AppLayerResultEntry.close()
		ExpectFunction((dialogOf(SetupResult))).toBeNil()
	end)
	ItFunction("gives a deep link's close to every entry but a gate, open or waiting", function()
		-- upvalues: setup (upval), dialog (upval), ExpectFunction (upval), dialogOf (upval)
		local SetupResult = setup()
		SetupResult.showSheet("Share", nil, { isAppWide = true })
		SetupResult.showDialog((dialog("a", nil, true)))
		SetupResult.closeAppNonGates()
		ExpectFunction(SetupResult.appLayer(false)).toEqual({})
		SetupResult.showSheet("Share", nil, { isAppWide = true })
		SetupResult.showDialog((dialog("gate", false)))
		SetupResult.showDialog((dialog("waiting", nil, true)))
		SetupResult.showDialog((dialog("second gate", false)))
		SetupResult.closeAppNonGates()
		local Name = nil
		
		for _, value in SetupResult.appLayer(false) do
			if value.element == "sheet" then
				Name = value.route.name
				break
			end
		end
		ExpectFunction(Name).toBeNil()
		ExpectFunction((dialogOf(SetupResult))).toBe("gate")
		SetupResult.appLayer(false)[1].close()
		ExpectFunction((dialogOf(SetupResult))).toBe("second gate")
		SetupResult.appLayer(false)[1].close()
		ExpectFunction(SetupResult.appLayer(false)).toEqual({})
	end)
	ItFunction("ignores the close of a closed request and drops a waiting one on its close", function()
		-- upvalues: setup (upval), dialog (upval), ExpectFunction (upval), dialogOf (upval)
		local SetupResult = setup()
		local ShowDialogResult: () -> () = SetupResult.showDialog((dialog("a", nil, true)))
		local ShowDialogResult1: () -> () = SetupResult.showDialog((dialog("b", nil, true)))
		ShowDialogResult()
		ExpectFunction((dialogOf(SetupResult))).toBe("b")
		ShowDialogResult()
		ExpectFunction((dialogOf(SetupResult))).toBe("b")
		ShowDialogResult1()
		ExpectFunction((dialogOf(SetupResult))).toBeNil()
		local Share: () -> () = SetupResult.showSheet("Share", nil, { isAppWide = true })
		Share()
		SetupResult.showSheet("Wide")
		Share()
		local Name = nil
		
		for _, value in SetupResult.appLayer(false) do
			if value.element == "sheet" then
				Name = value.route.name
				break
			end
		end
		ExpectFunction(Name).toBe("Wide")
		local ShowDialogResult2: () -> () = SetupResult.showDialog((dialog("gate", false)))
		SetupResult.showDialog((dialog("waiting", nil, true)))()
		ShowDialogResult2()
		ExpectFunction((dialogOf(SetupResult))).toBeNil()
	end)
	ItFunction("hands a page-owned request's close to the shell", function()
		-- upvalues: setup (upval), dialog (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		local ShowDialogResult: () -> () = SetupResult.showDialog((dialog("a")))
		ExpectFunction(SetupResult2[1].isClosed).toBe(false)
		ShowDialogResult()
		ExpectFunction(SetupResult2[1].isClosed).toBe(true)
	end)
	ItFunction("reports a route of the wrong element or unknown, and a request with no shell, and shows nothing", function()
		-- upvalues: setup (upval), ExpectFunction (upval), Tbl (upval), CreateTransientRequestsModule (upval), Callback (upval), dialog (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.showDialog({ route = "Share" })
		SetupResult.showDialog({ route = "Missing" })
		SetupResult.showSheet("Ask")
		ExpectFunction(#Tbl).toBe(3)
		ExpectFunction(#SetupResult2).toBe(0)
		table.clear(Tbl)
		local TransientRequestsModule = CreateTransientRequestsModule(Callback())
		TransientRequestsModule.showDialog((dialog("a")))
		ExpectFunction(TransientRequestsModule.appLayer(false)).toEqual({})
		ExpectFunction(#Tbl).toBe(1)
	end)
	ItFunction("counts every Dialog and Sheet show call in sequenceNumber, dropped ones included", function()
		-- upvalues: setup (upval), dialog (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.showDialog((dialog("a", nil, true)))
		SetupResult.showDialog({ route = "Missing" })
		SetupResult.showSheet("Share")
		SetupResult.showDialog((dialog("b", nil, true)))
		SetupResult.appLayer(false)[1].close()
		ExpectFunction(SetupResult.appLayer(false)[1].sequenceNumber).toBe(3)
	end)
	ItFunction("registers itself for its host", function()
		-- upvalues: Callback (upval), CreateTransientRequestsModule (upval), ExpectFunction (upval), TransientRequestsOfModule (upval)
		local CallbackResult = Callback()
		ExpectFunction(TransientRequestsOfModule.get(CallbackResult)).toBe((CreateTransientRequestsModule(CallbackResult)))
	end)
end)
DescribeFunction("Notifications", function()
	-- upvalues: Tbl (copy), Callback (copy), CreateTransientRequestsModule (copy), ItFunction (copy), ExpectFunction (copy)
	local function _()
		-- upvalues: Tbl (upval), Callback (upval), CreateTransientRequestsModule (upval)
		table.clear(Tbl)
		local CallbackResult = Callback()
		
		return CreateTransientRequestsModule(CallbackResult), CallbackResult
	end
	
	local _ = function(p3)
		local CurrentNotificationResult = p3.currentNotification(false)
		
		return if CurrentNotificationResult then CurrentNotificationResult.text else nil
	end
	
	local function recorder()
		local List = {}
		
		return List, {
			text = "",
			onDisplayed = function()
				-- upvalues: List (copy)
				table.insert(List, "displayed")
			end,
			onDismissed = function(p3)
				-- upvalues: List (copy)
				table.insert(List, `dismissed {p3}`)
			end
		}
	end
	
	local function request(Text, p3)
		local config = { text = Text }
		local P21 = p3 or {}
		for i, value in P21 do
			config[i] = value
		end
		return config
	end
	
	ItFunction("shows a Notification 1 s after the request and calls onDisplayed once", function()
		-- upvalues: Tbl (upval), Callback (upval), CreateTransientRequestsModule (upval), recorder (copy), ExpectFunction (upval)
		table.clear(Tbl)
		local CallbackResult = Callback()
		local TransientRequestsModule = CreateTransientRequestsModule(CallbackResult)
		local RecorderResult, RecorderResult2 = recorder()
		RecorderResult2.text = "a"
		TransientRequestsModule.showNotification(RecorderResult2)
		ExpectFunction(TransientRequestsModule.currentNotification(false)).toBeNil()
		CallbackResult.advance(0.99)
		ExpectFunction(TransientRequestsModule.currentNotification(false)).toBeNil()
		CallbackResult.advance(0.01)
		local CurrentNotificationResult = TransientRequestsModule.currentNotification(false)
		ExpectFunction(if CurrentNotificationResult then CurrentNotificationResult.text else nil).toBe("a")
		ExpectFunction(RecorderResult).toEqual({ "displayed" })
	end)
	ItFunction("dismisses as expired after its duration plus 1 s, 4 s by default", function()
		-- upvalues: Tbl (upval), Callback (upval), CreateTransientRequestsModule (upval), recorder (copy), ExpectFunction (upval), request (copy)
		table.clear(Tbl)
		local CallbackResult = Callback()
		local TransientRequestsModule = CreateTransientRequestsModule(CallbackResult)
		local RecorderResult, RecorderResult2 = recorder()
		RecorderResult2.text = "default"
		TransientRequestsModule.showNotification(RecorderResult2)
		CallbackResult.advance(1)
		CallbackResult.advance(4.99)
		local CurrentNotificationResult = TransientRequestsModule.currentNotification(false)
		ExpectFunction(if CurrentNotificationResult then CurrentNotificationResult.text else nil).toBe("default")
		CallbackResult.advance(0.01)
		ExpectFunction(TransientRequestsModule.currentNotification(false)).toBeNil()
		ExpectFunction(RecorderResult).toEqual({ "displayed", "dismissed expired" })
		TransientRequestsModule.showNotification((request("short", { duration = 2000 })))
		CallbackResult.advance(1)
		CallbackResult.advance(2.99)
		local CurrentNotificationResult1 = TransientRequestsModule.currentNotification(false)
		ExpectFunction(if CurrentNotificationResult1 then CurrentNotificationResult1.text else nil).toBe("short")
		CallbackResult.advance(0.01)
		ExpectFunction(TransientRequestsModule.currentNotification(false)).toBeNil()
	end)
	ItFunction("shows one Notification at a time, the next after dismissal (NAV-042)", function()
		-- upvalues: Tbl (upval), Callback (upval), CreateTransientRequestsModule (upval), recorder (copy), request (copy), ExpectFunction (upval)
		table.clear(Tbl)
		local CallbackResult = Callback()
		local TransientRequestsModule = CreateTransientRequestsModule(CallbackResult)
		local RecorderResult, RecorderResult2 = recorder()
		RecorderResult2.text = "first"
		TransientRequestsModule.showNotification(RecorderResult2)
		TransientRequestsModule.showNotification((request("second")))
		TransientRequestsModule.showNotification((request("third")))
		CallbackResult.advance(1)
		local CurrentNotificationResult = TransientRequestsModule.currentNotification(false)
		ExpectFunction(if CurrentNotificationResult then CurrentNotificationResult.text else nil).toBe("first")
		CallbackResult.advance(4.99)
		local CurrentNotificationResult1 = TransientRequestsModule.currentNotification(false)
		ExpectFunction(if CurrentNotificationResult1 then CurrentNotificationResult1.text else nil).toBe("first")
		CallbackResult.advance(0.01)
		ExpectFunction(RecorderResult).toEqual({ "displayed", "dismissed expired" })
		ExpectFunction(TransientRequestsModule.currentNotification(false)).toBeNil()
		CallbackResult.advance(0.99)
		ExpectFunction(TransientRequestsModule.currentNotification(false)).toBeNil()
		CallbackResult.advance(0.01)
		local CurrentNotificationResult2 = TransientRequestsModule.currentNotification(false)
		ExpectFunction(if CurrentNotificationResult2 then CurrentNotificationResult2.text else nil).toBe("second")
		TransientRequestsModule.dismissCurrentNotification("user")
		CallbackResult.advance(1)
		local CurrentNotificationResult3 = TransientRequestsModule.currentNotification(false)
		ExpectFunction(if CurrentNotificationResult3 then CurrentNotificationResult3.text else nil).toBe("third")
	end)
	ItFunction("updates the showing one in place and restarts its timer with the new duration", function()
		-- upvalues: Tbl (upval), Callback (upval), CreateTransientRequestsModule (upval), recorder (copy), request (copy), ExpectFunction (upval)
		table.clear(Tbl)
		local CallbackResult = Callback()
		local TransientRequestsModule = CreateTransientRequestsModule(CallbackResult)
		local RecorderResult, RecorderResult2 = recorder()
		RecorderResult2.text = "a"
		local ShowNotificationResult = TransientRequestsModule.showNotification(RecorderResult2)
		CallbackResult.advance(1)
		local CurrentNotificationResult = TransientRequestsModule.currentNotification(false)
		CallbackResult.advance(3)
		ShowNotificationResult.update((request("b", {
			duration = 3000,
			onDisplayed = RecorderResult2.onDisplayed,
			onDismissed = RecorderResult2.onDismissed
		})))
		local CurrentNotificationResult1 = TransientRequestsModule.currentNotification(false)
		ExpectFunction(CurrentNotificationResult1.text).toBe("b")
		ExpectFunction(CurrentNotificationResult1.sequenceNumber).toBe(CurrentNotificationResult.sequenceNumber)
		CallbackResult.advance(3.99)
		local CurrentNotificationResult2 = TransientRequestsModule.currentNotification(false)
		ExpectFunction(if CurrentNotificationResult2 then CurrentNotificationResult2.text else nil).toBe("b")
		CallbackResult.advance(0.01)
		ExpectFunction(TransientRequestsModule.currentNotification(false)).toBeNil()
		ExpectFunction(RecorderResult).toEqual({ "displayed", "dismissed expired" })
	end)
	ItFunction("updates a waiting one without showing it early, and ignores updates after dismissal", function()
		-- upvalues: Tbl (upval), Callback (upval), CreateTransientRequestsModule (upval), request (copy), ExpectFunction (upval)
		table.clear(Tbl)
		local CallbackResult = Callback()
		local TransientRequestsModule = CreateTransientRequestsModule(CallbackResult)
		local ShowNotificationResult = TransientRequestsModule.showNotification((request("first")))
		local ShowNotificationResult1 = TransientRequestsModule.showNotification((request("second")))
		CallbackResult.advance(1)
		ShowNotificationResult1.update((request("second, updated")))
		local CurrentNotificationResult = TransientRequestsModule.currentNotification(false)
		ExpectFunction(if CurrentNotificationResult then CurrentNotificationResult.text else nil).toBe("first")
		ShowNotificationResult.dismiss()
		ShowNotificationResult.update((request("first again")))
		ExpectFunction(TransientRequestsModule.currentNotification(false)).toBeNil()
		CallbackResult.advance(1)
		local CurrentNotificationResult1 = TransientRequestsModule.currentNotification(false)
		ExpectFunction(if CurrentNotificationResult1 then CurrentNotificationResult1.text else nil).toBe("second, updated")
	end)
	ItFunction("pauses on hover and restarts the full duration on unpause", function()
		-- upvalues: Tbl (upval), Callback (upval), CreateTransientRequestsModule (upval), recorder (copy), ExpectFunction (upval)
		table.clear(Tbl)
		local CallbackResult = Callback()
		local TransientRequestsModule = CreateTransientRequestsModule(CallbackResult)
		local RecorderResult, RecorderResult2 = recorder()
		RecorderResult2.text = "a"
		TransientRequestsModule.showNotification(RecorderResult2)
		CallbackResult.advance(1)
		CallbackResult.advance(3)
		TransientRequestsModule.setNotificationPaused(true)
		CallbackResult.advance(60)
		local CurrentNotificationResult = TransientRequestsModule.currentNotification(false)
		ExpectFunction(if CurrentNotificationResult then CurrentNotificationResult.text else nil).toBe("a")
		TransientRequestsModule.setNotificationPaused(false)
		CallbackResult.advance(4.99)
		local CurrentNotificationResult1 = TransientRequestsModule.currentNotification(false)
		ExpectFunction(if CurrentNotificationResult1 then CurrentNotificationResult1.text else nil).toBe("a")
		CallbackResult.advance(0.01)
		ExpectFunction(TransientRequestsModule.currentNotification(false)).toBeNil()
		ExpectFunction(RecorderResult).toEqual({ "displayed", "dismissed expired" })
	end)
	ItFunction("a hold pauses the timer; leaving restarts the full duration", function()
		-- upvalues: Tbl (upval), Callback (upval), CreateTransientRequestsModule (upval), recorder (copy), ExpectFunction (upval)
		table.clear(Tbl)
		local CallbackResult = Callback()
		local TransientRequestsModule = CreateTransientRequestsModule(CallbackResult)
		local RecorderResult, RecorderResult2 = recorder()
		RecorderResult2.text = "a"
		TransientRequestsModule.showNotification(RecorderResult2)
		CallbackResult.advance(4)
		TransientRequestsModule.setNotificationHeldSince(CallbackResult.clock.now())
		ExpectFunction(TransientRequestsModule.notificationHeldSince(false)).toBe(CallbackResult.clock.now())
		CallbackResult.advance(60)
		local CurrentNotificationResult = TransientRequestsModule.currentNotification(false)
		ExpectFunction(if CurrentNotificationResult then CurrentNotificationResult.text else nil).toBe("a")
		TransientRequestsModule.setNotificationHeldSince(nil)
		CallbackResult.advance(4.99)
		local CurrentNotificationResult1 = TransientRequestsModule.currentNotification(false)
		ExpectFunction(if CurrentNotificationResult1 then CurrentNotificationResult1.text else nil).toBe("a")
		CallbackResult.advance(0.01)
		ExpectFunction(TransientRequestsModule.currentNotification(false)).toBeNil()
		ExpectFunction(RecorderResult).toEqual({ "displayed", "dismissed expired" })
	end)
	ItFunction("stays paused through a hold into focus mode, and while hovered after it ends", function()
		-- upvalues: Tbl (upval), Callback (upval), CreateTransientRequestsModule (upval), request (copy), ExpectFunction (upval)
		table.clear(Tbl)
		local CallbackResult = Callback()
		local TransientRequestsModule = CreateTransientRequestsModule(CallbackResult)
		TransientRequestsModule.showNotification((request("a")))
		CallbackResult.advance(1)
		TransientRequestsModule.setNotificationHeldSince(CallbackResult.clock.now())
		TransientRequestsModule.setNotificationFocused(true)
		TransientRequestsModule.setNotificationHeldSince(nil)
		ExpectFunction(TransientRequestsModule.notificationFocused(false)).toBe(true)
		CallbackResult.advance(60)
		TransientRequestsModule.setNotificationPaused(true)
		TransientRequestsModule.setNotificationFocused(false)
		CallbackResult.advance(60)
		local CurrentNotificationResult = TransientRequestsModule.currentNotification(false)
		ExpectFunction(if CurrentNotificationResult then CurrentNotificationResult.text else nil).toBe("a")
		TransientRequestsModule.setNotificationPaused(false)
		CallbackResult.advance(4.99)
		local CurrentNotificationResult1 = TransientRequestsModule.currentNotification(false)
		ExpectFunction(if CurrentNotificationResult1 then CurrentNotificationResult1.text else nil).toBe("a")
		CallbackResult.advance(0.01)
		ExpectFunction(TransientRequestsModule.currentNotification(false)).toBeNil()
	end)
	ItFunction("ends the hold and focus mode when the Notification goes, and takes neither with none showing", function()
		-- upvalues: Tbl (upval), Callback (upval), CreateTransientRequestsModule (upval), ExpectFunction (upval), request (copy)
		table.clear(Tbl)
		local CallbackResult = Callback()
		local TransientRequestsModule = CreateTransientRequestsModule(CallbackResult)
		TransientRequestsModule.setNotificationFocused(true)
		TransientRequestsModule.setNotificationHeldSince(0)
		ExpectFunction(TransientRequestsModule.notificationFocused(false)).toBe(false)
		ExpectFunction(TransientRequestsModule.notificationHeldSince(false)).toBeNil()
		TransientRequestsModule.showNotification((request("a")))
		TransientRequestsModule.showNotification((request("b")))
		CallbackResult.advance(1)
		TransientRequestsModule.setNotificationHeldSince(CallbackResult.clock.now())
		TransientRequestsModule.setNotificationFocused(true)
		TransientRequestsModule.dismissCurrentNotification("user")
		ExpectFunction(TransientRequestsModule.notificationFocused(false)).toBe(false)
		ExpectFunction(TransientRequestsModule.notificationHeldSince(false)).toBeNil()
		CallbackResult.advance(1)
		local CurrentNotificationResult = TransientRequestsModule.currentNotification(false)
		ExpectFunction(if CurrentNotificationResult then CurrentNotificationResult.text else nil).toBe("b")
		CallbackResult.advance(5)
		ExpectFunction(TransientRequestsModule.currentNotification(false)).toBeNil()
	end)
	ItFunction("reports the hold progress: 0 for the first 0.25 s, then over 0.75 s to 1", function()
		-- upvalues: Tbl (upval), Callback (upval), CreateTransientRequestsModule (upval), request (copy), ExpectFunction (upval)
		table.clear(Tbl)
		local CallbackResult = Callback()
		local TransientRequestsModule = CreateTransientRequestsModule(CallbackResult)
		TransientRequestsModule.showNotification((request("a")))
		CallbackResult.advance(1)
		ExpectFunction(TransientRequestsModule.notificationHoldProgress()).toBe(0)
		TransientRequestsModule.setNotificationHeldSince(CallbackResult.clock.now())
		CallbackResult.advance(0.25)
		ExpectFunction(TransientRequestsModule.notificationHoldProgress()).toBe(0)
		CallbackResult.advance(0.375)
		ExpectFunction(TransientRequestsModule.notificationHoldProgress()).toBeCloseTo(0.5)
		CallbackResult.advance(1)
		ExpectFunction(TransientRequestsModule.notificationHoldProgress()).toBe(1)
	end)
	ItFunction("closes the showing one or drops a waiting one on the owner's dismiss", function()
		-- upvalues: Tbl (upval), Callback (upval), CreateTransientRequestsModule (upval), recorder (copy), request (copy), ExpectFunction (upval)
		table.clear(Tbl)
		local CallbackResult = Callback()
		local TransientRequestsModule = CreateTransientRequestsModule(CallbackResult)
		local RecorderResult, RecorderResult2 = recorder()
		RecorderResult2.text = "a"
		local ShowNotificationResult = TransientRequestsModule.showNotification(RecorderResult2)
		local ShowNotificationResult1 = TransientRequestsModule.showNotification((request("waiting")))
		TransientRequestsModule.showNotification((request("last")))
		CallbackResult.advance(1)
		ShowNotificationResult.dismiss()
		ExpectFunction(TransientRequestsModule.currentNotification(false)).toBeNil()
		ExpectFunction(RecorderResult).toEqual({ "displayed", "dismissed owner" })
		ShowNotificationResult1.dismiss()
		CallbackResult.advance(1)
		local CurrentNotificationResult = TransientRequestsModule.currentNotification(false)
		ExpectFunction(if CurrentNotificationResult then CurrentNotificationResult.text else nil).toBe("last")
		ShowNotificationResult.dismiss()
		local CurrentNotificationResult1 = TransientRequestsModule.currentNotification(false)
		ExpectFunction(if CurrentNotificationResult1 then CurrentNotificationResult1.text else nil).toBe("last")
	end)
	ItFunction("takes the user's dismiss only when isDismissable, true by default", function()
		-- upvalues: Tbl (upval), Callback (upval), CreateTransientRequestsModule (upval), recorder (copy), ExpectFunction (upval), request (copy)
		table.clear(Tbl)
		local CallbackResult = Callback()
		local TransientRequestsModule = CreateTransientRequestsModule(CallbackResult)
		local RecorderResult, RecorderResult2 = recorder()
		RecorderResult2.text = "a"
		TransientRequestsModule.showNotification(RecorderResult2)
		CallbackResult.advance(1)
		TransientRequestsModule.dismissCurrentNotification("user")
		ExpectFunction(TransientRequestsModule.currentNotification(false)).toBeNil()
		ExpectFunction(RecorderResult).toEqual({ "displayed", "dismissed user" })
		TransientRequestsModule.showNotification((request("fixed", { isDismissable = false })))
		CallbackResult.advance(1)
		TransientRequestsModule.dismissCurrentNotification("user")
		local CurrentNotificationResult = TransientRequestsModule.currentNotification(false)
		ExpectFunction(if CurrentNotificationResult then CurrentNotificationResult.text else nil).toBe("fixed")
		CallbackResult.advance(5)
		ExpectFunction(TransientRequestsModule.currentNotification(false)).toBeNil()
	end)
	ItFunction("shows a Notification alongside a Snackbar, each from its own queue", function()
		-- upvalues: Tbl (upval), Callback (upval), CreateTransientRequestsModule (upval), request (copy), ExpectFunction (upval)
		table.clear(Tbl)
		local CallbackResult = Callback()
		local TransientRequestsModule = CreateTransientRequestsModule(CallbackResult)
		TransientRequestsModule.showSnackbar({ title = "snack" })
		TransientRequestsModule.showNotification((request("note")))
		CallbackResult.advance(1)
		local CurrentNotificationResult = TransientRequestsModule.currentNotification(false)
		ExpectFunction(if CurrentNotificationResult then CurrentNotificationResult.text else nil).toBe("note")
		local CurrentSnackbarResult = TransientRequestsModule.currentSnackbar(false)
		ExpectFunction(if CurrentSnackbarResult then CurrentSnackbarResult.title else nil).toBe("snack")
		TransientRequestsModule.removeCurrentSnackbar()
		local CurrentNotificationResult1 = TransientRequestsModule.currentNotification(false)
		ExpectFunction(if CurrentNotificationResult1 then CurrentNotificationResult1.text else nil).toBe("note")
	end)
end)
DescribeFunction("Companion", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), dialog (copy), Tbl (copy), CreateTransientRequestsModule (copy), Callback (copy)
	local function _(p3)
		local AppCompanionResult = p3.appCompanion(false)
		
		return if AppCompanionResult then AppCompanionResult.route.name else nil
	end
	
	ItFunction("showCompanion returns a Disconnect that removes it", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Call: () -> () = SetupResult.showCompanion("Call", { id = 1 })
		local AppCompanionResult = SetupResult.appCompanion(false)
		local AppCompanionResult1 = SetupResult.appCompanion(false)
		ExpectFunction(if AppCompanionResult1 then AppCompanionResult1.route.name else nil).toBe("Call")
		ExpectFunction(AppCompanionResult.element).toBe("companion")
		ExpectFunction(AppCompanionResult.routeParameters).toEqual({ id = 1 })
		ExpectFunction(SetupResult.appLayer(false)).toEqual({})
		Call()
		ExpectFunction(SetupResult.appCompanion(false)).toBeNil()
		Call()
		ExpectFunction(SetupResult.appCompanion(false)).toBeNil()
	end)
	ItFunction("shows one at a time; the next waits first in first out and its own close drops it", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Call: () -> () = SetupResult.showCompanion("Call")
		local SecondCall: () -> () = SetupResult.showCompanion("SecondCall")
		SetupResult.showCompanion("Call", { id = 3 })
		local AppCompanionResult = SetupResult.appCompanion(false)
		ExpectFunction(if AppCompanionResult then AppCompanionResult.route.name else nil).toBe("Call")
		SecondCall()
		Call()
		local AppCompanionResult1 = SetupResult.appCompanion(false)
		local AppCompanionResult11 = SetupResult.appCompanion(false)
		ExpectFunction(if AppCompanionResult11 then AppCompanionResult11.route.name else nil).toBe("Call")
		ExpectFunction(AppCompanionResult1.routeParameters).toEqual({ id = 3 })
		Call()
		ExpectFunction(SetupResult.appCompanion(false)).toBe(AppCompanionResult1)
	end)
	ItFunction("is not queued behind a Dialog or Sheet, and a deep link or the user's close leaves it", function()
		-- upvalues: setup (upval), dialog (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.showDialog((dialog("gate", false)))
		SetupResult.showSheet("Wide")
		SetupResult.showCompanion("Call")
		local AppCompanionResult = SetupResult.appCompanion(false)
		ExpectFunction(if AppCompanionResult then AppCompanionResult.route.name else nil).toBe("Call")
		SetupResult.closeAppNonGates()
		local AppCompanionResult1 = SetupResult.appCompanion(false)
		ExpectFunction(if AppCompanionResult1 then AppCompanionResult1.route.name else nil).toBe("Call")
	end)
	ItFunction("hands a page-owned companion to the shell's active Screen Context, not the app layer", function()
		-- upvalues: setup (upval), ExpectFunction (upval), Tbl (upval)
		local SetupResult, SetupResult2 = setup()
		local LocalCall: () -> () = SetupResult.showCompanion("LocalCall", { id = 1 })
		ExpectFunction(SetupResult.appCompanion(false)).toBeNil()
		ExpectFunction(SetupResult2).toEqual({
			{
				route = "LocalCall",
				isClosed = false,
				routeParameters = { id = 1 }
			}
		})
		LocalCall()
		ExpectFunction(SetupResult2[1].isClosed).toBe(true)
		ExpectFunction(#Tbl).toBe(0)
	end)
	ItFunction("reports a non-companion route and shows nothing", function()
		-- upvalues: setup (upval), ExpectFunction (upval), Tbl (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.showCompanion("Pinned")
		SetupResult.showCompanion("Missing")
		ExpectFunction(SetupResult.appCompanion(false)).toBeNil()
		ExpectFunction(#Tbl).toBe(2)
		SetupResult.showDialog({ route = "Call" })
		SetupResult.showSheet("Call")
		ExpectFunction(#Tbl).toBe(4)
		ExpectFunction(SetupResult.appLayer(false)).toEqual({})
		ExpectFunction(SetupResult2).toEqual({})
	end)
	ItFunction("reports and shows nothing without a bound shell", function()
		-- upvalues: Tbl (upval), CreateTransientRequestsModule (upval), Callback (upval), ExpectFunction (upval)
		table.clear(Tbl)
		local TransientRequestsModule = CreateTransientRequestsModule(Callback())
		TransientRequestsModule.showCompanion("Call")
		ExpectFunction(TransientRequestsModule.appCompanion(false)).toBeNil()
		ExpectFunction(#Tbl).toBe(1)
	end)
end)