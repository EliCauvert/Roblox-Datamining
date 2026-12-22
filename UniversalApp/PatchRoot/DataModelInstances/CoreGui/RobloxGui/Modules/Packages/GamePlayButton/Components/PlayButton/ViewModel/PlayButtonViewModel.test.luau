local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent
local Parent1 = Parent.Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent1.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local DefaultHostFlagsModule = require(Parent1.Dev.HostDev.defaultHostFlags)
local JestGlobalsModule = require(Parent1.Dev.JestGlobals)
local CountOwnNodesModule = require(Parent1.Dev.PageRuntimeDev.countOwnNodes)
local PromiseModule = require(Parent1.Promise)
local SignalsModule = require(Parent1.Signals)
local CreateFakeSquadsModule = require(Parent1.Dev.SquadsDev.createFakeSquads)
local PlayIntentTelemetryModule = require(Parent1.DiscoveryAnalytics.Generated.PlayIntentTelemetry)
local GamePlayButtonSheetRoutesModule = require(Parent.Generated.GamePlayButtonSheetRoutes)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Tbl = {}
Jest.mock(Parent1.AppComposition.getIsCompactBreakpoint, function()
	-- upvalues: Jest (copy), Parent1 (copy), Tbl (copy)
	local RequireActualResult = Jest.requireActual(Parent1.AppComposition.getIsCompactBreakpoint)
	
	return function(Key)
		-- upvalues: Tbl (upval), RequireActualResult (copy)
		if Key then
			Tbl[Key] = true
		end
		return RequireActualResult(Key)
	end
end)
local Up = nil
Jest.mock(Parent1.Squads.getSquadsFacade, function()
	-- upvalues: Up (ref)
	return function()
		-- upvalues: Up (upval)
		return Up
	end
end)
local Tbl1 = {}
Jest.mock(Parent.launchChecks, function()
	-- upvalues: Jest (copy), Parent (copy), Tbl1 (copy)
	local RequireActualResult = Jest.requireActual(Parent.launchChecks)
	table.clear(Tbl1)
	
	for _, value in RequireActualResult do
		table.insert(Tbl1, value)
	end
	return Tbl1
end)
local Signal, Signal2 = SignalsModule.createSignal(false)
local Signal1, Signal2_1 = SignalsModule.createSignal(false)
Jest.mock(Parent.plusSubscription, function()
	-- upvalues: Signal (copy), Signal1 (copy)
	return {
		hasRobloxSubscription = function(p1)
			-- upvalues: Signal (upval)
			return Signal(p1)
		end,
		gainedRobloxSubscriptionThisSession = function(p1)
			-- upvalues: Signal1 (upval)
			return Signal1(p1)
		end
	}
end)
local v1 = nil
local v2 = nil
Jest.mock(Parent1.AppFocus.pressCapture, function()
	-- upvalues: v1 (ref), v2 (ref)
	return {
		watch = function(_, p1)
			-- upvalues: v1 (upval)
			v1 = p1
			
			return function() end
		end,
		awaitRelease = function(Bounds, OnReleaseInside)
			-- upvalues: v2 (upval)
			v2 = { bounds = Bounds, onReleaseInside = OnReleaseInside }
			
			return function()
				-- upvalues: v2 (upval)
				v2 = nil
			end
		end
	}
end)
local GamePlayButtonExperimentsModule = require(Parent.Generated.GamePlayButtonExperiments)
local CreateViewModelParentModule = require(Parent1.PageRuntime.createViewModelParent)
local PlayButtonModule = require(Components.PlayButton)
local Tbl2 = {}
AfterEachFunction(function()
	-- upvalues: Tbl2 (copy), v1 (ref), v2 (ref), Signal2 (copy), Signal2_1 (copy), Jest (copy)
	for i = #Tbl2, 1, -1 do
		Tbl2[i]()
	end
	table.clear(Tbl2)
	v1 = nil
	v2 = nil
	Signal2(false)
	Signal2_1(false)
	Jest.restoreAllMocks()
end)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local LocaleTables = {
	["en-us"] = {
		["Feature.Squads.Action.JoinWithParty"] = "Feature.Squads.Action.JoinWithParty",
		["Feature.Squads.Action.WaitingForParty"] = "Feature.Squads.Action.WaitingForParty",
		["Feature.ExperienceDetails.PlayButtonText.PlayDemo"] = "Feature.ExperienceDetails.PlayButtonText.PlayDemo",
		["Feature.ExperienceDetails.PlayButtonText.Playtest"] = "Feature.ExperienceDetails.PlayButtonText.Playtest",
		["Feature.ExperienceDetails.PlayButtonText.Unavailable"] = "Feature.ExperienceDetails.PlayButtonText.Unavailable",
		["Feature.VirtualEvents.Label.EarlyAccess"] = "Feature.VirtualEvents.Label.EarlyAccess",
		["Feature.RobloxSubscription.Action.JoinIn"] = "Feature.RobloxSubscription.Action.JoinIn {time}",
		["Feature.RobloxSubscription.ToolTip.EarlyAccess.Title"] = "Feature.RobloxSubscription.ToolTip.EarlyAccess.Title",
		["Feature.RobloxSubscription.ToolTip.EarlyAccess.Body"] = "Feature.RobloxSubscription.ToolTip.EarlyAccess.Body"
	}
}

