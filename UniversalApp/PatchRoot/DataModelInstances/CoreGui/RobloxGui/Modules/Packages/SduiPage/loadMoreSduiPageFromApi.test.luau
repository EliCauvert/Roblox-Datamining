local Parent = script:FindFirstAncestor("SduiPage").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local GetSduiLoadTimerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLoadTimer
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local SduiContextRouteInfoModule = require(Parent.SduiBuilder.sduiContextRouteInfo)
local CreateFunction = require(Parent.SduiPage.sduiLoadTimer).create
local LoadMoreSduiPageFromApiModule = require(Parent.SduiPage.loadMoreSduiPageFromApi)
local PageResourcesModule = require(script.Parent.pageResources)
local MockImplementationResult = Jest.spyOn(GetSduiLoggerFunction(), "reportError").mockImplementation(function() end)
local Callback = FakeRuntimeHostsModule(AfterEach)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
BeforeEachFunction(function()
	-- upvalues: Callback (copy), MockImplementationResult (copy)
	Callback()
	MockImplementationResult.mockClear()
end)

local function registerPage(Entries)
	-- upvalues: PageResourcesModule (copy)
	local List = {}
	local List1 = {}
	
	local function dispose()
		-- upvalues: List1 (copy)
		for _, value in List1 do
			value()
		end
	end
	
	PageResourcesModule.register("PagedKey", {
		surfaceKey = "PagedSurface",
		entryKey = "Paged-1",
		resource = {
			data = function()
				-- upvalues: Entries (copy)
				return if Entries then { entries = Entries, inputData = {} } else nil
			end,
			loadMore = function(p1)
				-- upvalues: List (copy)
				table.insert(List, p1)
				
				return nil
			end
		}
	}, {
		onDispose = function(p1)
			-- upvalues: List1 (copy)
			table.insert(List1, p1)
		end
	})
	
	return List, dispose
end

DescribeFunction("loadMoreSduiPageFromApi", function()
	-- upvalues: ItFunction (copy), registerPage (copy), LoadMoreSduiPageFromApiModule (copy), ExpectFunction (copy), MockImplementationResult (copy), SduiContextRouteInfoModule (copy), Jest (copy), GetSduiLoadTimerFunction (copy), CreateFunction (copy)
	ItFunction("SHOULD page the page registered under the configKey, with the identifier and the action's timer", function()
		-- upvalues: registerPage (upval), LoadMoreSduiPageFromApiModule (upval), ExpectFunction (upval), MockImplementationResult (upval)
		local RegisterPageResult = registerPage({ shelf = { nextPageUrl = "https://apis.roblox.com/next" } })
		local LoadTimer = {}
		LoadMoreSduiPageFromApiModule({
			configKey = "PagedKey",
			identifier = "shelf",
			loadTimer = LoadTimer
		})
		ExpectFunction(RegisterPageResult).toEqual({ { identifier = "shelf", loadTimer = LoadTimer } })
		ExpectFunction(MockImplementationResult).never.toHaveBeenCalled()
	end)
	ItFunction("SHOULD report FailedToPaginateRequest when no page has the configKey", function()
		-- upvalues: LoadMoreSduiPageFromApiModule (upval), ExpectFunction (upval), MockImplementationResult (upval)
		LoadMoreSduiPageFromApiModule({ configKey = "Unknown", loadTimer = {} })
		ExpectFunction(MockImplementationResult).toHaveBeenCalledWith("FailedToPaginateRequest", { message = "No requestData for Unknown" }, "unknown")
	end)
	ItFunction("SHOULD report FailedToPaginateRequest when the page has no entry for the configKey yet", function()
		-- upvalues: registerPage (upval), LoadMoreSduiPageFromApiModule (upval), ExpectFunction (upval), MockImplementationResult (upval)
		local RegisterPageResult = registerPage(nil)
		LoadMoreSduiPageFromApiModule({ configKey = "PagedKey", loadTimer = {} })
		ExpectFunction(RegisterPageResult).toEqual({})
		ExpectFunction(MockImplementationResult).toHaveBeenCalledWith("FailedToPaginateRequest", {
			message = "No entry data for PagedKey",
			name = "PagedSurface"
		}, "PagedSurface")
	end)
	ItFunction("SHOULD keep a page reachable when another entry of its configKey closes, and forget it when the last does", function()
		-- upvalues: registerPage (upval), LoadMoreSduiPageFromApiModule (upval), ExpectFunction (upval), MockImplementationResult (upval)
		local RegisterPageResult, RegisterPageResult2 = registerPage({ shelf = { nextPageUrl = "https://apis.roblox.com/next" } })
		local _, RegisterPageResult2_1 = registerPage({})
		RegisterPageResult2_1()
		LoadMoreSduiPageFromApiModule({
			configKey = "PagedKey",
			identifier = "shelf",
			loadTimer = {}
		})
		ExpectFunction(#RegisterPageResult).toBe(1)
		RegisterPageResult2()
		LoadMoreSduiPageFromApiModule({ configKey = "PagedKey", loadTimer = {} })
		ExpectFunction(MockImplementationResult).toHaveBeenCalledWith("FailedToPaginateRequest", { message = "No requestData for PagedKey" }, "unknown")
	end)
	
	local function contextOf(Entry)
		-- upvalues: SduiContextRouteInfoModule (upval)
		return SduiContextRouteInfoModule.freeze({ appPage = "PagedSurface" }, if Entry then { route = {}, pageData = {}, entry = Entry } else nil)
	end
	
	ItFunction("reports the action's timer under its surface key and its entry's route once it finishes", function()
		-- upvalues: Jest (upval), GetSduiLoadTimerFunction (upval), CreateFunction (upval), contextOf (copy), ExpectFunction (upval)
		local List = {}
		Jest.spyOn(GetSduiLoadTimerFunction(), "report").mockImplementation(function(p1, p2, p3)
			-- upvalues: List (copy)
			table.insert(List, { p1, p2, p3.startSource, p3.finished })
		end)
		local PagedSurface = CreateFunction("PagedSurface", contextOf({ key = "Paged-1", name = "Games", scope = {} }))
		PagedSurface.start("loadMore")
		ExpectFunction(List).toEqual({})
		PagedSurface.logRefreshComplete()
		ExpectFunction(List).toEqual({ { "PagedSurface", "Games", "loadMore", true } })
	end)
	ItFunction("reports nothing for an action timer whose context has no route entry", function()
		-- upvalues: Jest (upval), GetSduiLoadTimerFunction (upval), CreateFunction (upval), contextOf (copy), ExpectFunction (upval)
		local Report = Jest.spyOn(GetSduiLoadTimerFunction(), "report")
		Report.mockClear()
		local PagedSurface = CreateFunction("PagedSurface", contextOf(nil))
		PagedSurface.start("loadMore")
		PagedSurface.logRefreshComplete()
		ExpectFunction(Report).never.toHaveBeenCalled()
	end)
end)