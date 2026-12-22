local Parent = script:FindFirstAncestor("AppPolicy").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local PagesNavigationStructureDefaultsModule = require(Parent.Pages.PagesNavigationStructureDefaults)
local PagesSubtabsModule = require(Parent.Pages.PagesSubtabs)
local SubtabsEnabledModule = require(script.Parent.subtabsEnabled)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function visibleRoutes(List)
	-- upvalues: DefaultHostFlagsModule (copy), PagesSubtabsModule (copy), SubtabsEnabledModule (copy), PagesNavigationStructureDefaultsModule (copy)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagEnableIsChartsInSubTab = false
	DefaultHostFlagsModuleResult.FFlagSubTabHideChartsForNonArgo = false
	DefaultHostFlagsModuleResult.FFlagEnableChartsInFlyout = false
	
	for i, value in List do
		DefaultHostFlagsModuleResult[i] = value
	end
	local EnabledByIdResult = PagesSubtabsModule.enabledById(SubtabsEnabledModule(DefaultHostFlagsModuleResult), {
		HomeDebugSubtab = function(): boolean
			return false
		end
	})
	local List1 = {}
	
	for _, subtab in PagesNavigationStructureDefaultsModule.create({
		HomeDebugSubtab = function(): boolean
			return false
		end
	}).containers.HomeContainer.subtabs do
		if EnabledByIdResult.HomeContainer[subtab.id] ~= false then
			table.insert(List1, subtab.route)
		end
	end
	return List1
end

DescribeFunction("subtabsEnabled", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), visibleRoutes (copy), PagesSubtabsModule (copy), SubtabsEnabledModule (copy), DefaultHostFlagsModule (copy), PagesNavigationStructureDefaultsModule (copy)
	ItFunction("shows For you and Charts by default", function()
		-- upvalues: ExpectFunction (upval), visibleRoutes (upval)
		ExpectFunction((visibleRoutes({}))).toEqual({ "Home", "Games" })
	end)
	ItFunction("shows Charts while FFlagEnableIsChartsInSubTab is off, whatever the other flags say", function()
		-- upvalues: ExpectFunction (upval), visibleRoutes (upval)
		ExpectFunction((visibleRoutes({
			FFlagSubTabHideChartsForNonArgo = true,
			FFlagEnableChartsInFlyout = true
		}))).toEqual({ "Home", "Games" })
	end)
	ItFunction("hides Charts, and only Charts, for the sub-tab experiment's other arms", function()
		-- upvalues: ExpectFunction (upval), visibleRoutes (upval)
		ExpectFunction((visibleRoutes({ FFlagEnableIsChartsInSubTab = true }))).toEqual({ "Home", "Games" })
		ExpectFunction((visibleRoutes({
			FFlagEnableIsChartsInSubTab = true,
			FFlagSubTabHideChartsForNonArgo = true
		}))).toEqual({ "Home" })
		ExpectFunction((visibleRoutes({
			FFlagEnableIsChartsInSubTab = true,
			FFlagEnableChartsInFlyout = true
		}))).toEqual({ "Home" })
	end)
	ItFunction("shows Top, Games and People in the search results container in the declared order", function()
		-- upvalues: PagesSubtabsModule (upval), SubtabsEnabledModule (upval), DefaultHostFlagsModule (upval), PagesNavigationStructureDefaultsModule (upval), ExpectFunction (upval)
		local function HomeDebugSubtab(): boolean
			return false
		end
		
		local EnabledByIdResult = PagesSubtabsModule.enabledById(SubtabsEnabledModule(DefaultHostFlagsModule()), { HomeDebugSubtab = HomeDebugSubtab })
		local List = {}
		
		for _, subtab in PagesNavigationStructureDefaultsModule.create({ HomeDebugSubtab = HomeDebugSubtab }).containers.SearchResultsContainer.subtabs do
			if EnabledByIdResult.SearchResultsContainer[subtab.id] ~= false then
				table.insert(List, subtab.route)
			end
		end
		ExpectFunction(List).toEqual({ "SearchPage", "SearchGamesPage", "SearchPeoplePage" })
	end)
end)