local Parent = script:FindFirstAncestor("AppPolicy").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local PagesNavigationStructureDefaultsModule = require(Parent.Pages.PagesNavigationStructureDefaults)
local PagesTabsModule = require(Parent.Pages.PagesTabs)
local TabsEnabledModule = require(script.Parent.tabsEnabled)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function entries(...)
	return { ... }
end

local config = {
	CanViewBuild = true,
	CanSeeChatTab2 = true,
	MomentsFeatureList = entries("moments_access")
}

local function experiments(p1)
	return {
		policy = function(p2)
			-- upvalues: p1 (copy)
			return p1[p2]
		end,
		logExposure = function() end,
		policyUserId = function()
			return nil
		end,
		variant = function()
			return nil
		end
	}
end

local function _(List)
	-- upvalues: DefaultHostFlagsModule (copy)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagArgoEnableMoments = true
	DefaultHostFlagsModuleResult.FFlagMeTabRightOfPartyBottomNav = false
	DefaultHostFlagsModuleResult.FFlagEnableBuildTabOverride = false
	DefaultHostFlagsModuleResult.FFlagAppNavMyStatsTab3 = false
	
	for i, value in List do
		DefaultHostFlagsModuleResult[i] = value
	end
	return DefaultHostFlagsModuleResult
end

local function visibleWith(p1)
	-- upvalues: SignalsModule (copy), PagesNavigationStructureDefaultsModule (copy), CreateVisibleTabsModule (copy)
	local List = {}
	local List1 = {}
	
	for _, value in CreateVisibleTabsModule(SignalsModule.createComputed(function()
		-- upvalues: PagesNavigationStructureDefaultsModule (upval)
		return PagesNavigationStructureDefaultsModule.create({
			HomeDebugSubtab = function(): boolean
				return false
			end
		})
	end), function(p2)
		-- upvalues: p1 (copy)
		return p1(p2.id)
	end)(false) do
		table.insert(List, value.route)
		
		if value.secondary then
			table.insert(List1, value.route)
		end
	end
	return List, List1
end

local function tabsOn(p2, p3, List)
	-- upvalues: PagesTabsModule (copy), TabsEnabledModule (copy), experiments (copy), DefaultHostFlagsModule (copy), visibleWith (copy)
	local EnabledByIdFunction = PagesTabsModule.enabledById
	local ExperimentsResult = experiments(p3)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagArgoEnableMoments = true
	DefaultHostFlagsModuleResult.FFlagMeTabRightOfPartyBottomNav = false
	DefaultHostFlagsModuleResult.FFlagEnableBuildTabOverride = false
	DefaultHostFlagsModuleResult.FFlagAppNavMyStatsTab3 = false
	
	for i, value in List do
		DefaultHostFlagsModuleResult[i] = value
	end
	local EnabledByIdResult = EnabledByIdFunction(TabsEnabledModule(ExperimentsResult, p2, DefaultHostFlagsModuleResult))
	
	return visibleWith(function(p4): boolean
		-- upvalues: EnabledByIdResult (copy)
		return EnabledByIdResult[p4] ~= false
	end)
end

