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
				{ route = "Charts", labelKey = "Charts" },
				{ route = "Bare", labelKey = "Bare" }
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
		Bare = {},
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
	-- upvalues: ItFunction (copy), ExpectFunction (copy), actionsWithView (copy), DeriveHeaderBarModule (copy), Registry (copy)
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
	ItFunction("draws the container's bar for a view that declares no header", function()
		-- upvalues: DeriveHeaderBarModule (upval), Registry (upval), ExpectFunction (upval)
		local DeriveHeaderBarModuleResult = DeriveHeaderBarModule({
			active = "view",
			entries = {
				{
					key = "view",
					name = "Bare",
					kind = "page",
					routeParameters = {}
				}
			},
			registry = Registry,
			headerEntry = {
				key = "home",
				name = "Home",
				kind = "page",
				routeParameters = {}
			}
		}, false)
		ExpectFunction(DeriveHeaderBarModuleResult.visible).toBe(true)
		ExpectFunction(DeriveHeaderBarModuleResult.actions).toEqual({ "search", "buyRobux", "notifications", "splitPane" })
	end)
	ItFunction("shows no app action when the app draws no header widgets", function()
		-- upvalues: ExpectFunction (upval), actionsWithView (upval)
		ExpectFunction((actionsWithView("Charts", false))).toEqual({})
	end)
end)
DescribeFunction("a bar's declared app actions", function()
	-- upvalues: Registry (copy), DeriveHeaderBarModule (copy), ItFunction (copy), ExpectFunction (copy)
	local function declaredWith(p1)
		-- upvalues: Registry (upval), DeriveHeaderBarModule (upval)
		local config = {
			active = "view",
			entries = {
				{
					key = "view",
					name = "Charts",
					kind = "page",
					routeParameters = {}
				}
			},
			registry = Registry,
			headerEntry = {
				key = "home",
				name = "Home",
				kind = "page",
				routeParameters = {}
			}
		}
		local P4 = p1 or {}
		for i, value in P4 do
			config[i] = value
		end
		return DeriveHeaderBarModule(config, false).declaredActions
	end
	
	ItFunction("lists the actions before the policy, in the bar's order", function()
		-- upvalues: ExpectFunction (upval), declaredWith (copy)
		ExpectFunction((declaredWith())).toEqual({
			"userInfo",
			"search",
			"buyRobux",
			"notifications",
			"splitPane"
		})
	end)
	ItFunction("keeps an action the policy hides, which `actions` drops", function()
		-- upvalues: DeriveHeaderBarModule (upval), Registry (upval), ExpectFunction (upval)
		local DeriveHeaderBarModuleResult = DeriveHeaderBarModule({
			active = "view",
			actionContext = "Home",
			entries = {
				{
					key = "view",
					name = "Charts",
					kind = "page",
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
			isActionAvailable = function(p2): boolean
				return p2 ~= "notifications"
			end
		}, false)
		ExpectFunction(DeriveHeaderBarModuleResult.actions).never.toContain("notifications")
		ExpectFunction(DeriveHeaderBarModuleResult.declaredActions).toContain("notifications")
	end)
	ItFunction("follows a header override that adds or removes an action", function()
		-- upvalues: ExpectFunction (upval), declaredWith (copy)
		ExpectFunction((declaredWith({
			headerOverrides = function()
				return {
					{ kind = "remove", id = "buyRobux" },
					{ kind = "add", action = { id = "friends" } }
				}
			end
		}))).toEqual({
			"userInfo",
			"search",
			"notifications",
			"splitPane",
			"friends"
		})
	end)
	ItFunction("lists nothing for a hidden bar", function()
		-- upvalues: ExpectFunction (upval), DeriveHeaderBarModule (upval), Registry (upval)
		ExpectFunction(DeriveHeaderBarModule({ entries = {}, registry = Registry }, false).declaredActions).toEqual({})
	end)
end)