local function _()
	-- upvalues: Tbl2 (copy)
	for i = #Tbl2, 1, -1 do
		Tbl2[i]()
	end
	table.clear(Tbl2)
end

local function setUp(Value, p1, Flags)
	-- upvalues: Callback (copy), LocaleTables (copy), Up (ref), Parent1 (copy), CreateViewModelParentModule (copy), Tbl2 (copy), PlayButtonModule (copy)
	local CallbackResult, CallbackResult2 = Callback(nil, { localeTables = LocaleTables, flags = Flags })
	Up = Value
	require(Parent1.Games.Generated.DataStores.PlayabilityDataStore).get().update("1", { isPlayable = true })
	require(Parent1.Games.Generated.DataStores.GameInfoDataStore).get().update("1", { rootPlaceId = "10", maxPlayers = 10 })
	local config = {
		universeId = "1",
		isPlayableWhenLoading = true,
		fetchDelaySec = 0
	}
	local P8 = p1 or {}
	for i, value in P8 do
		config[i] = value
	end
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	table.insert(Tbl2, ViewModelParentModule2)
	
	return CallbackResult, ViewModelParentModule.createChild(PlayButtonModule.definition, function()
		-- upvalues: config (copy)
		return config
	end)(), CallbackResult2
end

local function sheets(p2)
	local List = {}
	
	for _, call in p2.calls do
		if call.method == "showSheet" then
			table.insert(List, call.arguments)
		end
	end
	return List
end