local config1 = { FFlagAppNavMyStatsTab3 = true }
DescribeFunction("tabsEnabled", function()
	-- upvalues: ItFunction (copy), tabsOn (copy), config (copy), config1 (copy), ExpectFunction (copy), DescribeFunction (copy), entries (copy), Callback (copy), visibleWith (copy)
	ItFunction("shows Home, Moments, Avatar, Build and Chat by default", function()
		-- upvalues: tabsOn (upval), config (upval), config1 (upval), ExpectFunction (upval)
		local Desktop, Desktop2 = tabsOn("Desktop", config, config1)
		ExpectFunction(Desktop).toEqual({
			"HomeContainer",
			"Moments",
			"AvatarExperienceRoot",
			"Build",
			"Chat"
		})
		ExpectFunction(Desktop2).toEqual({})
	end)
	ItFunction("moves Avatar after Chat in the Me-tab order experiment", function()
		-- upvalues: tabsOn (upval), config (upval), ExpectFunction (upval)
		local Desktop, Desktop2 = tabsOn("Desktop", config, {
			FFlagAppNavMyStatsTab3 = true,
			FFlagMeTabRightOfPartyBottomNav = true
		})
		ExpectFunction(Desktop).toEqual({
			"HomeContainer",
			"Moments",
			"Build",
			"Chat",
			"AvatarExperienceRoot"
		})
		ExpectFunction(Desktop2).toEqual({})
	end)
	ItFunction("shows Home, Avatar and Chat on the ten-foot interface, whatever the order experiment and Build flags", function()
		-- upvalues: tabsOn (upval), config (upval), ExpectFunction (upval)
		local Console, Console2 = tabsOn("Console", config, {
			FFlagAppNavMyStatsTab3 = true,
			FFlagMeTabRightOfPartyBottomNav = true,
			FFlagEnableBuildTabOverride = true
		})
		ExpectFunction(Console).toEqual({ "HomeContainer", "AvatarExperienceRoot", "Chat" })
		ExpectFunction(Console2).toEqual({})
	end)
	ItFunction("shows Home and Chat with Avatar apart on the VR app", function()
		-- upvalues: tabsOn (upval), config (upval), ExpectFunction (upval)
		local VR, VR2 = tabsOn("VR", config, {
			FFlagAppNavMyStatsTab3 = true,
			FFlagMeTabRightOfPartyBottomNav = true,
			FFlagEnableBuildTabOverride = true
		})
		ExpectFunction(VR).toEqual({ "HomeContainer", "Chat", "AvatarExperienceRoot" })
		ExpectFunction(VR2).toEqual({ "AvatarExperienceRoot" })
	end)
	ItFunction("shows Build for its override or for the stats flag with CanViewBuild, and Chat for CanSeeChatTab2", function()
		-- upvalues: ExpectFunction (upval), tabsOn (upval), config1 (upval)
		ExpectFunction((tabsOn("Desktop", {}, { FFlagEnableBuildTabOverride = true }))).toEqual({ "HomeContainer", "AvatarExperienceRoot", "Build" })
		ExpectFunction((tabsOn("Desktop", { CanViewBuild = true }, {}))).toEqual({ "HomeContainer", "AvatarExperienceRoot" })
		ExpectFunction((tabsOn("Desktop", { CanSeeChatTab2 = true }, config1))).toEqual({ "HomeContainer", "AvatarExperienceRoot", "Chat" })
	end)
	DescribeFunction("Moments", function()
		-- upvalues: entries (upval), ItFunction (upval), ExpectFunction (upval), tabsOn (upval), config (upval)
		local list = { "HomeContainer", "AvatarExperienceRoot" }
		local list1 = { "HomeContainer", "Moments", "AvatarExperienceRoot" }
		local config1 = { MomentsFeatureList = entries("moments_access") }
		ItFunction("hides without the experiment flag, even with moments_access", function()
			-- upvalues: ExpectFunction (upval), tabsOn (upval), config1 (copy), list (copy)
			ExpectFunction((tabsOn("Desktop", config1, { FFlagArgoEnableMoments = false }))).toEqual(list)
		end)
		ItFunction("hides without moments_access in the policy list, or without the policy", function()
			-- upvalues: ExpectFunction (upval), tabsOn (upval), entries (upval), list (copy)
			ExpectFunction((tabsOn("Desktop", { MomentsFeatureList = entries("moments_creation") }, {}))).toEqual(list)
			ExpectFunction((tabsOn("Desktop", {}, {}))).toEqual(list)
		end)
		ItFunction("shows with the experiment flag and moments_access", function()
			-- upvalues: ExpectFunction (upval), tabsOn (upval), config1 (copy), list1 (copy)
			ExpectFunction((tabsOn("Desktop", config1, {}))).toEqual(list1)
		end)
		ItFunction("hides for a policy that is not a list", function()
			-- upvalues: ExpectFunction (upval), tabsOn (upval), list (copy)
			ExpectFunction((tabsOn("Desktop", { MomentsFeatureList = true }, {}))).toEqual(list)
		end)
		ItFunction("shows with the force flag and no policy, still behind the experiment flag", function()
			-- upvalues: ExpectFunction (upval), tabsOn (upval), list1 (copy), list (copy)
			ExpectFunction((tabsOn("Desktop", {}, { FFlagDebugForceEnableMoments = true }))).toEqual(list1)
			ExpectFunction((tabsOn("Desktop", {}, {
				FFlagDebugForceEnableMoments = true,
				FFlagArgoEnableMoments = false
			}))).toEqual(list)
		end)
		ItFunction("replaces the policy list with the debug comma list, both ways", function()
			-- upvalues: ExpectFunction (upval), tabsOn (upval), config1 (copy), list (copy), list1 (copy)
			ExpectFunction((tabsOn("Desktop", config1, { FStringDebugMomentsFeatureList = "moments_creation,x" }))).toEqual(list)
			ExpectFunction((tabsOn("Desktop", {}, { FStringDebugMomentsFeatureList = "x,moments_access" }))).toEqual(list1)
		end)
		ItFunction("never shows on the ten-foot interface or the VR app, whatever the gates", function()
			-- upvalues: ExpectFunction (upval), tabsOn (upval), config (upval)
			local config1 = { FFlagDebugForceEnableMoments = true }
			ExpectFunction((tabsOn("Console", config, config1))).toEqual({ "HomeContainer", "AvatarExperienceRoot", "Chat" })
			ExpectFunction((tabsOn("VR", config, config1))).toEqual({ "HomeContainer", "Chat", "AvatarExperienceRoot" })
		end)
	end)
	ItFunction("never shows one route twice: with every entry enabled the first of each route stays and the rest are reported", function()
		-- upvalues: Callback (upval), visibleWith (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local VisibleWithResult, VisibleWithResult2 = visibleWith(function(): boolean
			return true
		end)
		ExpectFunction(VisibleWithResult).toEqual({
			"HomeContainer",
			"Moments",
			"AvatarExperienceRoot",
			"Build",
			"Chat"
		})
		ExpectFunction(VisibleWithResult2).toEqual({})
		ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(2)
	end)
end)