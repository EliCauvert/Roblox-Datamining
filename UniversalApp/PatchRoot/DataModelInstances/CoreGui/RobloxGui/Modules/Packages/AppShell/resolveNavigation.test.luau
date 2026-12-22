local JestGlobalsModule = require(script:FindFirstAncestor("AppShell").Parent.Dev.JestGlobals)
local ResolveNavigationModule = require(script.Parent.resolveNavigation)
local StructureLookupOfModule = require(script.Parent.structureLookupOf)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function _()
	return {
		transient = false,
		parameters = nil,
		hasParent = false,
		promotesTo = nil,
		presentation = nil
	}
end

local config = {
	routes = {
		HomeContainer = {
			transient = false,
			parameters = nil,
			hasParent = false,
			promotesTo = nil,
			presentation = nil
		},
		Home = {
			transient = false,
			parameters = nil,
			hasParent = false,
			promotesTo = nil,
			presentation = nil
		},
		Moments = {
			transient = false,
			parameters = nil,
			hasParent = false,
			promotesTo = nil,
			presentation = nil
		},
		Landing = {
			transient = false,
			parameters = nil,
			hasParent = false,
			promotesTo = nil,
			presentation = nil
		},
		ExperienceDetail = {
			transient = false,
			parameters = nil,
			hasParent = false,
			promotesTo = nil,
			presentation = nil
		},
		DebugSettings = {
			transient = false,
			parameters = nil,
			hasParent = false,
			promotesTo = nil,
			presentation = nil
		}
	},
	parentRoots = {},
	parents = {},
	subtabContainers = {}
}
local config1 = {
	version = 1,
	initial = "HomeContainer",
	bar = {
		{
			id = "homeSubtabs",
			route = "HomeContainer",
			labelKey = "CommonUI.Features.Label.Home",
			icon = "House"
		},
		{
			id = "moments",
			route = "Moments",
			labelKey = "CommonUI.Features.Label.RM",
			icon = "Play"
		}
	},
	containers = {
		HomeContainer = {
			initial = "Home",
			subtabs = {
				{
					id = "home",
					route = "Home",
					labelKey = "CommonUI.Features.Label.ForYou"
				}
			}
		}
	},
	routes = {
		Landing = { contextual = true },
		ExperienceDetail = { region = "support" }
	}
}
DescribeFunction("resolveNavigation", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), ResolveNavigationModule (copy), config1 (copy), StructureLookupOfModule (copy), config (copy)
	ItFunction("resolves each declared role, and a push for everything else", function()
		-- upvalues: ExpectFunction (upval), ResolveNavigationModule (upval), config1 (upval), StructureLookupOfModule (upval), config (upval)
		ExpectFunction(ResolveNavigationModule(config1, StructureLookupOfModule(config1), config, "Home")).toEqual({
			kind = "switchView",
			container = "HomeContainer",
			view = "Home",
			isPushed = false
		})
		ExpectFunction(ResolveNavigationModule(config1, StructureLookupOfModule(config1), config, "Moments")).toEqual({ kind = "switchScreen", screen = "Moments" })
		ExpectFunction(ResolveNavigationModule(config1, StructureLookupOfModule(config1), config, "Landing")).toEqual({ kind = "enterContextual", screen = "Landing" })
		ExpectFunction(ResolveNavigationModule(config1, StructureLookupOfModule(config1), config, "ExperienceDetail")).toEqual({ kind = "push", region = "support" })
		ExpectFunction(ResolveNavigationModule(config1, StructureLookupOfModule(config1), config, "DebugSettings")).toEqual({ kind = "push", region = "content" })
		ExpectFunction(ResolveNavigationModule(config1, StructureLookupOfModule(config1), config, "Avatar")).toEqual({ kind = "unknown" })
		local Copy = table.clone(config1.bar)
		table.insert(Copy, {
			id = "debugSettings",
			route = "DebugSettings",
			labelKey = "LuaAppsNext.DebugSettings.Title",
			icon = "Gear"
		})
		local Copy1 = table.clone(config1)
		Copy1.bar = Copy
		ExpectFunction(ResolveNavigationModule(Copy1, StructureLookupOfModule(Copy1), config, "DebugSettings")).toEqual({ kind = "switchScreen", screen = "DebugSettings" })
	end)
end)