local Parent = script:FindFirstAncestor("AppShell").Parent
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local ResolvePanesModule = require(script.Parent.resolvePanes)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local ShellTestStructureModuleResult = ShellTestStructureModule({
	bar = { "Home", "Chat" },
	support = {
		"GameDetails",
		"Profile",
		"ExperienceDetail",
		"ProfilePlatform"
	},
	roles = {
		Home = { region = "content" },
		Search = { region = "content" }
	},
	pageOptions = {
		ExperienceDetail = { withoutSupportSlot = "expanded" },
		ProfilePlatform = { withoutSupportSlot = "overlay" }
	},
	pages = {
		AppLayoutsModule.page("Settings"),
		AppLayoutsModule.page("Prompt", { presentation = "overlay" })
	}
})

local function entries(Keys)
	local List = {}
	
	for _, key in Keys do
		table.insert(List, {
			kind = "page",
			scope = nil,
			key = key,
			name = string.match(key, "^[^#]+") or key,
			routeParameters = {}
		})
	end
	return List
end

local function resolve(p1, SplitAvailable, p2, p3)
	-- upvalues: ResolvePanesModule (copy), entries (copy), ShellTestStructureModuleResult (copy)
	local P4 = p3 or {}
	
	return ResolvePanesModule({
		entries = entries(p1),
		registry = ShellTestStructureModuleResult.registry,
		roles = ShellTestStructureModuleResult.roles,
		splitAvailable = SplitAvailable,
		hasDefaultSupport = p2 or false,
		isSupportSlotEligible = P4.isSupportSlotEligible,
		isSupportPaneAlwaysExpanded = P4.isSupportPaneAlwaysExpanded,
		isSupportPaneBypassed = P4.isSupportPaneBypassed,
		didHaveSplitAvailable = P4.didHaveSplitAvailable,
		supportExpanded = P4.supportExpanded
	})
end

DescribeFunction("eligibility", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), resolve (copy)
	ItFunction("is eligible when a content route sits under support routes and overlays", function()
		-- upvalues: ExpectFunction (upval), resolve (upval)
		ExpectFunction(resolve({ "Home", "GameDetails", "Prompt" }, true).eligible).toBe(true)
	end)
	ItFunction("is not eligible when the top non-support route declares no role", function()
		-- upvalues: ExpectFunction (upval), resolve (upval)
		ExpectFunction(resolve({ "Home", "GameDetails", "Settings" }, true).eligible).toBe(false)
		ExpectFunction(resolve({ "Chat" }, true).eligible).toBe(false)
	end)
