local Parent = script:FindFirstAncestor("AppChrome").Parent
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DeriveHeaderBarModule = require(script.Parent.deriveHeaderBar)
local DeriveReturnAffordanceModule = require(script.Parent.deriveReturnAffordance)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Registry = ShellTestStructureModule({
	bar = { { route = "Home", labelKey = "Nav.Home" } },
	containers = {
		Results = {
			initial = "Top",
			views = { { route = "Top", labelKey = "Top" } }
		},
		Bare = {
			initial = "Only",
			views = { { route = "Only", labelKey = "Only" } }
		}
	},
	pageOptions = {
		Home = { header = { titleKey = "Home" } },
		Results = { header = { titleKey = "Search", leadingAction = "back" } },
		Top = {},
		Bare = {},
		Only = {}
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

local function inputOf(Name, Name1)
	-- upvalues: Registry (copy)
	return {
		active = "view",
		entries = {
			{
				key = "home",
				name = "Home",
				kind = "page",
				routeParameters = {}
			},
			{
				key = "view",
				kind = "page",
				name = Name,
				routeParameters = {}
			}
		},
		registry = Registry,
		headerEntry = {
			key = "container",
			kind = "page",
			name = Name1,
			routeParameters = {}
		}
	}
end

DescribeFunction("a container's view and the return control", function()
	-- upvalues: ItFunction (copy), inputOf (copy), ExpectFunction (copy), DeriveHeaderBarModule (copy), DeriveReturnAffordanceModule (copy)
	ItFunction("shows the container's bar and no return control for a view with no header", function()
		-- upvalues: inputOf (upval), ExpectFunction (upval), DeriveHeaderBarModule (upval), DeriveReturnAffordanceModule (upval)
		local Top = inputOf("Top", "Results")
		ExpectFunction(DeriveHeaderBarModule(Top, false).visible).toBe(true)
		ExpectFunction(DeriveReturnAffordanceModule(Top, false)).toBe(false)
	end)
	ItFunction("shows the return control when neither the view nor its container declares a header", function()
		-- upvalues: inputOf (upval), ExpectFunction (upval), DeriveHeaderBarModule (upval), DeriveReturnAffordanceModule (upval)
		local Only = inputOf("Only", "Bare")
		ExpectFunction(DeriveHeaderBarModule(Only, false).visible).toBe(false)
		ExpectFunction(DeriveReturnAffordanceModule(Only, false)).toBe(true)
	end)
end)