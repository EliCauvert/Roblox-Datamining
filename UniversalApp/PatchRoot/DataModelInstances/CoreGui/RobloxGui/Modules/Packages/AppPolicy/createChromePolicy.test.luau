local Parent = script:FindFirstAncestor("AppPolicy").Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local CreateChromePolicyModule = require(script.Parent.createChromePolicy)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function experiments(p1, p2)
	return {
		policy = function(p3)
			-- upvalues: p1 (copy)
			return p1[p3]
		end,
		logExposure = function() end,
		policyUserId = function()
			return nil
		end,
		variant = function()
			-- upvalues: p2 (copy)
			return p2
		end
	}
end

local function context(p1, p2, p3, Enabled, Enabled1, p4)
	return {
		headerEntries = {},
		supportPaneMode = function()
			-- upvalues: p1 (copy)
			return p1
		end,
		canSplit = function()
			-- upvalues: p2 (copy)
			return p2
		end,
		hasSupportContent = function(): boolean
			-- upvalues: Enabled (copy)
			return Enabled ~= false
		end,
		preferredInput = function()
			-- upvalues: p3 (copy)
			return p3
		end,
		isTvRemote = function(): boolean
			-- upvalues: p4 (copy), Enabled1 (copy)
			if p4 then
				p4.count += 1
			end
			return Enabled1 == true
		end
	}
end