end)
DescribeFunction("split", function()
	-- upvalues: ItFunction (copy), resolve (copy), ExpectFunction (copy)
	ItFunction("puts the top-most run of support routes in the support pane, the route under it in the main pane", function()
		-- upvalues: resolve (upval), ExpectFunction (upval)
		local ResolveResult = resolve({ "Home", "GameDetails", "Profile" }, true)
		ExpectFunction(ResolveResult.mode).toBe("split")
		ExpectFunction(ResolveResult.content).toEqual({ "Home" })
		ExpectFunction(ResolveResult.support).toEqual({ "GameDetails", "Profile" })
		ExpectFunction(ResolveResult.onScreen).toEqual({ "Home", "Profile" })
	end)
	ItFunction("keeps a content route pushed over the support run in the main pane", function()
		-- upvalues: resolve (upval), ExpectFunction (upval)
		local ResolveResult = resolve({ "Home", "GameDetails", "Search" }, true)
		ExpectFunction(ResolveResult.mode).toBe("split")
		ExpectFunction(ResolveResult.content).toEqual({ "Home", "Search" })
		ExpectFunction(ResolveResult.support).toEqual({ "GameDetails" })
		ExpectFunction(ResolveResult.onScreen).toEqual({ "Search", "GameDetails" })
	end)
	ItFunction("splits with no support route only when the host has default support content", function()
		-- upvalues: ExpectFunction (upval), resolve (upval)
		ExpectFunction(resolve({ "Home" }, true).mode).toBe("single")
		local ResolveResult = resolve({ "Home" }, true, true)
		ExpectFunction(ResolveResult.mode).toBe("split")
		ExpectFunction(ResolveResult.support).toEqual({})
	end)
	ItFunction("stacks support routes as normal pages when the window can't split", function()
		-- upvalues: resolve (upval), ExpectFunction (upval)
		local ResolveResult = resolve({ "Home", "GameDetails" }, false, true)
		ExpectFunction(ResolveResult.mode).toBe("single")
		ExpectFunction(ResolveResult.content).toEqual({ "GameDetails" })
		ExpectFunction(ResolveResult.support).toEqual({})
		ExpectFunction(ResolveResult.isFallback).toBe(false)
	end)
	ItFunction("hides the main pane from on-screen while the support pane is expanded", function()
		-- upvalues: resolve (upval), ExpectFunction (upval)
		local ResolveResult = resolve({ "Home", "GameDetails" }, true, true, { supportExpanded = true })
		ExpectFunction(ResolveResult.content).toEqual({ "Home" })
		ExpectFunction(ResolveResult.onScreen).toEqual({ "GameDetails" })
	end)
end)
DescribeFunction("stack fallback", function()
	-- upvalues: ItFunction (copy), resolve (copy), ExpectFunction (copy)
	ItFunction("keeps the content under support routes drawn once split was available and goes away", function()
		-- upvalues: resolve (upval), ExpectFunction (upval)
		local ResolveResult = resolve({ "Home", "GameDetails", "Profile" }, false, true, { didHaveSplitAvailable = true })
		ExpectFunction(ResolveResult.mode).toBe("single")
		ExpectFunction(ResolveResult.isFallback).toBe(true)
		ExpectFunction(ResolveResult.content).toEqual({ "Home", "GameDetails", "Profile" })
		ExpectFunction(ResolveResult.onScreen).toEqual({ "Profile" })
	end)
	ItFunction("draws from a content route pushed over the support run", function()
		-- upvalues: resolve (upval), ExpectFunction (upval)
		local ResolveResult = resolve({ "Home", "GameDetails", "Search" }, false, true, { didHaveSplitAvailable = true })
		ExpectFunction(ResolveResult.isFallback).toBe(true)
		ExpectFunction(ResolveResult.content).toEqual({ "Search" })
	end)
	ItFunction("is not a fallback without support routes", function()
		-- upvalues: ExpectFunction (upval), resolve (upval)
		ExpectFunction(resolve({ "Home", "Settings" }, false, true, { didHaveSplitAvailable = true }).isFallback).toBe(false)
	end)
end)
DescribeFunction("split-pane policy", function()
	-- upvalues: ItFunction (copy), resolve (copy), ExpectFunction (copy)
	ItFunction("opens support routes as pages without the support slot, except withoutSupportSlot = expanded while held expanded", function()
		-- upvalues: resolve (upval), ExpectFunction (upval)
		local config = {
			isSupportSlotEligible = false,
			isSupportPaneAlwaysExpanded = true
		}
		local ResolveResult = resolve({ "Home", "GameDetails" }, true, true, config)
		ExpectFunction(ResolveResult.eligible).toBe(false)
		ExpectFunction(ResolveResult.mode).toBe("single")
		ExpectFunction(ResolveResult.content).toEqual({ "GameDetails" })
		local ResolveResult1 = resolve({ "Home", "ExperienceDetail" }, true, true, config)
		ExpectFunction(ResolveResult1.mode).toBe("split")
		ExpectFunction(ResolveResult1.support).toEqual({ "ExperienceDetail" })
		local ResolveResult2 = resolve({ "Home", "ExperienceDetail" }, true, true, { isSupportSlotEligible = false })
		ExpectFunction(ResolveResult2.mode).toBe("single")
		ExpectFunction(ResolveResult2.content).toEqual({ "ExperienceDetail" })
	end)
	ItFunction("draws support routes as pages in the main pane while they render as pages, still eligible", function()
		-- upvalues: resolve (upval), ExpectFunction (upval)
		local ResolveResult = resolve({ "Home", "GameDetails" }, true, true, { isSupportPaneBypassed = true })
		ExpectFunction(ResolveResult.eligible).toBe(true)
		ExpectFunction(ResolveResult.mode).toBe("split")
		ExpectFunction(ResolveResult.support).toEqual({})
		ExpectFunction(ResolveResult.content).toEqual({ "Home", "GameDetails" })
	end)
	ItFunction("draws a withoutSupportSlot = overlay route over the page below whenever it is not in the support pane", function()
		-- upvalues: resolve (upval), ExpectFunction (upval)
		local list = { "Home", "ProfilePlatform" }
		
		for i, value in {
			noSupportSlot = resolve({ "Home", "ProfilePlatform" }, true, true, { isSupportSlotEligible = false }),
			splitUnavailable = resolve({ "Home", "ProfilePlatform" }, false, true),
			splitLost = resolve({ "Home", "ProfilePlatform" }, false, true, { didHaveSplitAvailable = true }),
			collapsedByPolicy = resolve({ "Home", "ProfilePlatform" }, true, true, { isSupportPaneBypassed = true })
		} do
			ExpectFunction({ i, value.support, value.content, value.onScreen }).toEqual({ i, {}, list, list })
		end
		local ResolveResult = resolve({ "Home", "ProfilePlatform" }, true, true)
		ExpectFunction(ResolveResult.mode).toBe("split")
		ExpectFunction(ResolveResult.content).toEqual({ "Home" })
		ExpectFunction(ResolveResult.support).toEqual({ "ProfilePlatform" })
		ExpectFunction(ResolveResult.onScreen).toEqual({ "Home", "ProfilePlatform" })
	end)
	ItFunction("reports a bypassed support route, an overlay one included, as isSupportBypassed", function()
		-- upvalues: ExpectFunction (upval), resolve (upval)
		local config = { isSupportPaneBypassed = true }
		ExpectFunction(resolve({ "Home", "GameDetails" }, true, false, config).isSupportBypassed).toBe(true)
		ExpectFunction(resolve({ "Home", "ProfilePlatform" }, true, false, config).isSupportBypassed).toBe(true)
		ExpectFunction(resolve({ "Home", "ProfilePlatform" }, true, false).isSupportBypassed).toBe(false)
		ExpectFunction(resolve({ "Home", "ProfilePlatform" }, false, false, config).isSupportBypassed).toBe(false)
	end)
	ItFunction("draws a withoutSupportSlot = overlay route over both panes, the expanded support pane too, and keeps the split under it", function()
		-- upvalues: resolve (upval), ExpectFunction (upval)
		local config = {
			isSupportSlotEligible = false,
			isSupportPaneAlwaysExpanded = true,
			supportExpanded = true
		}
		local ResolveResult = resolve({ "Home", "ExperienceDetail", "ProfilePlatform" }, true, true, config)
		local ResolveResult1 = resolve({ "Home", "ExperienceDetail" }, true, true, config)
		ExpectFunction({
			ResolveResult.mode,
			ResolveResult.content,
			ResolveResult.support,
			ResolveResult.overSplit,
			ResolveResult.onScreen
		}).toEqual({
			"split",
			{ "Home", "ProfilePlatform" },
			{ "ExperienceDetail" },
			{ "ProfilePlatform" },
			{ "ProfilePlatform", "ExperienceDetail" }
		})
		ExpectFunction({
			ResolveResult1.mode,
			ResolveResult1.content,
			ResolveResult1.support,
			ResolveResult1.overSplit,
			ResolveResult1.onScreen
		}).toEqual({
			"split",
			{ "Home" },
			{ "ExperienceDetail" },
			{},
			{ "ExperienceDetail" }
		})
	end)
	ItFunction("keeps every page above a withoutSupportSlot = overlay route over both panes, a support page too", function()
		-- upvalues: resolve (upval), ExpectFunction (upval)
		local ResolveResult = resolve({
			"Home",
			"ExperienceDetail",
			"ProfilePlatform",
			"ExperienceDetail#2"
		}, true, true, {
			isSupportSlotEligible = false,
			isSupportPaneAlwaysExpanded = true,
			supportExpanded = true
		})
		ExpectFunction({
			ResolveResult.mode,
			ResolveResult.content,
			ResolveResult.support,
			ResolveResult.overSplit,
			ResolveResult.onScreen
		}).toEqual({
			"split",
			{ "Home", "ProfilePlatform", "ExperienceDetail#2" },
			{ "ExperienceDetail" },
			{ "ProfilePlatform", "ExperienceDetail#2" },
			{ "ExperienceDetail#2", "ExperienceDetail" }
		})
	end)
end)
DescribeFunction("presentation", function()
	-- upvalues: ItFunction (copy), resolve (copy), ExpectFunction (copy)
	ItFunction("draws overlays over the top-most opaque page, hiding pages below it", function()
		-- upvalues: resolve (upval), ExpectFunction (upval)
		local ResolveResult = resolve({ "Home", "Settings", "Prompt" }, false)
		ExpectFunction(ResolveResult.content).toEqual({ "Settings", "Prompt" })
		ExpectFunction(ResolveResult.onScreen).toEqual({ "Settings", "Prompt" })
	end)
end)