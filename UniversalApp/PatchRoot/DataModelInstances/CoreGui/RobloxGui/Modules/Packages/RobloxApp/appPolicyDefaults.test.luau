local Parent = script:FindFirstAncestor("RobloxApp").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local v1 = nil
local None = Enum.Platform.None
local Flag = false
local GetServiceFunction = game.GetService

local function proxyOf(p1, p2)
	-- upvalues: GetServiceFunction (copy)
	local Service = GetServiceFunction(game, p1)
	
	return (setmetatable(p2, {
		__index = function(_, p3)
			-- upvalues: Service (copy)
			local Entry = Service[p3]
			
			return if type(Entry) == "function" then function(_, ...)
				-- upvalues: Entry (copy), Service (upval)
				return Entry(Service, ...)
			end else Entry
		end
	}))
end

Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
	-- upvalues: v1 (ref), proxyOf (copy), None (ref), Flag (ref), GetServiceFunction (copy)
	return if p1 == "MemStorageService" then {
		GetItem = function(_, _)
			-- upvalues: v1 (upval)
			return v1 or ""
		end
	} elseif p1 == "RunService" then proxyOf("RunService", {
		IsStudio = function(): boolean
			return false
		end
	}) elseif p1 == "UserInputService" then proxyOf("UserInputService", {
		GetPlatform = function()
			-- upvalues: None (upval)
			return None
		end
	}) elseif p1 == "VRService" then proxyOf("VRService", {
		IsVRAppBuild = function()
			-- upvalues: Flag (upval)
			return Flag
		end
	}) else GetServiceFunction(game, p1)
end)
local HttpService = GetServiceFunction(game, "HttpService")
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local RecordedAppPolicyBodyModule = require(Parent.RobloxAppHost.recordedAppPolicyBody)
local CreateChromePolicyModule = require(Parent.AppPolicy.createChromePolicy)
local GetScrollAwayEnabledModule = require(Parent.AppPolicy.getScrollAwayEnabled)
local MomentsFeatureListModule = require(Parent.AppPolicy.momentsFeatureList)
local TabsEnabledModule = require(Parent.AppPolicy.tabsEnabled)
local ForcedThemeNameModule = require(Parent.AppThemeKeys.forcedThemeName)
local ReadThemeAccessModule = require(Parent.AppThemeKeys.readThemeAccess)
local ResolveDefaultColorModeModule = require(Parent.AppThemeKeys.resolveDefaultColorMode)
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local WebViewsSupportedModule = require(Parent.Host.webViewsSupported)
local CreatePolicySourceModule = require(Parent.AppSdui.ClientSources.createPolicySource)
local SduiPolicyKeysModule = require(Parent.AppSdui.Generated.SduiPolicyKeys)
local Data = HttpService:JSONDecode(RecordedAppPolicyBodyModule)

local function _(p1)
	-- upvalues: v1 (ref), RecordedAppPolicyBodyModule (copy), CreateTestRobloxAppHostModule (copy), RuntimeHostModule (copy)
	v1 = if p1 then RecordedAppPolicyBodyModule else nil
	local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({ readsEnginePolicy = true })
	RuntimeHostModule.setRuntimeHost(TestRobloxAppHostModule)
	
	return TestRobloxAppHostModule
end

AfterEachFunction(function()
	-- upvalues: RuntimeHostModule (copy)
	RuntimeHostModule.setRuntimeHost(nil)
end)

local function context()
	return {
		headerEntries = {},
		supportPaneMode = function(): string
			return "collapsed"
		end,
		canSplit = function(): boolean
			return true
		end,
		preferredInput = function(): string
			return "Pointer"
		end
	}
end

local _ = function(p1)
	-- upvalues: TabsEnabledModule (copy)
	local Copy = table.clone(p1.flags)
	Copy.FFlagAppNavMyStatsTab3 = true
	Copy.FFlagArgoEnableMoments = true
	Copy.FFlagEnableBuildTabOverride = false
	Copy.FFlagDebugForceEnableMoments = false
	
	return TabsEnabledModule(p1.experiments, "Desktop", Copy)
end

