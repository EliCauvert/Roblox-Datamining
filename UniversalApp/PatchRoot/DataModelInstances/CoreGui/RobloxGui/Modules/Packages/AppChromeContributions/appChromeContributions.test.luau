local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local SignalsModule = require(Parent.Signals)
local CreateModule = require(Parent.AppChromeContributions.create)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateFoundationChromeMetricsModule = require(Parent.FoundationChrome.createFoundationChromeMetrics)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(JestGlobalsModule.afterEach)
local config = {
	BannerContainer = {
		position = "headerBelowRow",
		source = "lua-apps src/internal/LuaApp/Modules/LuaApp/Components/TopBar/TopBarContainer.lua:954,1150"
	},
	HomeSubTabs = {
		position = "subtab",
		source = "lua-apps src/internal/Personalization/Modules/Personalization/HomeContainer/HomeContainerPage.lua:490-510"
	},
	AppTopBannerContainer = {
		position = "screenTop",
		source = "lua-apps src/internal/LuaApp/Modules/LuaApp/Components/AppTopBannerContainer.lua:37-91"
	},
	AppStickyShortcutBar = {
		position = "screenBottom",
		source = "lua-apps modules/roblox-app/app-shortcut-bar/src/Components/AppStickyShortcutBar/AppStickyShortcutBar.lua:20-43"
	},
	FlyoutHamburgerButton = {
		position = "navigationLeading",
		source = "lua-apps modules/core-ui/flyout-side-panel/src/Components/FlyoutHamburgerButton.lua:69"
	},
	StudioCTAIcon = {
		position = "navigationTrailing",
		source = "lua-apps modules/roblox-app/app-nav-bar/src/Components/StudioCTAIcon.lua:48"
	}
}
DescribeFunction("feature positions", function()
	-- upvalues: ItFunction (copy), config (copy), ExpectFunction (copy)
	ItFunction("gives each lua-apps feature its own position", function()
		-- upvalues: config (upval), ExpectFunction (upval)
		local Count = 0
		local t = {}
		
		for _, value in config do
			Count += 1
			ExpectFunction(t[value.position]).toBe(nil)
			t[value.position] = true
		end
		ExpectFunction(Count).toBe(6)
	end)
end)

local function _(Transients)
	-- upvalues: ShellTestStructureModule (copy)
	return ShellTestStructureModule({ bar = { "Home" }, transients = Transients }).registry
end

DescribeFunction("create", function()
	-- upvalues: ItFunction (copy), Callback (copy), CreateModule (copy), ShellTestStructureModule (copy), CreateFoundationChromeMetricsModule (copy), config (copy), ExpectFunction (copy), Parent (copy), SignalsModule (copy), AppLayoutsModule (copy)
	ItFunction("has every position and reserves only what the stores and token heights give", function()
		-- upvalues: Callback (upval), CreateModule (upval), ShellTestStructureModule (upval), CreateFoundationChromeMetricsModule (upval), config (upval), ExpectFunction (upval)
		local _, CallbackResult2 = Callback()
		local Module = CreateModule(ShellTestStructureModule({ bar = { "Home" }, transients = {} }).registry, CreateFoundationChromeMetricsModule(CallbackResult2))
		
		for _, value in config do
			ExpectFunction(Module[value.position]).never.toBe(nil)
		end
		ExpectFunction(Module.screenTop.getHeight(false)).toBe(0)
		ExpectFunction(Module.headerBelowRow.getHeight(false)).toBe(0)
		ExpectFunction(Module.screenBottom.getHeight(false)).toBe(48 * CallbackResult2.getTokenScale(false))
		ExpectFunction(Module.subtab.getHeight(false)).toBe(48 * CallbackResult2.getTokenScale(false))
	end)
	ItFunction("reserves the top banner's declared height while it shows and the shown banner kinds' heights", function()
		-- upvalues: Callback (upval), CreateModule (upval), ShellTestStructureModule (upval), CreateFoundationChromeMetricsModule (upval), Parent (upval), ExpectFunction (upval), SignalsModule (upval)
		local _, CallbackResult2 = Callback()
		local Module = CreateModule(ShellTestStructureModule({ bar = { "Home" }, transients = {} }).registry, CreateFoundationChromeMetricsModule(CallbackResult2))
		require(Parent.AppBanners.Generated.StateStores.AppTopBannerStateStore).get().setAppTopBanner(true, "ActiveSquad", nil, 56)
		ExpectFunction(Module.screenTop.getHeight(false)).toBe(56)
		require(Parent.AppBanners.Generated.StateStores.AppTopBannerStateStore).get().setAppTopBanner(false)
		ExpectFunction(Module.screenTop.getHeight(false)).toBe(0)
		require(Parent.AppBanners.Generated.StateStores.BannerContainerStateStore).get().register("securityPrompt", {
			getShown = SignalsModule.createSignal(true),
			getHeight = function(): number
				return 48
			end
		})
		ExpectFunction(Module.headerBelowRow.getHeight(false)).toBe(48)
	end)
	ItFunction("policy default: ShowStudioCTA (unset is off; shows the Studio CTA only while true; AppFeaturePolicies.lua:208)", function()
		-- upvalues: Callback (upval), CreateModule (upval), ShellTestStructureModule (upval), CreateFoundationChromeMetricsModule (upval), ExpectFunction (upval)
		local _, CallbackResult2 = Callback()
		ExpectFunction(CreateModule(ShellTestStructureModule({ bar = { "Home" }, transients = {} }).registry, CreateFoundationChromeMetricsModule(CallbackResult2)).navigationTrailing.getShown(false)).toBe(false)
		Callback(nil, { policies = { ShowStudioCTA = true } })
		ExpectFunction(CreateModule(ShellTestStructureModule({ bar = { "Home" }, transients = {} }).registry, CreateFoundationChromeMetricsModule(CallbackResult2)).navigationTrailing.getShown(false)).toBe(true)
	end)
	ItFunction("follows a ShowStudioCTA write in the rail's computed", function()
		-- upvalues: Callback (upval), CreateModule (upval), ShellTestStructureModule (upval), CreateFoundationChromeMetricsModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local CallbackResult, CallbackResult2 = Callback()
		local Module = CreateModule(ShellTestStructureModule({ bar = { "Home" }, transients = {} }).registry, CreateFoundationChromeMetricsModule(CallbackResult2))
		local Computed = SignalsModule.createComputed(function(p1)
			-- upvalues: Module (copy)
			return Module.navigationTrailing.getShown(p1)
		end)
		ExpectFunction(Computed(false)).toBe(false)
		CallbackResult.set.policies({ ShowStudioCTA = true })
		ExpectFunction(Computed(false)).toBe(true)
	end)
	ItFunction("shows the NavigationDrawer trigger only while the registry declares a drawer route", function()
		-- upvalues: Callback (upval), CreateModule (upval), ShellTestStructureModule (upval), CreateFoundationChromeMetricsModule (upval), ExpectFunction (upval), AppLayoutsModule (upval)
		local _, CallbackResult2 = Callback()
		ExpectFunction(CreateModule(ShellTestStructureModule({ bar = { "Home" }, transients = {} }).registry, CreateFoundationChromeMetricsModule(CallbackResult2)).navigationLeading.getShown(false)).toBe(false)
		ExpectFunction(CreateModule(ShellTestStructureModule({
			bar = { "Home" },
			transients = {
				AppLayoutsModule.transient("NavigationDrawer", { isAppWide = true, drawer = {} })
			}
		}).registry, CreateFoundationChromeMetricsModule(CallbackResult2)).navigationLeading.getShown(false)).toBe(true)
	end)
end)