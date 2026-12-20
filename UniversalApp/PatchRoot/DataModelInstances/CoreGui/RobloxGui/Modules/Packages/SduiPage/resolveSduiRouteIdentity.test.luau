local JestGlobalsModule = require(script:FindFirstAncestor("SduiPage").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local ResolveSduiRouteIdentityModule = require(script.Parent.resolveSduiRouteIdentity)

local function page(List)
	local config = { proto = { package = "a.b", response = "C" } }
	
	for i, value in List do
		config[i] = value
	end
	return config
end

local PageResult = page({
	surfaceKey = "ChartsSortDetail",
	routeName = "GamesList",
	appPage = { parameter = "pageContext", default = "Games" },
	localAnalyticsData = { pageContext = { parameter = "pageContext" } }
})
DescribeFunction("resolveSduiRouteIdentity", function()
	-- upvalues: ItFunction (copy), ResolveSduiRouteIdentityModule (copy), page (copy), ExpectFunction (copy), PageResult (copy)
	ItFunction("SHOULD report the Charts tab as Games, its routeName falling back to appPage", function()
		-- upvalues: ResolveSduiRouteIdentityModule (upval), page (upval), ExpectFunction (upval)
		local Games = ResolveSduiRouteIdentityModule(page({ surfaceKey = "Games" }), nil, "Games")
		ExpectFunction(Games.appPage).toBe("Games")
		ExpectFunction(Games.routeName).toBe("Games")
		ExpectFunction(Games.localAnalyticsData).toEqual({ configKey = "Games", appPage = "Games" })
	end)
	ItFunction("SHOULD fall back configKey to appPage when the page has none", function()
		-- upvalues: ResolveSduiRouteIdentityModule (upval), PageResult (upval), ExpectFunction (upval)
		local ResolveSduiRouteIdentityModuleResult = ResolveSduiRouteIdentityModule(PageResult, { pageContext = "Home" }, nil)
		ExpectFunction(ResolveSduiRouteIdentityModuleResult.configKey).toBe("Home")
		ExpectFunction(ResolveSduiRouteIdentityModuleResult.localAnalyticsData.configKey).toBe("Home")
	end)
	ItFunction("SHOULD report sort detail under its opener's page, route GamesList, with pageContext", function()
		-- upvalues: ResolveSduiRouteIdentityModule (upval), PageResult (upval), ExpectFunction (upval)
		for _, PageContext in { "Games", "Home", "Deeplink" } do
			local SortS = ResolveSduiRouteIdentityModule(PageResult, { sortId = "s", pageContext = PageContext }, "Sort-s")
			ExpectFunction(SortS.appPage).toBe(PageContext)
			ExpectFunction(SortS.routeName).toBe("GamesList")
			ExpectFunction(SortS.configKey).toBe("Sort-s")
			ExpectFunction(SortS.localAnalyticsData).toEqual({
				configKey = "Sort-s",
				pageContext = PageContext,
				appPage = PageContext
			})
		end
	end)
	ItFunction("SHOULD report sort detail with no pageContext as Games without a pageContext field", function()
		-- upvalues: ResolveSduiRouteIdentityModule (upval), PageResult (upval), ExpectFunction (upval)
		local SortS = ResolveSduiRouteIdentityModule(PageResult, { sortId = "s" }, "Sort-s")
		ExpectFunction(SortS.appPage).toBe("Games")
		ExpectFunction(SortS.routeName).toBe("GamesList")
		ExpectFunction(SortS.localAnalyticsData).toEqual({ configKey = "Sort-s", appPage = "Games" })
	end)
	ItFunction("SHOULD always send Home sort detail's pageContext, defaulting to Home", function()
		-- upvalues: page (upval), ResolveSduiRouteIdentityModule (upval), ExpectFunction (upval)
		local HomeSort = ResolveSduiRouteIdentityModule(page({
			surfaceKey = "HomeSortDetail",
			routeName = "GamesList",
			appPage = { parameter = "pageContext", default = "Home" },
			localAnalyticsData = {
				pageContext = { parameter = "pageContext", default = "Home" }
			}
		}), {}, "HomeSort")
		ExpectFunction(HomeSort.appPage).toBe("Home")
		ExpectFunction(HomeSort.localAnalyticsData).toEqual({
			pageContext = "Home",
			configKey = "HomeSort",
			appPage = "Home"
		})
	end)
	ItFunction("SHOULD let configKey and appPage win over a declared extra, and freeze the identity", function()
		-- upvalues: ResolveSduiRouteIdentityModule (upval), page (upval), ExpectFunction (upval)
		local Games = ResolveSduiRouteIdentityModule(page({
			surfaceKey = "Games",
			localAnalyticsData = { appPage = "Other", origin = "Tab" }
		}), nil, "Games")
		ExpectFunction(Games.localAnalyticsData).toEqual({ origin = "Tab", configKey = "Games", appPage = "Games" })
		ExpectFunction(table.isfrozen(Games)).toBe(true)
		ExpectFunction(table.isfrozen(Games.localAnalyticsData)).toBe(true)
	end)
end)