DescribeFunction("createChromePolicy", function()
	-- upvalues: ItFunction (copy), DefaultHostFlagsModule (copy), Callback (copy), CreateChromePolicyModule (copy), experiments (copy), ExpectFunction (copy), context (copy), SignalsModule (copy)
	ItFunction("reads the split-pane policy from the host flags once", function()
		-- upvalues: DefaultHostFlagsModule (upval), Callback (upval), CreateChromePolicyModule (upval), experiments (upval), ExpectFunction (upval)
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagSplitPaneVariantCollapsedAutoOpen = false
		DefaultHostFlagsModuleResult.FFlagSplitPaneVariantAvatarOnHomeOnly = false
		DefaultHostFlagsModuleResult.FFlagSplitPaneVariantDefaultCollapsed = true
		Callback({ flags = DefaultHostFlagsModuleResult })
		local GetSplitPanePolicyFunction = CreateChromePolicyModule((experiments({}))).getSplitPanePolicy
		local SplitPanePolicy = GetSplitPanePolicyFunction()
		ExpectFunction(SplitPanePolicy.name).toBe("DefaultCollapsed")
		ExpectFunction(GetSplitPanePolicyFunction()).toBe(SplitPanePolicy)
	end)
	ItFunction("enables scroll-away only under AppIaScrollAwayEnabled", function()
		-- upvalues: CreateChromePolicyModule (upval), experiments (upval), ExpectFunction (upval)
		local ChromePolicyModule = CreateChromePolicyModule((experiments({ AppIaScrollAwayEnabled = true })))
		local ChromePolicyModule1 = CreateChromePolicyModule((experiments({})))
		ExpectFunction(ChromePolicyModule.isScrollAwayEnabled()).toBe(true)
		ExpectFunction(ChromePolicyModule1.isScrollAwayEnabled()).toBe(false)
	end)
	ItFunction("gates search on SearchBar and splitPane on a collapsed, splittable, non-Directional bar with support content", function()
		-- upvalues: Callback (upval), CreateChromePolicyModule (upval), experiments (upval), context (upval), ExpectFunction (upval)
		Callback()
		local IsActionAvailableFunction = CreateChromePolicyModule((experiments({}))).isActionAvailable
		local Collapsed = context("collapsed", true, "Pointer")
		ExpectFunction(IsActionAvailableFunction("notifications", Collapsed, false)).toBe(false)
		ExpectFunction(IsActionAvailableFunction("search", Collapsed, false)).toBe(false)
		ExpectFunction(CreateChromePolicyModule((experiments({ SearchBar = true }))).isActionAvailable("search", Collapsed, false)).toBe(true)
		ExpectFunction(IsActionAvailableFunction("splitPane", Collapsed, false)).toBe(true)
		ExpectFunction(IsActionAvailableFunction("splitPane", context("normal", true, "Pointer"), false)).toBe(false)
		ExpectFunction(IsActionAvailableFunction("splitPane", context("collapsed", false, "Pointer"), false)).toBe(false)
		ExpectFunction(IsActionAvailableFunction("splitPane", context("collapsed", true, "Directional"), false)).toBe(false)
		ExpectFunction(IsActionAvailableFunction("splitPane", context("collapsed", true, "Pointer", false), false)).toBe(false)
	end)
	ItFunction("keeps splitPane for a TV remote under Directional input only with FFlagSplitPaneMicroGamepadPointerControls", function()
		-- upvalues: DefaultHostFlagsModule (upval), Callback (upval), CreateChromePolicyModule (upval), experiments (upval), context (upval), ExpectFunction (upval)
		local function available(FFlagSplitPaneMicroGamepadPointerControls, p1, p2, p3)
			-- upvalues: DefaultHostFlagsModule (upval), Callback (upval), CreateChromePolicyModule (upval), experiments (upval), context (upval)
			local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
			DefaultHostFlagsModuleResult.FFlagSplitPaneMicroGamepadPointerControls = FFlagSplitPaneMicroGamepadPointerControls
			Callback({ flags = DefaultHostFlagsModuleResult })
			
			return CreateChromePolicyModule((experiments({}))).isActionAvailable("splitPane", context("collapsed", true, p1, nil, p2, p3), false)
		end
		
		ExpectFunction(available(true, "Directional", true)).toBe(true)
		ExpectFunction(available(true, "Directional", false)).toBe(false)
		ExpectFunction(available(true, "Pointer", false)).toBe(true)
		ExpectFunction(available(true, "Pointer", true)).toBe(true)
		local config = { count = 0 }
		ExpectFunction(available(false, "Directional", true, config)).toBe(false)
		ExpectFunction(available(false, "Directional", false, config)).toBe(false)
		ExpectFunction(available(false, "Pointer", true, config)).toBe(true)
		ExpectFunction(config.count).toBe(0)
	end)
	ItFunction("shows userInfo on a collapsed bar by UseGridPageLayout, else the host's default (AppFeaturePolicies.lua:346-355)", function()
		-- upvalues: context (upval), Callback (upval), CreateChromePolicyModule (upval), experiments (upval), ExpectFunction (upval)
		local Collapsed = context("collapsed", true, "Pointer")
		
		local function userInfoAvailable(p1, DefaultsToGridPageLayout)
			-- upvalues: Callback (upval), CreateChromePolicyModule (upval), experiments (upval), Collapsed (copy)
			Callback({ defaultsToGridPageLayout = DefaultsToGridPageLayout })
			
			return CreateChromePolicyModule((experiments(p1))).isActionAvailable("userInfo", Collapsed, false)
		end
		
		ExpectFunction(userInfoAvailable({}, true)).toBe(true)
		ExpectFunction(userInfoAvailable({}, false)).toBe(false)
		ExpectFunction(userInfoAvailable({ UseGridPageLayout = false }, true)).toBe(false)
		ExpectFunction(userInfoAvailable({ UseGridPageLayout = true }, false)).toBe(true)
	end)
	ItFunction("shows the bell by the Notifications policy, hidden by notificationsCanAccessStream only with FFlagNotificationsComplianceShouldRestrictStream", function()
		-- upvalues: DefaultHostFlagsModule (upval), Callback (upval), CreateChromePolicyModule (upval), experiments (upval), context (upval), ExpectFunction (upval)
		local function available(FFlagNotificationsComplianceShouldRestrictStream, p1)
			-- upvalues: DefaultHostFlagsModule (upval), Callback (upval), CreateChromePolicyModule (upval), experiments (upval), context (upval)
			local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
			DefaultHostFlagsModuleResult.FFlagNotificationsComplianceShouldRestrictStream = FFlagNotificationsComplianceShouldRestrictStream
			Callback({ flags = DefaultHostFlagsModuleResult })
			
			return CreateChromePolicyModule((experiments(p1))).isActionAvailable("notifications", context("collapsed", true, "Pointer"), false)
		end
		
		ExpectFunction(available(false, {})).toBe(false)
		ExpectFunction(available(false, { Notifications = false })).toBe(false)
		ExpectFunction(available(true, {})).toBe(false)
		ExpectFunction(available(false, { Notifications = true })).toBe(true)
		ExpectFunction(available(false, {
			Notifications = true,
			notificationsCanAccessStream = true
		})).toBe(true)
		ExpectFunction(available(true, {
			Notifications = true,
			notificationsCanAccessStream = true
		})).toBe(false)
		ExpectFunction(available(true, {
			Notifications = true,
			notificationsCanAccessStream = false
		})).toBe(true)
		ExpectFunction(available(true, { Notifications = true })).toBe(true)
	end)
	ItFunction("reads the Notifications policy on every call, so a policy write shows at once", function()
		-- upvalues: Callback (upval), CreateChromePolicyModule (upval), experiments (upval), context (upval), ExpectFunction (upval)
		Callback()
		local config = { Notifications = true }
		local IsActionAvailableFunction = CreateChromePolicyModule((experiments(config))).isActionAvailable
		local Collapsed = context("collapsed", true, "Pointer")
		ExpectFunction(IsActionAvailableFunction("notifications", Collapsed, false)).toBe(true)
		config.Notifications = false
		ExpectFunction(IsActionAvailableFunction("notifications", Collapsed, false)).toBe(false)
	end)
	ItFunction("keeps buyRobux available whatever the policies read", function()
		-- upvalues: CreateChromePolicyModule (upval), experiments (upval), ExpectFunction (upval), context (upval)
		ExpectFunction(CreateChromePolicyModule((experiments({ Notifications = false }))).isActionAvailable("buyRobux", context("collapsed", true, "Pointer"), false)).toBe(true)
	end)
	ItFunction("hides userInfo while the host has no local user, so the bar never counts it", function()
		-- upvalues: context (upval), Callback (upval), CreateChromePolicyModule (upval), experiments (upval), ExpectFunction (upval)
		local Collapsed = context("collapsed", true, "Pointer")
		local CallbackResult = Callback({ defaultsToGridPageLayout = true })
		local IsActionAvailableFunction = CreateChromePolicyModule((experiments({}))).isActionAvailable
		ExpectFunction(IsActionAvailableFunction("userInfo", Collapsed, false)).toBe(true)
		
		function CallbackResult.identity.localUser()
			return nil
		end
		
		ExpectFunction(IsActionAvailableFunction("userInfo", Collapsed, false)).toBe(false)
	end)
	ItFunction("takes a header's policyTitle while its policy reads true, else its titleKey", function()
		-- upvalues: CreateChromePolicyModule (upval), experiments (upval), ExpectFunction (upval)
		local config = {
			titleKey = "Declared.Title",
			policyTitle = { policy = "ShowAlt", titleKey = "Alt.Title" }
		}
		local GetTitleKeyFunction = CreateChromePolicyModule((experiments({ ShowAlt = true }))).getTitleKey
		local GetTitleKeyFunction1 = CreateChromePolicyModule((experiments({}))).getTitleKey
		ExpectFunction(GetTitleKeyFunction(config, false)).toBe("Alt.Title")
		ExpectFunction(GetTitleKeyFunction1(config, false)).toBe("Declared.Title")
		ExpectFunction(GetTitleKeyFunction({ titleKey = "Plain.Title" }, false)).toBe("Plain.Title")
	end)
	ItFunction("follows a policy write in the caller's computed: search, userInfo and a policyTitle", function()
		-- upvalues: Callback (upval), CreateChromePolicyModule (upval), context (upval), SignalsModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback({ defaultsToGridPageLayout = false })
		local ChromePolicyModule = CreateChromePolicyModule(CallbackResult.experiments)
		local IsActionAvailableFunction = ChromePolicyModule.isActionAvailable
		local GetTitleKeyFunction = ChromePolicyModule.getTitleKey
		local Collapsed = context("collapsed", true, "Pointer")
		local config = {
			titleKey = "Declared.Title",
			policyTitle = { policy = "ShowAlt", titleKey = "Alt.Title" }
		}
		local Computed = SignalsModule.createComputed(function(p1)
			-- upvalues: IsActionAvailableFunction (copy), Collapsed (copy)
			return IsActionAvailableFunction("search", Collapsed, p1)
		end)
		local Computed1 = SignalsModule.createComputed(function(p1)
			-- upvalues: IsActionAvailableFunction (copy), Collapsed (copy)
			return IsActionAvailableFunction("userInfo", Collapsed, p1)
		end)
		local Computed2 = SignalsModule.createComputed(function(p1)
			-- upvalues: GetTitleKeyFunction (copy), config (copy)
			return GetTitleKeyFunction(config, p1)
		end)
		ExpectFunction(Computed(false)).toBe(false)
		ExpectFunction(Computed1(false)).toBe(false)
		ExpectFunction(Computed2(false)).toBe("Declared.Title")
		CallbackResult.set.policies({
			SearchBar = true,
			UseGridPageLayout = true,
			ShowAlt = true
		})
		ExpectFunction(Computed(false)).toBe(true)
		ExpectFunction(Computed1(false)).toBe(true)
		ExpectFunction(Computed2(false)).toBe("Alt.Title")
	end)
	ItFunction("keeps scroll-away at its first value after a policy write", function()
		-- upvalues: Callback (upval), CreateChromePolicyModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback({ policies = { AppIaScrollAwayEnabled = true } })
		local ChromePolicyModule = CreateChromePolicyModule(CallbackResult.experiments)
		CallbackResult.set.policies({})
		ExpectFunction(ChromePolicyModule.isScrollAwayEnabled()).toBe(true)
	end)
end)