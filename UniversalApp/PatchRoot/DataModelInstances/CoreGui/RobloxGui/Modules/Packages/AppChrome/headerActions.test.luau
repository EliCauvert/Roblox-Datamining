local Parent = script:FindFirstAncestor("AppChrome").Parent
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DeriveHeaderBarModule = require(script.Parent.deriveHeaderBar)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Registry = ShellTestStructureModule({
	bar = { { route = "Home", labelKey = "Nav.Home" } },
	containers = {
		Home = {
			initial = "ForYou",
			views = {
				{ route = "ForYou", labelKey = "ForYou" },
				{ route = "Charts", labelKey = "Charts" }
			}
		}
	},
	pageOptions = {
		Home = {
			header = {
				actions = {
					{ id = "search" },
					{ id = "buyRobux" },
					{ id = "notifications" },
					{ id = "splitPane" }
				}
			}
		},
		ForYou = { header = {} },
		Charts = {
			header = { actions = { { id = "userInfo" }, { id = "search" } } }
		}
	}
}).registry

local function _(Key, Name)
	return {
		kind = "page",
		key = Key,
		name = Name,
		routeParameters = {}
	}
end

local function actionsWithView(Name, HasAppActions)
	-- upvalues: DeriveHeaderBarModule (copy), Registry (copy)
	return DeriveHeaderBarModule({
		active = "view",
		entries = {
			{
				key = "view",
				kind = "page",
				name = Name,
				routeParameters = {}
			}
		},
		registry = Registry,
		headerEntry = {
			key = "home",
			name = "Home",
			kind = "page",
			routeParameters = {}
		},
		hasAppActions = HasAppActions
	}, false).actions
end

DescribeFunction("a container's bar", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), actionsWithView (copy)
	ItFunction("puts the active view's own app actions first and keeps the container's order", function()
		-- upvalues: ExpectFunction (upval), actionsWithView (upval)
		ExpectFunction((actionsWithView("Charts"))).toEqual({
			"userInfo",
			"search",
			"buyRobux",
			"notifications",
			"splitPane"
		})
	end)
	ItFunction("keeps the container's actions for a view that declares none", function()
		-- upvalues: ExpectFunction (upval), actionsWithView (upval)
		ExpectFunction((actionsWithView("ForYou"))).toEqual({ "search", "buyRobux", "notifications", "splitPane" })
	end)
	ItFunction("shows no app action when the app draws no header widgets", function()
		-- upvalues: ExpectFunction (upval), actionsWithView (upval)
		ExpectFunction((actionsWithView("Charts", false))).toEqual({})
	end)
end)