DescribeFunction("app policy defaults", function()
	-- upvalues: ItFunction (copy), CreateChromePolicyModule (copy), context (copy), ExpectFunction (copy), v1 (ref), RecordedAppPolicyBodyModule (copy), CreateTestRobloxAppHostModule (copy), RuntimeHostModule (copy), Data (copy), DefaultHostFlagsModule (copy), HttpService (copy), None (ref), Flag (ref), GetScrollAwayEnabledModule (copy), TabsEnabledModule (copy), MomentsFeatureListModule (copy), CreateTestDisplayStoreModule (copy), WebViewsSupportedModule (copy), ForcedThemeNameModule (copy), ReadThemeAccessModule (copy), Parent (copy), ResolveDefaultColorModeModule (copy)
	ItFunction("policy default: SearchBar", function()
		-- upvalues: CreateChromePolicyModule (upval), context (upval), ExpectFunction (upval), v1 (upval), RecordedAppPolicyBodyModule (upval), CreateTestRobloxAppHostModule (upval), RuntimeHostModule (upval), Data (upval)
		local function v31(p1)
			-- upvalues: CreateChromePolicyModule (upval), context (upval)
			return CreateChromePolicyModule(p1.experiments).isActionAvailable("search", context(), false)
		end
		
		v1 = RecordedAppPolicyBodyModule
		local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({ readsEnginePolicy = true })
		RuntimeHostModule.setRuntimeHost(TestRobloxAppHostModule)
		ExpectFunction(v31(TestRobloxAppHostModule)).toBe(Data.SearchBar == true)
		v1 = nil
		local TestRobloxAppHostModule1 = CreateTestRobloxAppHostModule({ readsEnginePolicy = true })
		RuntimeHostModule.setRuntimeHost(TestRobloxAppHostModule1)
		ExpectFunction(v31(TestRobloxAppHostModule1)).toBe(false)
	end)
	ItFunction("policy default: Notifications", function()
		-- upvalues: CreateChromePolicyModule (upval), context (upval), ExpectFunction (upval), v1 (upval), RecordedAppPolicyBodyModule (upval), CreateTestRobloxAppHostModule (upval), RuntimeHostModule (upval), Data (upval)
		local function v34(p1)
			-- upvalues: CreateChromePolicyModule (upval), context (upval)
			return CreateChromePolicyModule(p1.experiments).isActionAvailable("notifications", context(), false)
		end
		
		v1 = RecordedAppPolicyBodyModule
		local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({ readsEnginePolicy = true })
		RuntimeHostModule.setRuntimeHost(TestRobloxAppHostModule)
		ExpectFunction(v34(TestRobloxAppHostModule)).toBe(Data.Notifications == true)
		v1 = nil
		local TestRobloxAppHostModule1 = CreateTestRobloxAppHostModule({ readsEnginePolicy = true })
		RuntimeHostModule.setRuntimeHost(TestRobloxAppHostModule1)
		ExpectFunction(v34(TestRobloxAppHostModule1)).toBe(false)
	end)
	ItFunction("policy default: notificationsCanAccessStream", function()
		-- upvalues: v1 (upval), DefaultHostFlagsModule (upval), CreateTestRobloxAppHostModule (upval), RuntimeHostModule (upval), CreateChromePolicyModule (upval), context (upval), Data (upval), ExpectFunction (upval), HttpService (upval), RecordedAppPolicyBodyModule (upval)
		local function available(RecordedAppPolicyBodyModule)
			-- upvalues: v1 (upval), DefaultHostFlagsModule (upval), CreateTestRobloxAppHostModule (upval), RuntimeHostModule (upval), CreateChromePolicyModule (upval), context (upval)
			v1 = RecordedAppPolicyBodyModule
			local Copy = table.clone(DefaultHostFlagsModule())
			Copy.FFlagNotificationsComplianceShouldRestrictStream = true
			local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({ readsEnginePolicy = true, flags = Copy })
			RuntimeHostModule.setRuntimeHost(TestRobloxAppHostModule)
			
			return CreateChromePolicyModule(TestRobloxAppHostModule.experiments).isActionAvailable("notifications", context(), false)
		end
		
		local Copy = table.clone(Data)
		Copy.Notifications = true
		Copy.notificationsCanAccessStream = nil
		ExpectFunction(available(HttpService:JSONEncode(Copy))).toBe(true)
		ExpectFunction(available(RecordedAppPolicyBodyModule)).toBe(Data.Notifications == true and Data.notificationsCanAccessStream ~= true)
		ExpectFunction(available(nil)).toBe(false)
	end)
	ItFunction("policy default: UseGridPageLayout", function()
		-- upvalues: CreateChromePolicyModule (upval), context (upval), ExpectFunction (upval), Data (upval), None (upval), Flag (upval), v1 (upval), RecordedAppPolicyBodyModule (upval), CreateTestRobloxAppHostModule (upval), RuntimeHostModule (upval)
		local function userInfoShown(p1)
			-- upvalues: CreateChromePolicyModule (upval), context (upval)
			return CreateChromePolicyModule(p1.experiments, p1.device).isActionAvailable("userInfo", context(), false)
		end
		
		ExpectFunction(Data.UseGridPageLayout).toBeNil()
		
		for _, value in {
			{ Enum.Platform.Windows, false, true },
			{ Enum.Platform.OSX, false, true },
			{ Enum.Platform.UWP, false, true },
			{ Enum.Platform.IOS, false, false },
			{ Enum.Platform.Android, false, false },
			{ Enum.Platform.None, false, false },
			{ Enum.Platform.IOS, true, true }
		} do
			None = value[1]
			Flag = value[2]
			
			for _, value1 in { true, false } do
				v1 = if value1 then RecordedAppPolicyBodyModule else nil
				local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({ readsEnginePolicy = true })
				RuntimeHostModule.setRuntimeHost(TestRobloxAppHostModule)
				ExpectFunction(TestRobloxAppHostModule.device.defaultsToGridPageLayout()).toBe(value[3])
				ExpectFunction(userInfoShown(TestRobloxAppHostModule)).toBe(value[3])
			end
		end
		None = Enum.Platform.None
		Flag = false
	end)
	ItFunction("policy default: GamesPageCreationCenterTitle", function()
		-- upvalues: CreateChromePolicyModule (upval), ExpectFunction (upval), v1 (upval), RecordedAppPolicyBodyModule (upval), CreateTestRobloxAppHostModule (upval), RuntimeHostModule (upval), Data (upval)
		local config = {
			titleKey = "Declared",
			policyTitle = {
				policy = "GamesPageCreationCenterTitle",
				titleKey = "Policy"
			}
		}
		
		local function v44(p1)
			-- upvalues: CreateChromePolicyModule (upval), config (copy)
			return CreateChromePolicyModule(p1.experiments).getTitleKey(config, false)
		end
		
		v1 = RecordedAppPolicyBodyModule
		local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({ readsEnginePolicy = true })
		RuntimeHostModule.setRuntimeHost(TestRobloxAppHostModule)
		ExpectFunction(v44(TestRobloxAppHostModule)).toBe(if Data.GamesPageCreationCenterTitle == true then "Policy" else "Declared")
		v1 = nil
		local TestRobloxAppHostModule1 = CreateTestRobloxAppHostModule({ readsEnginePolicy = true })
		RuntimeHostModule.setRuntimeHost(TestRobloxAppHostModule1)
		ExpectFunction(v44(TestRobloxAppHostModule1)).toBe("Declared")
	end)
	ItFunction("policy default: AppIaScrollAwayEnabled", function()
		-- upvalues: ExpectFunction (upval), Data (upval), GetScrollAwayEnabledModule (upval), v1 (upval), RecordedAppPolicyBodyModule (upval), CreateTestRobloxAppHostModule (upval), RuntimeHostModule (upval)
		ExpectFunction(Data.AppIaScrollAwayEnabled).toBeNil()
		v1 = RecordedAppPolicyBodyModule
		local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({ readsEnginePolicy = true })
		RuntimeHostModule.setRuntimeHost(TestRobloxAppHostModule)
		ExpectFunction(GetScrollAwayEnabledModule(TestRobloxAppHostModule.experiments)).toBe(false)
		v1 = nil
		local TestRobloxAppHostModule1 = CreateTestRobloxAppHostModule({ readsEnginePolicy = true })
		RuntimeHostModule.setRuntimeHost(TestRobloxAppHostModule1)
		ExpectFunction(GetScrollAwayEnabledModule(TestRobloxAppHostModule1.experiments)).toBe(false)
	end)
	ItFunction("policy default: CanViewBuild", function()
		-- upvalues: ExpectFunction (upval), v1 (upval), RecordedAppPolicyBodyModule (upval), CreateTestRobloxAppHostModule (upval), RuntimeHostModule (upval), TabsEnabledModule (upval), Data (upval)
		v1 = RecordedAppPolicyBodyModule
		local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({ readsEnginePolicy = true })
		RuntimeHostModule.setRuntimeHost(TestRobloxAppHostModule)
		local Copy = table.clone(TestRobloxAppHostModule.flags)
		Copy.FFlagAppNavMyStatsTab3 = true
		Copy.FFlagArgoEnableMoments = true
		Copy.FFlagEnableBuildTabOverride = false
		Copy.FFlagDebugForceEnableMoments = false
		ExpectFunction(TabsEnabledModule(TestRobloxAppHostModule.experiments, "Desktop", Copy).build).toBe(Data.CanViewBuild == true)
		v1 = nil
		local TestRobloxAppHostModule1 = CreateTestRobloxAppHostModule({ readsEnginePolicy = true })
		RuntimeHostModule.setRuntimeHost(TestRobloxAppHostModule1)
		local Copy1 = table.clone(TestRobloxAppHostModule1.flags)
		Copy1.FFlagAppNavMyStatsTab3 = true
		Copy1.FFlagArgoEnableMoments = true
		Copy1.FFlagEnableBuildTabOverride = false
		Copy1.FFlagDebugForceEnableMoments = false
		ExpectFunction(TabsEnabledModule(TestRobloxAppHostModule1.experiments, "Desktop", Copy1).build).toBe(false)
	end)
	ItFunction("policy default: CanSeeChatTab2", function()
		-- upvalues: ExpectFunction (upval), v1 (upval), RecordedAppPolicyBodyModule (upval), CreateTestRobloxAppHostModule (upval), RuntimeHostModule (upval), TabsEnabledModule (upval), Data (upval)
		v1 = RecordedAppPolicyBodyModule
		local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({ readsEnginePolicy = true })
		RuntimeHostModule.setRuntimeHost(TestRobloxAppHostModule)
		local Copy = table.clone(TestRobloxAppHostModule.flags)
		Copy.FFlagAppNavMyStatsTab3 = true
		Copy.FFlagArgoEnableMoments = true
		Copy.FFlagEnableBuildTabOverride = false
		Copy.FFlagDebugForceEnableMoments = false
		ExpectFunction(TabsEnabledModule(TestRobloxAppHostModule.experiments, "Desktop", Copy).chat).toBe(Data.CanSeeChatTab2 == true)
		v1 = nil
		local TestRobloxAppHostModule1 = CreateTestRobloxAppHostModule({ readsEnginePolicy = true })
		RuntimeHostModule.setRuntimeHost(TestRobloxAppHostModule1)
		local Copy1 = table.clone(TestRobloxAppHostModule1.flags)
		Copy1.FFlagAppNavMyStatsTab3 = true
		Copy1.FFlagArgoEnableMoments = true
		Copy1.FFlagEnableBuildTabOverride = false
		Copy1.FFlagDebugForceEnableMoments = false
		ExpectFunction(TabsEnabledModule(TestRobloxAppHostModule1.experiments, "Desktop", Copy1).chat).toBe(false)
	end)
	ItFunction("policy default: MomentsFeatureList", function()
		-- upvalues: v1 (upval), RecordedAppPolicyBodyModule (upval), CreateTestRobloxAppHostModule (upval), RuntimeHostModule (upval), ExpectFunction (upval), MomentsFeatureListModule (upval), Data (upval)
		v1 = RecordedAppPolicyBodyModule
		local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({ readsEnginePolicy = true })
		RuntimeHostModule.setRuntimeHost(TestRobloxAppHostModule)
		ExpectFunction(MomentsFeatureListModule(TestRobloxAppHostModule.experiments, TestRobloxAppHostModule.flags)).toEqual(Data.MomentsFeatureList)
		v1 = nil
		local TestRobloxAppHostModule1 = CreateTestRobloxAppHostModule({ readsEnginePolicy = true })
		RuntimeHostModule.setRuntimeHost(TestRobloxAppHostModule1)
		ExpectFunction(MomentsFeatureListModule(TestRobloxAppHostModule1.experiments, TestRobloxAppHostModule1.flags)).toEqual({})
	end)
	ItFunction("policy default: EnableWebViewSupport", function()
		-- upvalues: ExpectFunction (upval), Data (upval), v1 (upval), RecordedAppPolicyBodyModule (upval), RuntimeHostModule (upval), CreateTestRobloxAppHostModule (upval), CreateTestDisplayStoreModule (upval), WebViewsSupportedModule (upval)
		ExpectFunction(Data.EnableWebViewSupport).toBeNil()
		
		for _, value in { true, false } do
			for _, value1 in {
				{ "Desktop", true },
				{ "Console", true },
				{ "VR", false }
			} do
				v1 = if value then RecordedAppPolicyBodyModule else nil
				RuntimeHostModule.setRuntimeHost(CreateTestRobloxAppHostModule({
					readsEnginePolicy = true,
					createDisplayStore = function()
						-- upvalues: CreateTestDisplayStoreModule (upval), value1 (copy)
						return CreateTestDisplayStoreModule({ device = value1[1] })
					end
				}))
				ExpectFunction(WebViewsSupportedModule(false)).toBe(value1[2])
			end
		end
	end)
	ItFunction("policy default: ForceTheme", function()
		-- upvalues: ExpectFunction (upval), ForcedThemeNameModule (upval), v1 (upval), RecordedAppPolicyBodyModule (upval), CreateTestRobloxAppHostModule (upval), RuntimeHostModule (upval)
		v1 = RecordedAppPolicyBodyModule
		local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({ readsEnginePolicy = true })
		RuntimeHostModule.setRuntimeHost(TestRobloxAppHostModule)
		ExpectFunction(ForcedThemeNameModule(TestRobloxAppHostModule, false)).toBeNil()
		v1 = nil
		local TestRobloxAppHostModule1 = CreateTestRobloxAppHostModule({ readsEnginePolicy = true })
		RuntimeHostModule.setRuntimeHost(TestRobloxAppHostModule1)
		ExpectFunction(ForcedThemeNameModule(TestRobloxAppHostModule1, false)).toBeNil()
	end)
	ItFunction("policy default: AppThemesAccess", function()
		-- upvalues: v1 (upval), RecordedAppPolicyBodyModule (upval), CreateTestRobloxAppHostModule (upval), RuntimeHostModule (upval), ExpectFunction (upval), ReadThemeAccessModule (upval), Parent (upval), Data (upval)
		local function accessOf(p1)
			-- upvalues: v1 (upval), RecordedAppPolicyBodyModule (upval), CreateTestRobloxAppHostModule (upval), RuntimeHostModule (upval), ExpectFunction (upval), ReadThemeAccessModule (upval), Parent (upval)
			v1 = if p1 then RecordedAppPolicyBodyModule else nil
			local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({ readsEnginePolicy = true })
			RuntimeHostModule.setRuntimeHost(TestRobloxAppHostModule)
			ExpectFunction(TestRobloxAppHostModule.identity.localUser(false).hasRobloxSubscription).toBe(false)
			
			return ReadThemeAccessModule(false, require(Parent.AppThemeKeys.Generated.StateStores.ThemeKeysStateStore).get()).access
		end
		
		ExpectFunction(Data.AppThemesAccess).toBe("Enabled")
		ExpectFunction((accessOf(true))).toBe("Enabled")
		ExpectFunction((accessOf(false))).toBe("Eligible")
	end)
	ItFunction("policy default: CoreContentAppMode", function()
		-- upvalues: ExpectFunction (upval), Data (upval), v1 (upval), RecordedAppPolicyBodyModule (upval), CreateTestRobloxAppHostModule (upval), RuntimeHostModule (upval), ReadThemeAccessModule (upval), Parent (upval)
		ExpectFunction(Data.CoreContentAppMode).toBeNil()
		
		for _, value in { true, false } do
			v1 = if value then RecordedAppPolicyBodyModule else nil
			RuntimeHostModule.setRuntimeHost((CreateTestRobloxAppHostModule({ readsEnginePolicy = true })))
			ExpectFunction(ReadThemeAccessModule(false, require(Parent.AppThemeKeys.Generated.StateStores.ThemeKeysStateStore).get()).isKids).toBe(false)
		end
	end)
	ItFunction("policy default: DefaultTheme", function()
		-- upvalues: ExpectFunction (upval), Data (upval), ResolveDefaultColorModeModule (upval), v1 (upval), RecordedAppPolicyBodyModule (upval), CreateTestRobloxAppHostModule (upval), RuntimeHostModule (upval)
		ExpectFunction(Data.DefaultTheme).toBeNil()
		v1 = RecordedAppPolicyBodyModule
		local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({ readsEnginePolicy = true })
		RuntimeHostModule.setRuntimeHost(TestRobloxAppHostModule)
		ExpectFunction((ResolveDefaultColorModeModule(TestRobloxAppHostModule, false))).toBeNil()
		v1 = nil
		local TestRobloxAppHostModule1 = CreateTestRobloxAppHostModule({ readsEnginePolicy = true })
		RuntimeHostModule.setRuntimeHost(TestRobloxAppHostModule1)
		ExpectFunction((ResolveDefaultColorModeModule(TestRobloxAppHostModule1, false))).toBeNil()
	end)
end)
DescribeFunction("SDUI policy defaults", function()
	-- upvalues: v1 (ref), RecordedAppPolicyBodyModule (copy), None (ref), Parent (copy), CreateTestRobloxAppHostModule (copy), CreateTestDisplayStoreModule (copy), RuntimeHostModule (copy), CreatePolicySourceModule (copy), SduiPolicyKeysModule (copy), ExpectFunction (copy), Data (copy), ItFunction (copy)
	local function sduiRead(p1, p2, p3)
		-- upvalues: v1 (upval), RecordedAppPolicyBodyModule (upval), None (upval), Parent (upval), CreateTestRobloxAppHostModule (upval), CreateTestDisplayStoreModule (upval), RuntimeHostModule (upval), CreatePolicySourceModule (upval), SduiPolicyKeysModule (upval)
		local P19 = p3 or {}
		v1 = if p2 then RecordedAppPolicyBodyModule else nil
		None = P19.platform or Enum.Platform.None
		local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({
			readsEnginePolicy = P19.policies == nil,
			policies = P19.policies,
			flags = table.clone((require(Parent.RobloxAppHost.Flags))),
			createDisplayStore = function()
				-- upvalues: CreateTestDisplayStoreModule (upval), P19 (copy)
				return CreateTestDisplayStoreModule({ device = P19.device or "Desktop" })
			end
		})
		RuntimeHostModule.setRuntimeHost(TestRobloxAppHostModule)
		
		return CreatePolicySourceModule(TestRobloxAppHostModule, SduiPolicyKeysModule).read({ "policy", p1 }, false)
	end
	
	local function expectPolicyOrFalse(p1, p2)
		-- upvalues: ExpectFunction (upval), sduiRead (copy), Data (upval)
		local P21 = p2 or p1
		ExpectFunction(sduiRead(p1, true)).toBe(Data[P21] ~= nil and Data[P21])
		ExpectFunction(sduiRead(p1, false)).toBe(false)
	end
	
	local function expectPolicyOrTrue(p1, p2)
		-- upvalues: ExpectFunction (upval), sduiRead (copy), Data (upval)
		local P23 = p2 or p1
		ExpectFunction(sduiRead(p1, true)).toBe(Data[P23] == nil or Data[P23])
		ExpectFunction(sduiRead(p1, false)).toBe(true)
		ExpectFunction(sduiRead(p1, false, { policies = { [P23] = false } })).toBe(false)
	end
	
	ItFunction("SDUI policy default: SearchBar", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("SearchBar")
	end)
	ItFunction("SDUI policy default: GameDetailsMorePage", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("GameDetailsMorePage")
	end)
	ItFunction("SDUI policy default: GameDetailsSubtitle", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("GameDetailsSubtitle")
	end)
	ItFunction("SDUI policy default: GameDetailsPlayWithFriends", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("GameDetailsPlayWithFriends")
	end)
	ItFunction("SDUI policy default: ShowGlobalCounters", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("ShowGlobalCounters", "GameDetailsShowGlobalCounters")
	end)
	ItFunction("SDUI policy default: GameInfoList", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("GameInfoList")
	end)
	ItFunction("SDUI policy default: GamePlaysAndRatings", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("GamePlaysAndRatings")
	end)
	ItFunction("SDUI policy default: GameReportingDisabled", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("GameReportingDisabled")
	end)
	ItFunction("SDUI policy default: SocialLinks", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("SocialLinks")
	end)
	ItFunction("SDUI policy default: SocialGroupLinks", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("SocialGroupLinks")
	end)
	ItFunction("SDUI policy default: CommunityLinksEnabled", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("CommunityLinksEnabled")
	end)
	ItFunction("SDUI policy default: GameInfoShowBadges", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("GameInfoShowBadges")
	end)
	ItFunction("SDUI policy default: GameInfoShowCreated", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("GameInfoShowCreated")
	end)
	ItFunction("SDUI policy default: GameInfoShowGamepasses", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("GameInfoShowGamepasses")
	end)
	ItFunction("SDUI policy default: GameInfoShowGenre", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("GameInfoShowGenre")
	end)
	ItFunction("SDUI policy default: GameInfoShowSubgenre", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("GameInfoShowSubgenre")
	end)
	ItFunction("SDUI policy default: GameInfoShowMaxPlayers", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("GameInfoShowMaxPlayers")
	end)
	ItFunction("SDUI policy default: GameInfoShowServers", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("GameInfoShowServers")
	end)
	ItFunction("SDUI policy default: GameInfoShowUpdated", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("GameInfoShowUpdated")
	end)
	ItFunction("SDUI policy default: GameInfoListDeveloper", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("GameInfoListDeveloper")
	end)
	ItFunction("SDUI policy default: GameInfoListShowRNVDeveloper", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("GameInfoListShowRNVDeveloper")
	end)
	ItFunction("SDUI policy default: ShowPassesOnExperienceDetails", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("ShowPassesOnExperienceDetails")
	end)
	ItFunction("SDUI policy default: EnableAggregateLikesFavoritesCount", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("EnableAggregateLikesFavoritesCount")
	end)
	ItFunction("SDUI policy default: InviteFriendsDisabled", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("InviteFriendsDisabled")
	end)
	ItFunction("SDUI policy default: ExperienceInviteShareLinkEnabled", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("ExperienceInviteShareLinkEnabled")
	end)
	ItFunction("SDUI policy default: DisableIAPEntryPoint", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("DisableIAPEntryPoint")
	end)
	ItFunction("SDUI policy default: DisableResellingCollectiblesForCompliance", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("DisableResellingCollectiblesForCompliance")
	end)
	ItFunction("SDUI policy default: CatalogPremiumCategory", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("CatalogPremiumCategory")
	end)
	ItFunction("SDUI policy default: CatalogPremiumContent", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("CatalogPremiumContent")
	end)
	ItFunction("SDUI policy default: ShowVNGTosForRobuxUpsell", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("ShowVNGTosForRobuxUpsell")
	end)
	ItFunction("SDUI policy default: ShouldUseDMCCALegalDisclosureInApp", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("ShouldUseDMCCALegalDisclosureInApp")
	end)
	ItFunction("SDUI policy default: RedirectBuyRobuxToVNG", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("RedirectBuyRobuxToVNG")
	end)
	ItFunction("SDUI policy default: RobuxUpsellFlowMobile", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("RobuxUpsellFlowMobile", "useMobileRobuxUpsellFlow")
	end)
	ItFunction("SDUI policy default: EnablePremiumUserFeatures", function()
		-- upvalues: expectPolicyOrFalse (copy)
		expectPolicyOrFalse("EnablePremiumUserFeatures")
	end)
	ItFunction("SDUI policy default: GameInfoShowAgeRecommendation", function()
		-- upvalues: expectPolicyOrTrue (copy)
		expectPolicyOrTrue("GameInfoShowAgeRecommendation")
	end)
	ItFunction("SDUI policy default: GameInfoShowVoiceAndChatFeatures", function()
		-- upvalues: expectPolicyOrTrue (copy)
		expectPolicyOrTrue("GameInfoShowVoiceAndChatFeatures")
	end)
	ItFunction("SDUI policy default: NotificationsCanReceiveExperience", function()
		-- upvalues: expectPolicyOrTrue (copy)
		expectPolicyOrTrue("NotificationsCanReceiveExperience", "notificationsCanAccessExperience")
	end)
	ItFunction("SDUI policy default: PurchasePromptIncludingWarning", function()
		-- upvalues: expectPolicyOrTrue (copy)
		expectPolicyOrTrue("PurchasePromptIncludingWarning")
	end)
	ItFunction("SDUI policy default: ExperienceChatAvailability", function()
		-- upvalues: ExpectFunction (upval), sduiRead (copy), Data (upval)
		ExpectFunction(sduiRead("ExperienceChatAvailability", true)).toBe(Data.ExperienceChatAvailability)
		ExpectFunction(sduiRead("ExperienceChatAvailability", false)).toBe("unknown")
	end)
	ItFunction("SDUI policy default: ExperienceDetailsNoticeType", function()
		-- upvalues: ExpectFunction (upval), sduiRead (copy), Data (upval)
		ExpectFunction(sduiRead("ExperienceDetailsNoticeType", true)).toBe(Data.experienceDetailsNoticeType)
		ExpectFunction(sduiRead("ExperienceDetailsNoticeType", false)).toBeNil()
	end)
	
	for _, value in {
		"showInContextPersonalizedRecommendationsSearchMarketplace",
		"showInContextPersonalizedRecommendationsSearchOmnisearchExperiences",
		"showInContextPersonalizedRecommendationsSearchOmnisearchGameItems",
		"showInContextPersonalizedRecommendationsSearchPowerSearch",
		"showInContextPersonalizedRecommendationsSettings"
	} do
		ItFunction(`SDUI policy default: {value}`, function()
			-- upvalues: Data (upval), value (copy), ExpectFunction (upval), sduiRead (copy)
			local Entry = Data[value]
			ExpectFunction(sduiRead(value, true)).toBe(Entry ~= nil and Entry)
			ExpectFunction(sduiRead(value, false)).toBe(false)
		end)
	end
	ItFunction("SDUI policy default: WebViewSupport", function()
		-- upvalues: ExpectFunction (upval), Data (upval), sduiRead (copy)
		ExpectFunction(Data.EnableWebViewSupport).toBeNil()
		
		for _, value in { true, false } do
			ExpectFunction(sduiRead("WebViewSupport", value, { device = "Desktop" })).toBe(true)
			ExpectFunction(sduiRead("WebViewSupport", value, { device = "VR" })).toBe(false)
		end
	end)
	ItFunction("SDUI policy default: UseRoundedCorners", function()
		-- upvalues: ExpectFunction (upval), Data (upval), sduiRead (copy)
		ExpectFunction(Data.UseRoundedCorners).toBeNil()
		
		for _, value in { true, false } do
			ExpectFunction(sduiRead("UseRoundedCorners", value, { device = "Desktop" })).toBe(false)
			ExpectFunction(sduiRead("UseRoundedCorners", value, { device = "VR" })).toBe(true)
		end
		ExpectFunction(sduiRead("UseRoundedCorners", false, {
			device = "Desktop",
			policies = { UseRoundedCorners = true }
		})).toBe(false)
		ExpectFunction(sduiRead("UseRoundedCorners", false, { device = "VR", policies = { UseRoundedCorners = false } })).toBe(false)
	end)
	ItFunction("SDUI policy default: UseLuafiedReportFlow", function()
		-- upvalues: ExpectFunction (upval), Data (upval), sduiRead (copy)
		ExpectFunction(Data.UseLuafiedReportFlow).toBeNil()
		
		for _, value in { true, false } do
			ExpectFunction(sduiRead("UseLuafiedReportFlow", value, { device = "Desktop" })).toBe(false)
			ExpectFunction(sduiRead("UseLuafiedReportFlow", value, { device = "VR" })).toBe(true)
		end
		ExpectFunction(sduiRead("UseLuafiedReportFlow", false, {
			device = "Desktop",
			policies = { UseLuafiedReportFlow = true }
		})).toBe(true)
		ExpectFunction(sduiRead("UseLuafiedReportFlow", false, {
			device = "VR",
			policies = { UseLuafiedReportFlow = false }
		})).toBe(false)
	end)
	ItFunction("SDUI policy default: RecommendedGames", function()
		-- upvalues: ExpectFunction (upval), sduiRead (copy), Data (upval)
		ExpectFunction(sduiRead("RecommendedGames", true, { platform = Enum.Platform.Windows })).toBe(false)
		ExpectFunction(sduiRead("RecommendedGames", true, { platform = Enum.Platform.Android })).toBe(Data.RecommendedGames)
		ExpectFunction(sduiRead("RecommendedGames", false, { platform = Enum.Platform.Android })).toBe(false)
	end)
	ItFunction("SDUI policy default: DisablePremiumEntrypoint", function()
		-- upvalues: ExpectFunction (upval), Data (upval), sduiRead (copy)
		ExpectFunction(Data.DisablePremiumEntrypoint).toBeNil()
		ExpectFunction(Data.DisablePremiumEntryPoint).toBeNil()
		ExpectFunction(sduiRead("DisablePremiumEntrypoint", true)).toBe(false)
		ExpectFunction(sduiRead("DisablePremiumEntrypoint", false)).toBe(false)
		ExpectFunction(sduiRead("DisablePremiumEntrypoint", false, { policies = { DisablePremiumEntryPoint = true } })).toBe(true)
		ExpectFunction(sduiRead("DisablePremiumEntrypoint", false, { policies = { DisablePremiumEntrypoint = true } })).toBe(true)
	end)
	ItFunction("SDUI policy default: DisablePremiumEntryPoint", function()
		-- upvalues: ExpectFunction (upval), Data (upval), sduiRead (copy)
		ExpectFunction(Data.DisablePremiumEntryPoint).toBeNil()
		ExpectFunction(sduiRead("DisablePremiumEntrypoint", false, { policies = { DisablePremiumEntrypoint = false } })).toBe(false)
		ExpectFunction(sduiRead("DisablePremiumEntrypoint", false, {
			policies = {
				DisablePremiumEntrypoint = false,
				DisablePremiumEntryPoint = true
			}
		})).toBe(true)
	end)
	ItFunction("SDUI policy default: RenameFriendsToConnections", function()
		-- upvalues: ExpectFunction (upval), sduiRead (copy)
		ExpectFunction(sduiRead("RenameFriendsToConnections", true)).toBe(true)
		ExpectFunction(sduiRead("RenameFriendsToConnections", false)).toBe(true)
		ExpectFunction(sduiRead("RenameFriendsToConnections", false, { policies = { renameFriendsToConnections = false } })).toBe(true)
	end)
	ItFunction("SDUI policy default: GameInfoShowChatFeatures", function()
		-- upvalues: ExpectFunction (upval), Data (upval), sduiRead (copy)
		ExpectFunction(Data.GameInfoShowChatFeatures).never.toBeNil()
		ExpectFunction(sduiRead("GameInfoShowChatFeatures", true)).toBe(false)
		ExpectFunction(sduiRead("GameInfoShowChatFeatures", false)).toBe(false)
	end)
end)