DescribeFunction("PlayButton ViewModel", function()
	-- upvalues: ItFunction (copy), CountOwnNodesModule (copy), Callback (copy), LocaleTables (copy), Up (ref), CreateFakeSquadsModule (copy), Parent1 (copy), CreateViewModelParentModule (copy), Tbl2 (copy), PlayButtonModule (copy), ExpectFunction (copy), setUp (copy), SignalsModule (copy), GamePlayButtonExperimentsModule (copy), sheets (copy), GamePlayButtonSheetRoutesModule (copy), PlayIntentTelemetryModule (copy), DefaultHostFlagsModule (copy), Jest (copy), Tbl1 (copy), PromiseModule (copy), Parent (copy), v1 (ref), v2 (ref), DescribeFunction (copy), Signal2_1 (copy), Signal2 (copy), Tbl (copy)
	ItFunction("SHOULD mount with one computed and at most 7 effects", function()
		-- upvalues: CountOwnNodesModule (upval), Callback (upval), LocaleTables (upval), Up (upval), CreateFakeSquadsModule (upval), Parent1 (upval), CreateViewModelParentModule (upval), Tbl2 (upval), PlayButtonModule (upval), ExpectFunction (upval)
		local CountOwnNodesModuleResult = CountOwnNodesModule(function(p3)
			-- upvalues: Callback (upval), LocaleTables (upval), Up (upval), CreateFakeSquadsModule (upval), Parent1 (upval), CreateViewModelParentModule (upval), Tbl2 (upval), PlayButtonModule (upval)
			Callback(nil, { localeTables = LocaleTables })
			Up = CreateFakeSquadsModule()
			require(Parent1.Games.Generated.DataStores.PlayabilityDataStore).get().update("1", { isPlayable = true })
			require(Parent1.Games.Generated.DataStores.GameInfoDataStore).get().update("1", { rootPlaceId = "10", maxPlayers = 10 })
			local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
			table.insert(Tbl2, ViewModelParentModule2)
			local Copy = table.clone(PlayButtonModule.definition)
			
			if p3 then
				function Copy.viewModel()
					return {}
				end
			end
			return function()
				-- upvalues: ViewModelParentModule (copy), Copy (copy)
				ViewModelParentModule.createChild(Copy, function()
					return {
						universeId = "1",
						isPlayableWhenLoading = true,
						fetchDelaySec = 0
					}
				end)()
			end
		end)
		ExpectFunction(CountOwnNodesModuleResult.computeds).toBeLessThanOrEqual(1)
		ExpectFunction(CountOwnNodesModuleResult.effects).toBeLessThanOrEqual(7)
	end)
	ItFunction("SHOULD be a fresh ViewModel when an SDUI node's universe changes in place", function()
		-- upvalues: setUp (upval), CreateFakeSquadsModule (upval), SignalsModule (upval), CreateViewModelParentModule (upval), Tbl2 (upval), PlayButtonModule (upval), ExpectFunction (upval)
		setUp(CreateFakeSquadsModule({ party = {} }))
		local Signal, Signal2 = SignalsModule.createSignal({
			universeId = "1",
			isPlayableWhenLoading = true,
			fetchDelaySec = 0
		})
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		table.insert(Tbl2, ViewModelParentModule2)
		local OptionalChild = ViewModelParentModule.createOptionalChild(PlayButtonModule.definition, Signal)
		local OptionalChildResult = OptionalChild(false)
		Signal2({
			universeId = "2",
			isPlayableWhenLoading = true,
			fetchDelaySec = 0
		})
		ExpectFunction(OptionalChild(false)).never.toBe(OptionalChildResult)
	end)
	ItFunction("SHOULD log the PlayButtonUX exposure once when created", function()
		-- upvalues: setUp (upval), CreateFakeSquadsModule (upval), ExpectFunction (upval), GamePlayButtonExperimentsModule (upval)
		ExpectFunction(setUp(CreateFakeSquadsModule()).recorded.exposures).toEqual({
			{
				kind = "user",
				layer = GamePlayButtonExperimentsModule.PlayButtonUX.layer
			}
		})
	end)
	ItFunction("SHOULD invite from the main part and open the menu Sheet from the arrow in a party", function()
		-- upvalues: setUp (upval), CreateFakeSquadsModule (upval), ExpectFunction (upval), sheets (upval), GamePlayButtonSheetRoutesModule (upval), Up (upval), PlayIntentTelemetryModule (upval)
		local SetUpResult, SetUpResult2 = setUp(CreateFakeSquadsModule({ party = { 1, 2 } }))
		ExpectFunction(SetUpResult2.state(false)).toBe("PlayableWithParty")
		ExpectFunction(SetUpResult2.primary(false).isSquads).toBe(true)
		SetUpResult2.onSquadsMenuActivated()
		ExpectFunction((sheets(SetUpResult))).toEqual({
			{
				GamePlayButtonSheetRoutesModule.Routes.SquadMenu,
				{ universeId = "1" }
			}
		})
		SetUpResult2.onActivated()
		ExpectFunction(#Up.createCalls).toBe(1)
		
		for _, value in SetUpResult.recorded.telemetry do
			ExpectFunction(value.config.eventName).never.toBe(PlayIntentTelemetryModule.eventNames.gamePlayIntent)
		end
	end)
	ItFunction("SHOULD disable both parts while the invite is pending", function()
		-- upvalues: setUp (upval), CreateFakeSquadsModule (upval), ExpectFunction (upval), sheets (upval)
		local SetUpResult, SetUpResult2 = setUp(CreateFakeSquadsModule({ isPending = true, party = { 1, 2 } }))
		ExpectFunction(SetUpResult2.state(false)).toBe("WaitingForParty")
		ExpectFunction(SetUpResult2.primary(false).isDisabled).toBe(true)
		ExpectFunction(SetUpResult2.primary(false).isSquadsMenuDisabled).toBe(true)
		SetUpResult2.onSquadsMenuActivated()
		ExpectFunction(#sheets(SetUpResult)).toBe(0)
	end)
	ItFunction("SHOULD double an explicit width plus a gap for a second button and fill both buttons", function()
		-- upvalues: setUp (upval), CreateFakeSquadsModule (upval), Parent1 (upval), ExpectFunction (upval)
		local _, SetUpResult2, SetUpResult3 = setUp(CreateFakeSquadsModule(), {
			expandWidthForSecondaryPlayButton = true,
			width = UDim.new(0, 100)
		})
		require(Parent1.Games.Generated.DataStores.PlayabilityDataStore).get().update("1", {
			isPlayable = false,
			playabilityStatus = "ContextualPlayabilityRegionalAvailability",
			demoModeAvailable = true
		})
		SetUpResult3.setViewportSize(Vector2.new(1280, 720))
		local LayoutResult = SetUpResult2.layout(false)
		ExpectFunction(LayoutResult.width).toEqual(UDim.new(0, 200))
		ExpectFunction(LayoutResult.widthGaps).toBe(1)
		ExpectFunction(LayoutResult.isFill).toBe(true)
		ExpectFunction(LayoutResult.childFillBehavior).toBe("Fill")
	end)
	ItFunction("SHOULD fit two buttons without a width or fill", function()
		-- upvalues: setUp (upval), CreateFakeSquadsModule (upval), Parent1 (upval), ExpectFunction (upval)
		local _, SetUpResult2, SetUpResult3 = setUp(CreateFakeSquadsModule(), { variant = "compact", fillBehavior = "Fit" })
		require(Parent1.Games.Generated.DataStores.PlayabilityDataStore).get().update("1", {
			isPlayable = false,
			playabilityStatus = "ContextualPlayabilityRegionalAvailability",
			demoModeAvailable = true
		})
		SetUpResult3.setViewportSize(Vector2.new(1280, 720))
		ExpectFunction(SetUpResult2.layout(false).isFill).toBe(false)
		ExpectFunction(SetUpResult2.layout(false).childFillBehavior).toBe("Fit")
	end)
	ItFunction("SHOULD show the Force picker only under the debug flag", function()
		-- upvalues: DefaultHostFlagsModule (upval), setUp (upval), CreateFakeSquadsModule (upval), ExpectFunction (upval)
		local function _(FFlagDebugEnablePopForcePicker): boolean
			-- upvalues: DefaultHostFlagsModule (upval), setUp (upval), CreateFakeSquadsModule (upval)
			local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
			DefaultHostFlagsModuleResult.FFlagDebugEnablePopForcePicker = FFlagDebugEnablePopForcePicker
			local _, SetUpResult2 = setUp(CreateFakeSquadsModule(), nil, DefaultHostFlagsModuleResult)
			
			return SetUpResult2.forcePicker(false) ~= nil
		end
		
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagDebugEnablePopForcePicker = false
		local _, SetUpResult2 = setUp(CreateFakeSquadsModule(), nil, DefaultHostFlagsModuleResult)
		ExpectFunction(SetUpResult2.forcePicker(false) ~= nil).toBe(false)
		local DefaultHostFlagsModuleResult1 = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult1.FFlagDebugEnablePopForcePicker = true
		local _, SetUpResult2_1 = setUp(CreateFakeSquadsModule(), nil, DefaultHostFlagsModuleResult1)
		ExpectFunction(SetUpResult2_1.forcePicker(false) ~= nil).toBe(true)
	end)
	ItFunction("SHOULD apply the SDUI PlayButton's width, size, playable text, icon and order inputs", function()
		-- upvalues: setUp (upval), CreateFakeSquadsModule (upval), ExpectFunction (upval)
		local _, SetUpResult2 = setUp(CreateFakeSquadsModule(), {
			buttonSize = "Large",
			layoutOrder = 3,
			playableText = "Go",
			hidePlayableIcon = true,
			width = UDim.new(0, 120)
		})
		local LayoutResult = SetUpResult2.layout(false)
		ExpectFunction(LayoutResult.width.Offset).toBe(120)
		ExpectFunction(LayoutResult.buttonSize).toBe("Large")
		ExpectFunction(LayoutResult.layoutOrder).toBe(3)
		ExpectFunction(SetUpResult2.primary(false).text).toBe("Go")
		ExpectFunction(SetUpResult2.primary(false).icon).toBeNil()
	end)
	ItFunction("SHOULD hide the button while it cannot play when hideIfUnplayable is set", function()
		-- upvalues: setUp (upval), CreateFakeSquadsModule (upval), ExpectFunction (upval), Parent1 (upval)
		local _, SetUpResult2 = setUp(CreateFakeSquadsModule(), { hideIfUnplayable = true })
		ExpectFunction(SetUpResult2.primary(false).isHidden).toBe(false)
		require(Parent1.Games.Generated.DataStores.PlayabilityDataStore).get().update("1", {
			isPlayable = false,
			playabilityStatus = "UniverseRootPlaceIsPrivate"
		})
		ExpectFunction(SetUpResult2.state(false)).toBe("UnplayableOther")
		ExpectFunction(SetUpResult2.primary(false).isHidden).toBe(true)
	end)
	ItFunction("SHOULD show the demo beside an unavailable game, and in its place on a small screen", function()
		-- upvalues: setUp (upval), CreateFakeSquadsModule (upval), Parent1 (upval), ExpectFunction (upval)
		local _, SetUpResult2, SetUpResult3 = setUp(CreateFakeSquadsModule())
		require(Parent1.Games.Generated.DataStores.PlayabilityDataStore).get().update("1", {
			isPlayable = false,
			playabilityStatus = "ContextualPlayabilityRegionalAvailability",
			demoModeAvailable = true
		})
		SetUpResult3.setViewportSize(Vector2.new(1280, 720))
		ExpectFunction(SetUpResult2.primary(false).text).toBe("Feature.ExperienceDetails.PlayButtonText.Unavailable")
		ExpectFunction(SetUpResult2.secondary(false).text).toBe("Feature.ExperienceDetails.PlayButtonText.PlayDemo")
		SetUpResult3.setViewportSize(Vector2.new(400, 800))
		ExpectFunction(SetUpResult2.primary(false).text).toBe("Feature.ExperienceDetails.PlayButtonText.PlayDemo")
		ExpectFunction(SetUpResult2.secondary(false)).toBeNil()
	end)
	ItFunction("SHOULD drop the optional text with two buttons on a small screen under FFlagLuaAppHidePlayButtonOptionalTextForDualButtons", function()
		-- upvalues: DefaultHostFlagsModule (upval), setUp (upval), CreateFakeSquadsModule (upval), Parent1 (upval), ExpectFunction (upval), Tbl2 (upval)
		local function partyText(FFlagLuaAppHidePlayButtonOptionalTextForDualButtons)
			-- upvalues: DefaultHostFlagsModule (upval), setUp (upval), CreateFakeSquadsModule (upval), Parent1 (upval), ExpectFunction (upval), Tbl2 (upval)
			local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
			DefaultHostFlagsModuleResult.FFlagLuaAppHidePlayButtonOptionalTextForDualButtons = FFlagLuaAppHidePlayButtonOptionalTextForDualButtons
			local _, SetUpResult2, SetUpResult3 = setUp(CreateFakeSquadsModule({ party = { 1, 2 } }), nil, DefaultHostFlagsModuleResult)
			require(Parent1.Games.Generated.DataStores.PlayabilityDataStore).get().update("1", {
				isPlayable = true,
				privatePlaytestInfo = { isPlayable = true }
			})
			SetUpResult3.setViewportSize(Vector2.new(400, 800))
			ExpectFunction(SetUpResult2.secondary(false).text).toBe("Feature.ExperienceDetails.PlayButtonText.Playtest")
			local Text = SetUpResult2.primary(false).text
			
			for i = #Tbl2, 1, -1 do
				Tbl2[i]()
			end
			table.clear(Tbl2)
			
			return Text
		end
		
		ExpectFunction((partyText(true))).toBeNil()
		ExpectFunction((partyText(false))).toBe("Feature.Squads.Action.JoinWithParty")
	end)
	ItFunction("SHOULD let a running launch check survive the button's disposal, then launch once and release the attempt", function()
		-- upvalues: setUp (upval), CreateFakeSquadsModule (upval), Jest (upval), Tbl1 (upval), PromiseModule (upval), Tbl2 (upval), ExpectFunction (upval), Parent (upval)
		local SetUpResult, SetUpResult2 = setUp(CreateFakeSquadsModule())
		local FnResult = Jest.fn()
		local Callback: (any) -> () = nil
		local Copy = table.clone(Tbl1)
		table.clear(Tbl1)
		table.insert(Tbl1, {
			name = "pending",
			applies = function(): boolean
				return true
			end,
			run = function()
				-- upvalues: PromiseModule (upval), Callback (ref), FnResult (copy)
				return PromiseModule.new(function(p3, _, Callback1: (any) -> ())
					-- upvalues: Callback (upval), FnResult (upval)
					Callback = p3
					Callback1(FnResult)
				end)
			end
		})
		SetUpResult2.onActivated()
		
		for i = #Tbl2, 1, -1 do
			Tbl2[i]()
		end
		table.clear(Tbl2)
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		ExpectFunction(Callback).never.toBeNil()
		Callback("continue")
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		local Count = 0
		
		for _, call in SetUpResult.calls do
			if call.hostInterface == "launch" then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(1)
		local FnResult1 = Jest.fn(function()
			-- upvalues: PromiseModule (upval)
			return PromiseModule.resolve("stop")
		end)
		table.clear(Tbl1)
		table.insert(Tbl1, {
			name = "second",
			applies = function(): boolean
				return true
			end,
			run = FnResult1
		})
		require(Parent.Generated.StateStores.LauncherStateStore).get().press({
			universeId = "1",
			state = "Playable",
			eventContext = "PlayButton",
			referralSource = "Games",
			launchSource = "Tile",
			source = "button"
		})
		ExpectFunction(FnResult1).toHaveBeenCalledTimes(1)
		table.clear(Tbl1)
		
		for _, value in Copy do
			table.insert(Tbl1, value)
		end
	end)
	ItFunction("SHOULD hand a button disposed mid-press to the release wait with its pressed bounds, and press it on a release inside, under launchOnReleaseAfterUnmount", function()
		-- upvalues: Jest (upval), setUp (upval), CreateFakeSquadsModule (upval), v1 (upval), ExpectFunction (upval), v2 (upval), Tbl2 (upval)
		local FnResult = Jest.fn()
		local _, SetUpResult2 = setUp(CreateFakeSquadsModule(), {
			launchOnReleaseAfterUnmount = true,
			onActivated = FnResult
		})
		SetUpResult2.onPressTarget(Instance.new("Frame"))
		local config = {
			position = Vector2.new(0, 0),
			size = Vector2.new(100, 40)
		}
		v1.onPressed(config)
		ExpectFunction(v2).toBeNil()
		
		for i = #Tbl2, 1, -1 do
			Tbl2[i]()
		end
		table.clear(Tbl2)
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		ExpectFunction(v2.bounds).toEqual(config)
		v2.onReleaseInside()
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
	end)
	DescribeFunction("early access", function()
		-- upvalues: DefaultHostFlagsModule (upval), Parent1 (upval), Jest (upval), PromiseModule (upval), ItFunction (upval), setUp (upval), CreateFakeSquadsModule (upval), ExpectFunction (upval), Tbl2 (upval), Signal2_1 (upval), Signal2 (upval)
		local function _(p3)
			-- upvalues: DefaultHostFlagsModule (upval)
			local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
			DefaultHostFlagsModuleResult.FFlagEnableGameJoinEarlyAccess = true
			local P16 = p3 or {}
			for i, value in P16 do
				DefaultHostFlagsModuleResult[i] = value
			end
			return DefaultHostFlagsModuleResult
		end
		
		local function lockGame()
			-- upvalues: Parent1 (upval)
			require(Parent1.Games.Generated.DataStores.PlayabilityDataStore).get().update("1", {
				isPlayable = false,
				playabilityStatus = "PlusSubscriptionRequired"
			})
		end
		
		local function spyRefetches()
			-- upvalues: Jest (upval), Parent1 (upval), PromiseModule (upval)
			return Jest.spyOn(require(Parent1.Games.Generated.DataStores.PlayabilityDataStore).get(), "refetch").mockImplementation(function()
				-- upvalues: PromiseModule (upval)
				return PromiseModule.resolve(nil)
			end), (Jest.spyOn(require(Parent1.Games.Generated.DataStores.GameInfoDataStore).get(), "refetch").mockImplementation(function()
				-- upvalues: PromiseModule (upval)
				return PromiseModule.resolve(nil)
			end))
		end
		
		ItFunction("SHOULD lock a Plus-gated game with enableEarlyAccessState, else read it unavailable", function()
			-- upvalues: setUp (upval), CreateFakeSquadsModule (upval), DefaultHostFlagsModule (upval), lockGame (copy), ExpectFunction (upval), Tbl2 (upval)
			local FakeSquadsModule = CreateFakeSquadsModule()
			local config = {
				enableEarlyAccessState = true,
				isPlayableWhenLoading = false
			}
			local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
			DefaultHostFlagsModuleResult.FFlagEnableGameJoinEarlyAccess = true
			
			for i, value in {} do
				DefaultHostFlagsModuleResult[i] = value
			end
			local _, SetUpResult2 = setUp(FakeSquadsModule, config, DefaultHostFlagsModuleResult)
			lockGame()
			ExpectFunction(SetUpResult2.state(false)).toBe("EarlyAccessLocked")
			local PrimaryResult = SetUpResult2.primary(false)
			ExpectFunction(PrimaryResult.text).toBe("Feature.VirtualEvents.Label.EarlyAccess")
			ExpectFunction(PrimaryResult.buttonVariant).toBe("Subtle")
			ExpectFunction(PrimaryResult.isDisabled).toBe(true)
			ExpectFunction(PrimaryResult.isLoading).toBe(false)
			
			for i1 = #Tbl2, 1, -1 do
				Tbl2[i1]()
			end
			table.clear(Tbl2)
			local FakeSquadsModule1 = CreateFakeSquadsModule()
			local v3 = nil
			local DefaultHostFlagsModuleResult1 = DefaultHostFlagsModule()
			DefaultHostFlagsModuleResult1.FFlagEnableGameJoinEarlyAccess = true
			
			for i2, value1 in {} do
				DefaultHostFlagsModuleResult1[i2] = value1
			end
			local _, SetUpResult2_1 = setUp(FakeSquadsModule1, v3, DefaultHostFlagsModuleResult1)
			lockGame()
			ExpectFunction(SetUpResult2_1.state(false)).toBe("UnplayableOther")
		end)
		ItFunction("SHOULD count down to the unlock time, then poll with a refetch per tick and show loading", function()
			-- upvalues: setUp (upval), CreateFakeSquadsModule (upval), DefaultHostFlagsModule (upval), spyRefetches (copy), lockGame (copy), ExpectFunction (upval), Parent1 (upval)
			local FakeSquadsModule = CreateFakeSquadsModule()
			local config = { enableEarlyAccessState = true }
			local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
			DefaultHostFlagsModuleResult.FFlagEnableGameJoinEarlyAccess = true
			local Config = {
				FStringR20UniverseAccessTime = "+65",
				FIntEarlyAccessPollIntervalSeconds = 5,
				FIntEarlyAccessMaxPollAttempts = 2
			} or {}
			for i, value in Config do
				DefaultHostFlagsModuleResult[i] = value
			end
			local SetUpResult, SetUpResult2 = setUp(FakeSquadsModule, config, DefaultHostFlagsModuleResult)
			local SpyRefetchesResult, SpyRefetchesResult2 = spyRefetches()
			lockGame()
			ExpectFunction(SetUpResult2.primary(false).text).toBe("Feature.RobloxSubscription.Action.JoinIn 1m 5s")
			SetUpResult.advance(1)
			ExpectFunction(SetUpResult2.primary(false).text).toBe("Feature.RobloxSubscription.Action.JoinIn 1m 4s")
			ExpectFunction(SpyRefetchesResult).never.toHaveBeenCalled()
			SetUpResult.advance(64)
			ExpectFunction(SetUpResult2.primary(false).text).toBeNil()
			ExpectFunction(SetUpResult2.primary(false).isLoading).toBe(true)
			ExpectFunction(SpyRefetchesResult).toHaveBeenCalledTimes(1)
			ExpectFunction(SpyRefetchesResult2).toHaveBeenCalledTimes(1)
			SetUpResult.advance(5)
			ExpectFunction(SpyRefetchesResult).toHaveBeenCalledTimes(2)
			SetUpResult.advance(5)
			ExpectFunction(SpyRefetchesResult).toHaveBeenCalledTimes(2)
			require(Parent1.Games.Generated.DataStores.PlayabilityDataStore).get().update("1", { isPlayable = true, playabilityStatus = "Playable" })
			ExpectFunction(SetUpResult2.state(false)).toBe("Playable")
		end)
		ItFunction("SHOULD refetch when the user gains the Plus subscription", function()
			-- upvalues: setUp (upval), CreateFakeSquadsModule (upval), DefaultHostFlagsModule (upval), spyRefetches (copy), lockGame (copy), ExpectFunction (upval), Signal2_1 (upval)
			local FakeSquadsModule = CreateFakeSquadsModule()
			local config = { enableEarlyAccessState = true }
			local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
			DefaultHostFlagsModuleResult.FFlagEnableGameJoinEarlyAccess = true
			
			for i, value in {} do
				DefaultHostFlagsModuleResult[i] = value
			end
			setUp(FakeSquadsModule, config, DefaultHostFlagsModuleResult)
			local SpyRefetchesResult = spyRefetches()
			lockGame()
			ExpectFunction(SpyRefetchesResult).never.toHaveBeenCalled()
			Signal2_1(true)
			ExpectFunction(SpyRefetchesResult).toHaveBeenCalledTimes(1)
		end)
		ItFunction("SHOULD show the Plus tooltip to a subscriber on a small screen until a press, and on close", function()
			-- upvalues: setUp (upval), CreateFakeSquadsModule (upval), DefaultHostFlagsModule (upval), ExpectFunction (upval), Signal2 (upval), Tbl2 (upval)
			local function tooltipButton()
				-- upvalues: setUp (upval), CreateFakeSquadsModule (upval), DefaultHostFlagsModule (upval)
				local FakeSquadsModule = CreateFakeSquadsModule()
				local config = { enableEarlyAccessPlusTooltip = true }
				local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
				DefaultHostFlagsModuleResult.FFlagEnableGameJoinEarlyAccess = true
				local Config = { FStringR20UniverseId = "1" } or {}
				for i, value in Config do
					DefaultHostFlagsModuleResult[i] = value
				end
				local _, SetUpResult2, SetUpResult3 = setUp(FakeSquadsModule, config, DefaultHostFlagsModuleResult)
				SetUpResult3.setViewportSize(Vector2.new(400, 800))
				
				return SetUpResult2, SetUpResult3
			end
			
			local OltipButton, OltipButton2 = tooltipButton()
			ExpectFunction(OltipButton.tooltip(false)).toBeNil()
			Signal2(true)
			ExpectFunction(OltipButton.tooltip(false)).toEqual({
				title = "Feature.RobloxSubscription.ToolTip.EarlyAccess.Title",
				text = "Feature.RobloxSubscription.ToolTip.EarlyAccess.Body",
				isOpen = true
			})
			OltipButton2.setViewportSize(Vector2.new(1280, 720))
			ExpectFunction(OltipButton.tooltip(false)).toBeNil()
			OltipButton2.setViewportSize(Vector2.new(400, 800))
			OltipButton.onActivated()
			ExpectFunction(OltipButton.tooltip(false).isOpen).toBe(false)
			
			for i = #Tbl2, 1, -1 do
				Tbl2[i]()
			end
			table.clear(Tbl2)
			local OltipButton1 = tooltipButton()
			OltipButton1.onTooltipClose()
			ExpectFunction(OltipButton1.tooltip(false).isOpen).toBe(false)
		end)
	end)
	ItFunction("SHOULD subscribe to the breakpoint in no more than 1 place per button (lua-apps: 1), none without a second button", function()
		-- upvalues: Tbl (upval), setUp (upval), CreateFakeSquadsModule (upval), ExpectFunction (upval), Tbl2 (upval), DefaultHostFlagsModule (upval), Parent1 (upval), SignalsModule (upval)
		table.clear(Tbl)
		local _, SetUpResult2 = setUp(CreateFakeSquadsModule({}))
		SetUpResult2.primary(false)
		SetUpResult2.secondary(false)
		local Count = 0
		
		for _ in Tbl do
			Count += 1
		end
		ExpectFunction(Count).toBeLessThanOrEqual(1)
		
		for i = #Tbl2, 1, -1 do
			Tbl2[i]()
		end
		table.clear(Tbl2)
		table.clear(Tbl)
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagLuaAppHidePlayButtonOptionalTextForDualButtons = true
		local _, SetUpResult2_1, SetUpResult3 = setUp(CreateFakeSquadsModule({ party = { 1, 2 } }), nil, DefaultHostFlagsModuleResult)
		require(Parent1.Games.Generated.DataStores.PlayabilityDataStore).get().update("1", {
			isPlayable = true,
			privatePlaytestInfo = { isPlayable = true }
		})
		SetUpResult3.setViewportSize(Vector2.new(400, 800))
		table.insert(Tbl2, (SignalsModule.createEffect(function(p4)
			-- upvalues: SetUpResult2_1 (copy)
			SetUpResult2_1.primary(p4)
			SetUpResult2_1.secondary(p4)
		end)))
		local Count1 = 0
		
		for _ in Tbl do
			Count1 += 1
		end
		ExpectFunction(Count1).toBeGreaterThan(0)
		ExpectFunction(Count1).toBeLessThanOrEqual(1)
	end)
end)