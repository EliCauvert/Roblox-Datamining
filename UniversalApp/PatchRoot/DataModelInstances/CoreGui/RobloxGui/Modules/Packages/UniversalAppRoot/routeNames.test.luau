local Parent = script:FindFirstAncestor("UniversalAppRoot").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local PagesModule = require(Parent.Pages.Pages)
local PagesRootModule = require(Parent.Pages.PagesRoot)
DescribeFunction("route names", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), PagesModule (copy), PagesRootModule (copy), Parent (copy)
	ItFunction("SHOULD route the Charts page as Games", function()
		-- upvalues: ExpectFunction (upval), PagesModule (upval), PagesRootModule (upval)
		ExpectFunction(PagesModule.Charts.route.name).toBe("Games")
		local NewPagesRoot = PagesRootModule.create()
		local Games = NewPagesRoot.get("Games")
		ExpectFunction(Games).never.toBeNil()
		ExpectFunction(Games.kind).toBe("page")
		ExpectFunction(Games.load).toBe(PagesModule.Charts.load)
		ExpectFunction(NewPagesRoot.get("Charts")).toBeNil()
	end)
	ItFunction("SHOULD route the GameDetails stub page as ExperienceDetail", function()
		-- upvalues: PagesRootModule (upval), ExpectFunction (upval), PagesModule (upval)
		local ExperienceDetail = PagesRootModule.create().get("ExperienceDetail")
		ExpectFunction(ExperienceDetail).never.toBeNil()
		ExpectFunction(ExperienceDetail.kind).toBe("page")
		ExpectFunction(ExperienceDetail.load).toBe(PagesModule.GameDetails.load)
	end)
	ItFunction("SHOULD name every bar entry as lua-apps reports its tab", function()
		-- upvalues: Parent (upval), ExpectFunction (upval)
		local NavigationContainerModule = require(Parent.Sessionization.NavigationContainer)
		local t = {}
		
		for _, value in require(Parent.Sessionization.AppPage) do
			t[value] = true
		end
		for _, value1 in NavigationContainerModule do
			t[value1] = true
		end
		local Bar = require(Parent.Pages.PagesNavigationStructureDefaults).create({
			HomeDebugSubtab = function(): boolean
				return false
			end
		}).bar
		ExpectFunction(#Bar).toBeGreaterThan(0)
		
		for _, value2 in Bar do
			ExpectFunction(`{value2.route}: {tostring(t[value2.route])}`).toBe(`{value2.route}: true`)
		end
		ExpectFunction(Bar[1].route).toBe(NavigationContainerModule.HomeContainerName)
	end)
	ItFunction("SHOULD put a home sort detail under Home and a charts sort detail under Games", function()
		-- upvalues: PagesRootModule (upval), ExpectFunction (upval)
		local NewPagesRoot = PagesRootModule.create()
		ExpectFunction(NewPagesRoot.ancestorsOf("GamesList", { sortId = "a", sortKind = "home" })).toEqual({ "Home" })
		ExpectFunction(NewPagesRoot.ancestorsOf("GamesList", { sortId = "a", sortKind = "charts" })).toEqual({ "Games" })
		ExpectFunction(NewPagesRoot.ancestorsOf("GamesList", {
			sortId = "a",
			sortKind = "charts",
			pageContext = "Deeplink"
		})).toEqual({ "Games" })
	end)
end)