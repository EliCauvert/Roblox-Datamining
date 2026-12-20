local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ValidateNavigationStructureModule = require(script.Parent.Generated.validateNavigationStructure)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local RegistryIndexOfModule = require(script.Parent.registryIndexOf)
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
		Home = {
			transient = false,
			parameters = nil,
			hasParent = false,
			promotesTo = nil,
			presentation = nil
		},
		Games = {
			transient = false,
			parameters = nil,
			hasParent = false,
			promotesTo = nil,
			presentation = nil
		},
		HomeContainer = {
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
	initial = "HomeContainer",
	version = ValidateNavigationStructureModule.VERSION,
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
			icon = "Play",
			retap = "none"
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
				},
				{
					id = "charts",
					route = "Games",
					labelKey = "CommonUI.Features.Label.Charts"
				}
			}
		}
	},
	routes = { Landing = { contextual = true } }
}
DescribeFunction("validateNavigationStructure", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), ValidateNavigationStructureModule (copy), config1 (copy), config (copy), AppLayoutsModule (copy), RegistryIndexOfModule (copy)
	ItFunction("accepts the defaults and a patch that adds a bar entry for a registered page", function()
		-- upvalues: ExpectFunction (upval), ValidateNavigationStructureModule (upval), config1 (upval), config (upval)
		ExpectFunction(ValidateNavigationStructureModule.validate(config1, config).ok).toBe(true)
		local Copy = table.clone(config1.bar)
		table.insert(Copy, {
			id = "debugSettings",
			route = "DebugSettings",
			labelKey = "LuaAppsNext.DebugSettings.Title",
			icon = "Gear"
		})
		local MergeResult = ValidateNavigationStructureModule.merge(config1, { version = 1, bar = Copy })
		ExpectFunction(MergeResult.containers).toBe(config1.containers)
		ExpectFunction(ValidateNavigationStructureModule.validate(MergeResult, config).ok).toBe(true)
	end)
	ItFunction("refuses an unregistered route, a view on the bar and a lost initial, naming each", function()
		-- upvalues: ValidateNavigationStructureModule (upval), config1 (upval), config (upval), ExpectFunction (upval)
		local ValidateResult = ValidateNavigationStructureModule.validate(ValidateNavigationStructureModule.merge(config1, {
			version = 1,
			bar = {
				{
					id = "moments",
					route = "Moments",
					labelKey = "CommonUI.Features.Label.RM",
					icon = "Play"
				},
				{
					id = "home",
					route = "Home",
					labelKey = "CommonUI.Features.Label.Home",
					icon = "House"
				},
				{
					id = "avatar",
					route = "Avatar",
					labelKey = "CommonUI.Features.Label.Avatar",
					icon = "Person"
				}
			}
		}), config)
		ExpectFunction(ValidateResult.ok).toBe(false)
		ExpectFunction(ValidateResult.problems).toEqual({
			"bar[3] names Avatar, which is not a navigable route in this app's registry",
			"initial HomeContainer is not a bar entry",
			"containers.HomeContainer: view Home is a bar entry; a view is not a tab"
		})
	end)
	ItFunction("refuses a decoded override whose bar entry carries a visibility field", function()
		-- upvalues: ValidateNavigationStructureModule (upval), ExpectFunction (upval)
		local DecodeResult, DecodeResult2 = ValidateNavigationStructureModule.decode({
			version = 1,
			bar = {
				{
					id = "home",
					route = "Home",
					labelKey = "CommonUI.Features.Label.Home",
					icon = "House",
					visibility = "x"
				}
			}
		})
		ExpectFunction(DecodeResult).toBeNil()
		ExpectFunction(DecodeResult2).toBe("override.bar[1].visibility is not a bar field")
	end)
	ItFunction("an override with a bar entry on a parented page returns the problem and does not throw", function()
		-- upvalues: AppLayoutsModule (upval), ValidateNavigationStructureModule (upval), RegistryIndexOfModule (upval), ExpectFunction (upval)
		local config = {
			initial = "Home",
			version = ValidateNavigationStructureModule.VERSION,
			bar = {
				{
					id = "home",
					route = "Home",
					labelKey = "CommonUI.Features.Label.Home",
					icon = "House"
				}
			},
			containers = {},
			routes = {}
		}
		local RegistryIndexOfModuleResult = RegistryIndexOfModule(AppLayoutsModule.root({
			pages = {
				AppLayoutsModule.page("Home"),
				AppLayoutsModule.page("Detail", { parent = "Home" })
			}
		}), config)
		ExpectFunction(RegistryIndexOfModuleResult.routes.Detail.hasParent).toBe(true)
		ExpectFunction(RegistryIndexOfModuleResult.routes.Home.hasParent).toBe(false)
		ExpectFunction(ValidateNavigationStructureModule.validate(config, RegistryIndexOfModuleResult).ok).toBe(true)
		local Copy = table.clone(config.bar)
		table.insert(Copy, {
			id = "detail",
			route = "Detail",
			labelKey = "CommonUI.Features.Label.Home",
			icon = "House"
		})
		local Success, Result = pcall(ValidateNavigationStructureModule.validate, ValidateNavigationStructureModule.merge(config, { version = 1, bar = Copy }), RegistryIndexOfModuleResult)
		ExpectFunction(Success).toBe(true)
		ExpectFunction(Result.ok).toBe(false)
		ExpectFunction(Result.problems).toEqual({
			"route Detail is a view or a bar entry, the root of its chain; remove \"route.parent\""
		})
	end)
end)