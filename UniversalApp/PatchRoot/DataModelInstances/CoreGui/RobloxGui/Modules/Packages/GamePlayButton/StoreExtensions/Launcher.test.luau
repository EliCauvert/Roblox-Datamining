local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local Parent = GamePlayButton.Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local EncodeJsonModule = require(Parent.HttpClient.encodeJson)
local TryJsonDecodeFunction = require(Parent.HttpClient.codecs).tryJsonDecode
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local PromiseModule = require(Parent.Promise)
local GoldenGamePlayIntentModule = require(Parent.Dev.GamePlayButtonDev.Generated.GoldenGamePlayIntent)
local CreateFakeSquadsModule = require(Parent.Dev.SquadsDev.createFakeSquads)
local SessionsModule = require(Parent.Sessionization.Generated.Sessions)
local PlayIntentTelemetryModule = require(Parent.DiscoveryAnalytics.Generated.PlayIntentTelemetry)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local List = {}
Jest.mock(GamePlayButton.launchChecks, function()
	-- upvalues: List (copy)
	return List
end)
local v1 = nil
Jest.mock(Parent.Squads.getSquadsFacade, function()
	-- upvalues: v1 (ref)
	return function()
		-- upvalues: v1 (upval)
		return v1
	end
end)
local v2 = require(Parent.Dev.EngineSignalsDev.createFakeEngineSignals)()
Jest.mock(Parent.EngineSignals.engineMembers, function()
	-- upvalues: v2 (copy)
	return v2.module
end)
local LauncherStateStoreModule = require(GamePlayButton.Generated.StateStores.LauncherStateStore)
local Callback = FakeRuntimeHostsModule(AfterEach)
BeforeEachFunction(function()
	-- upvalues: v2 (copy), List (copy), v1 (ref), CreateFakeSquadsModule (copy)
	v2.engineFeatures.DeferInExperienceRbxmDownload = true
	table.clear(List)
	v1 = CreateFakeSquadsModule({ party = { 1, 2 } })
end)

local function setUp()
	-- upvalues: Callback (copy), DefaultHostFlagsModule (copy), Parent (copy)
	local CallbackResult = Callback({ flags = DefaultHostFlagsModule() })
	require(Parent.Games.Generated.DataStores.GameInfoDataStore).get().update("1", { rootPlaceId = "10" })
	
	return CallbackResult
end

local function request(p1)
	local config = {
		universeId = "1",
		state = "Playable",
		eventContext = "PlayButton",
		referralSource = "Games",
		launchSource = "Tile",
		source = "button"
	}
	local P0 = p1 or {}
	for i, value in P0 do
		config[i] = value
	end
	return config
end

local function launches(p2)
	local List = {}
	
	for _, call in p2.calls do
		if call.hostInterface == "launch" then
			table.insert(List, call.arguments)
		end
	end
	return List
end

local function events(p3, GamePlayIntent)
	local List = {}
	
	for _, value in p3.recorded.telemetry do
		if value.config.eventName == GamePlayIntent then
			table.insert(List, value)
		end
	end
	return List
end

local function check(Continue, Enabled)
	-- upvalues: Jest (copy)
	return {
		name = "fake",
		applies = function(): boolean
			-- upvalues: Enabled (copy)
			return Enabled ~= false
		end,
		run = Jest.fn(function()
			-- upvalues: Continue (copy)
			return Continue
		end)
	}
end

DescribeFunction("Launcher", function()
	-- upvalues: ItFunction (copy), setUp (copy), List (copy), check (copy), PromiseModule (copy), LauncherStateStoreModule (copy), request (copy), ExpectFunction (copy), launches (copy), events (copy), PlayIntentTelemetryModule (copy), v2 (copy), Parent (copy), Jest (copy), SessionsModule (copy), v1 (ref), GoldenGamePlayIntentModule (copy), Callback (copy), DefaultHostFlagsModule (copy), EncodeJsonModule (copy), TryJsonDecodeFunction (copy)
	ItFunction("SHOULD launch through the host with one gamePlayIntent when every check continues", function()
		-- upvalues: setUp (upval), List (upval), check (upval), PromiseModule (upval), LauncherStateStoreModule (upval), request (upval), ExpectFunction (upval), launches (upval), events (upval), PlayIntentTelemetryModule (upval)
		local SetUpResult = setUp()
		table.insert(List, (check(PromiseModule.resolve("continue"))))
		table.insert(List, (check(PromiseModule.resolve("stop"), false)))
		LauncherStateStoreModule.get().press((request()))
		ExpectFunction((launches(SetUpResult))).toEqual({
			{
				tonumber("10"),
				{
					referralPage = "Games",
					source = "Tile",
					universeId = tonumber("1")
				}
			}
		})
		local EventsResult = events(SetUpResult, PlayIntentTelemetryModule.eventNames.gamePlayIntent)
		ExpectFunction(#EventsResult).toBe(1)
		ExpectFunction(EventsResult[1].data.eventContext).toBe("PlayButton")
		ExpectFunction(EventsResult[1].data.customFields.placeId).toBe("10")
		ExpectFunction(EventsResult[1].data.customFields.universeId).toBe("1")
		ExpectFunction(List[2].run).never.toHaveBeenCalled()
	end)
	ItFunction("SHOULD leave the universe id out of the launch while the engine feature is off", function()
		-- upvalues: setUp (upval), v2 (upval), LauncherStateStoreModule (upval), request (upval), ExpectFunction (upval), launches (upval)
		local SetUpResult = setUp()
		v2.engineFeatures.DeferInExperienceRbxmDownload = false
		LauncherStateStoreModule.get().press((request()))
		ExpectFunction((launches(SetUpResult))).toEqual({
			{
				tonumber("10"),
				{ referralPage = "Games", source = "Tile" }
			}
		})
	end)
	ItFunction("SHOULD clear the user vote refused with PlayGame once the launch happens", function()
		-- upvalues: setUp (upval), Parent (upval), LauncherStateStoreModule (upval), request (upval), ExpectFunction (upval)
		setUp()
		local GetResult = require(Parent.Games.Generated.DataStores.UserVoteDataStore).get()
		GetResult.update("1", { canVote = false, reasonForNotVoteable = "PlayGame" })
		GetResult.update("2", { canVote = false, reasonForNotVoteable = "PlayGame" })
		LauncherStateStoreModule.get().press((request()))
		ExpectFunction(GetResult.get("1").data(false)).toBe(nil)
		ExpectFunction(GetResult.get("2").data(false)).never.toBe(nil)
	end)
	ItFunction("SHOULD stop, or reroute instead of launching", function()
		-- upvalues: setUp (upval), List (upval), check (upval), PromiseModule (upval), LauncherStateStoreModule (upval), request (upval), ExpectFunction (upval), launches (upval), Jest (upval), events (upval), PlayIntentTelemetryModule (upval)
		local SetUpResult = setUp()
		table.insert(List, (check(PromiseModule.resolve("stop"))))
		LauncherStateStoreModule.get().press((request()))
		ExpectFunction(#launches(SetUpResult)).toBe(0)
		local FnResult = Jest.fn()
		List[1] = check(PromiseModule.resolve({ reroute = FnResult }))
		LauncherStateStoreModule.get().press((request()))
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		ExpectFunction(#launches(SetUpResult)).toBe(0)
		ExpectFunction(#events(SetUpResult, PlayIntentTelemetryModule.eventNames.gamePlayIntent)).toBe(0)
	end)
	ItFunction("SHOULD end the attempt when a check throws, so the next press runs", function()
		-- upvalues: setUp (upval), check (upval), PromiseModule (upval), List (upval), LauncherStateStoreModule (upval), request (upval), ExpectFunction (upval), launches (upval)
		local SetUpResult = setUp()
		local CheckResult = check(PromiseModule.resolve("continue"))
		
		function CheckResult.run()
			error("engine call threw")
		end
		
		table.insert(List, CheckResult)
		local GetResult = LauncherStateStoreModule.get()
		GetResult.press((request()))
		ExpectFunction(#launches(SetUpResult)).toBe(0)
		ExpectFunction(#SetUpResult.recorded.logs).toBe(1)
		ExpectFunction(SetUpResult.recorded.logs[1].level).toBe("Warning")
		List[1] = check(PromiseModule.resolve("continue"))
		GetResult.press((request()))
		ExpectFunction(#launches(SetUpResult)).toBe(1)
	end)
	ItFunction("SHOULD stop the remaining checks once an account switch ended the attempt", function()
		-- upvalues: setUp (upval), List (upval), check (upval), PromiseModule (upval), LauncherStateStoreModule (upval), request (upval), ExpectFunction (upval), launches (upval)
		local SetUpResult = setUp()
		
		local function v40(_) end
		
		table.insert(List, (check(PromiseModule.new(function(p4)
			-- upvalues: v40 (ref)
			v40 = p4
		end))))
		table.insert(List, (check(PromiseModule.resolve("continue"))))
		LauncherStateStoreModule.get().press((request()))
		SetUpResult.set.userId(2)
		v40("continue")
		ExpectFunction(List[2].run).never.toHaveBeenCalled()
		ExpectFunction(#launches(SetUpResult)).toBe(0)
	end)
	ItFunction("SHOULD ignore a second press while a check runs, and cancel nothing on a route change", function()
		-- upvalues: setUp (upval), Jest (upval), List (upval), check (upval), PromiseModule (upval), LauncherStateStoreModule (upval), request (upval), ExpectFunction (upval), launches (upval)
		local SetUpResult = setUp()
		local FnResult = Jest.fn()
		table.insert(List, (check(PromiseModule.new(function(_, _, Callback: (any) -> ())
			-- upvalues: FnResult (copy)
			Callback(FnResult)
		end))))
		local GetResult = LauncherStateStoreModule.get()
		GetResult.press((request()))
		GetResult.press((request()))
		ExpectFunction(List[1].run).toHaveBeenCalledTimes(1)
		SetUpResult.set.route("GameDetails")
		ExpectFunction(FnResult).toHaveBeenCalledTimes(0)
		ExpectFunction(#launches(SetUpResult)).toBe(0)
	end)
	ItFunction("SHOULD let a press for another place supersede a check that never settles, and ignore one for the same place", function()
		-- upvalues: setUp (upval), Parent (upval), Jest (upval), PromiseModule (upval), List (upval), LauncherStateStoreModule (upval), request (upval), ExpectFunction (upval), launches (upval)
		local SetUpResult = setUp()
		require(Parent.Games.Generated.DataStores.GameInfoDataStore).get().update("2", { rootPlaceId = "20" })
		local FnResult = Jest.fn()
		local config = {
			name = "stalled",
			applies = function(): boolean
				return true
			end,
			run = Jest.fn(function(p4)
				-- upvalues: PromiseModule (upval), FnResult (copy)
				return if p4.universeId == "1" then PromiseModule.new(function(_, _, Callback: (any) -> ())
					-- upvalues: FnResult (upval)
					Callback(FnResult)
				end) else PromiseModule.resolve("continue")
			end)
		}
		table.insert(List, config)
		local GetResult = LauncherStateStoreModule.get()
		GetResult.press((request()))
		GetResult.press((request()))
		ExpectFunction(config.run).toHaveBeenCalledTimes(1)
		ExpectFunction(FnResult).toHaveBeenCalledTimes(0)
		GetResult.press((request({ universeId = "2" })))
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		ExpectFunction(config.run).toHaveBeenCalledTimes(2)
		ExpectFunction((launches(SetUpResult))).toEqual({
			{
				20,
				{ referralPage = "Games", universeId = 2, source = "Tile" }
			}
		})
		GetResult.press((request()))
		ExpectFunction(config.run).toHaveBeenCalledTimes(3)
	end)
	ItFunction("SHOULD leave an attempt with an open modal alone when another place is pressed", function()
		-- upvalues: setUp (upval), List (upval), LauncherStateStoreModule (upval), request (upval), ExpectFunction (upval), launches (upval)
		local SetUpResult = setUp()
		local List1 = {}
		local Count = 0
		table.insert(List, {
			name = "upsell",
			applies = function(): boolean
				return true
			end,
			run = function(_, _, Callback)
				-- upvalues: Count (ref), List1 (copy)
				Count += 1
				
				return Callback(function()
					return function() end
				end):andThen(function(Result): string
					-- upvalues: List1 (upval)
					table.insert(List1, Result or "none")
					
					return "stop"
				end)
			end
		})
		local GetResult = LauncherStateStoreModule.get()
		GetResult.press((request()))
		GetResult.press((request({ universeId = "2" })))
		GetResult.answer("action")
		ExpectFunction(Count).toBe(1)
		ExpectFunction(List1).toEqual({ "action" })
		ExpectFunction(#launches(SetUpResult)).toBe(0)
	end)
	ItFunction("SHOULD label a press with its requester's route, not the focused one, and the focused one without a requester route", function()
		-- upvalues: setUp (upval), List (upval), check (upval), PromiseModule (upval), LauncherStateStoreModule (upval), request (upval), ExpectFunction (upval)
		setUp().set.route("Focused")
		table.insert(List, (check(PromiseModule.resolve("continue"))))
		local GetResult = LauncherStateStoreModule.get()
		GetResult.press((request({ pageName = "OwnerPage" })))
		GetResult.press((request({ pageName = nil })))
		local Calls = List[1].run.mock.calls
		ExpectFunction(Calls[1][2].pageName).toBe("OwnerPage")
		ExpectFunction(Calls[2][2].pageName).toBe("Focused")
	end)
	ItFunction("SHOULD resolve an awaited modal with its answer, and with nil on a close", function()
		-- upvalues: setUp (upval), Jest (upval), List (upval), LauncherStateStoreModule (upval), request (upval), ExpectFunction (upval)
		setUp()
		local Callback: (any) -> () = nil
		local FnResult = Jest.fn()
		local List1 = {}
		table.insert(List, {
			name = "upsell",
			applies = function(): boolean
				return true
			end,
			run = function(_, _, Callback1)
				-- upvalues: Callback (ref), FnResult (copy), List1 (copy)
				return Callback1(function(p4)
					-- upvalues: Callback (upval), FnResult (upval)
					Callback = p4
					
					return FnResult
				end):andThen(function(Result): string
					-- upvalues: List1 (upval)
					table.insert(List1, Result or "none")
					
					return "stop"
				end)
			end
		})
		local GetResult = LauncherStateStoreModule.get()
		GetResult.press((request()))
		GetResult.answer("action")
		GetResult.press((request()))
		Callback("user")
		ExpectFunction(List1).toEqual({ "action", "none" })
	end)
	ItFunction("SHOULD throttle a repeat launch of the same game", function()
		-- upvalues: setUp (upval), LauncherStateStoreModule (upval), request (upval), ExpectFunction (upval), launches (upval)
		local SetUpResult = setUp()
		local GetResult = LauncherStateStoreModule.get()
		GetResult.press((request()))
		GetResult.press((request()))
		ExpectFunction(#launches(SetUpResult)).toBe(1)
		SetUpResult.advance(3)
		GetResult.press((request()))
		ExpectFunction(#launches(SetUpResult)).toBe(2)
	end)
	ItFunction("SHOULD start the hover tile's game play session once for a launch, not for a throttled or a refused press", function()
		-- upvalues: setUp (upval), LauncherStateStoreModule (upval), SessionsModule (upval), request (upval), ExpectFunction (upval), launches (upval), List (upval), check (upval), PromiseModule (upval)
		local SetUpResult = setUp()
		local GetResult = LauncherStateStoreModule.get()
		local GamePlayFromHoverTile = SessionsModule.gamePlayFromHoverTile
		GamePlayFromHoverTile.remove()
		GetResult.press((request()))
		ExpectFunction(GamePlayFromHoverTile.exists()).toBe(false)
		SetUpResult.advance(3)
		GetResult.press((request({ fromHoverTile = true })))
		ExpectFunction(#launches(SetUpResult)).toBe(2)
		ExpectFunction(GamePlayFromHoverTile.exists()).toBe(true)
		GamePlayFromHoverTile.remove()
		GetResult.press((request({ fromHoverTile = true })))
		ExpectFunction(#launches(SetUpResult)).toBe(2)
		ExpectFunction(GamePlayFromHoverTile.exists()).toBe(false)
		SetUpResult.advance(3)
		table.insert(List, (check(PromiseModule.resolve("stop"))))
		GetResult.press((request({ fromHoverTile = true })))
		ExpectFunction(#launches(SetUpResult)).toBe(2)
		ExpectFunction(GamePlayFromHoverTile.exists()).toBe(false)
	end)
	ItFunction("SHOULD create one invite and no gamePlayIntent for the party press", function()
		-- upvalues: setUp (upval), LauncherStateStoreModule (upval), request (upval), ExpectFunction (upval), v1 (upval), Parent (upval), launches (upval), events (upval), PlayIntentTelemetryModule (upval)
		local SetUpResult = setUp()
		local GetResult = LauncherStateStoreModule.get()
		GetResult.press((request({ state = "PlayableWithParty" })))
		GetResult.press((request({ state = "PlayableWithParty", isPrivateParty = true })))
		ExpectFunction(v1.createCalls).toEqual({
			{ rootPlaceId = "10" },
			{
				rootPlaceId = "10",
				inviteType = require(Parent.Squads.SquadsConstants).INVITE_TYPE_PRIVATE_PARTY_SERVER
			}
		})
		ExpectFunction(#launches(SetUpResult)).toBe(0)
		ExpectFunction(#events(SetUpResult, PlayIntentTelemetryModule.eventNames.gamePlayIntent)).toBe(0)
	end)
	ItFunction("SHOULD send invalidPlayIntent for a state that cannot play", function()
		-- upvalues: setUp (upval), LauncherStateStoreModule (upval), request (upval), events (upval), PlayIntentTelemetryModule (upval), ExpectFunction (upval), launches (upval)
		local SetUpResult = setUp()
		LauncherStateStoreModule.get().press((request({
			state = "WaitingForParty",
			eventContext = "SquadContextualMenu"
		})))
		local EventsResult = events(SetUpResult, PlayIntentTelemetryModule.eventNames.invalidPlayIntent)
		ExpectFunction(#EventsResult).toBe(1)
		ExpectFunction(EventsResult[1].data.eventContext).toBe("SquadContextualMenu")
		ExpectFunction(EventsResult[1].data.customFields.playButtonState).toBe("WaitingForParty")
		ExpectFunction(#launches(SetUpResult)).toBe(0)
	end)
	
	local function recordedIntents(p4)
		-- upvalues: PlayIntentTelemetryModule (upval)
		local List = {}
		
		for _, value in p4.recorded.telemetry do
			local EventName = value.config.eventName
			
			if EventName == PlayIntentTelemetryModule.eventNames.gamePlayIntent then
				local Copy = table.clone(value.data.customFields)
				Copy.interactionUuid = "<GenerateGUID>"
				table.insert(List, {
					kind = "logEvent",
					eventName = EventName,
					backends = value.config.backends,
					throttlingPercentage = value.config.throttlingPercentage,
					eventContext = value.data.eventContext,
					standardizedFields = value.data.standardizedFields,
					customFields = Copy
				})
			end
		end
		return List
	end
	
	local function goldenIntents(ExperienceTile)
		-- upvalues: PlayIntentTelemetryModule (upval)
		local List = {}
		
		for _, call in ExperienceTile.calls do
			if call.eventName == PlayIntentTelemetryModule.eventNames.gamePlayIntent then
				table.insert(List, call)
			end
		end
		return List
	end
	
	ItFunction("SHOULD send the golden play button gamePlayIntent for a launch", function()
		-- upvalues: GoldenGamePlayIntentModule (upval), Callback (upval), Parent (upval), LauncherStateStoreModule (upval), request (upval), ExpectFunction (upval), recordedIntents (copy), goldenIntents (copy), launches (upval)
		local PlayButton = GoldenGamePlayIntentModule["play-button"]
		local EventDetails = PlayButton.input.eventDetails
		local CallbackResult = Callback()
		require(Parent.Games.Generated.DataStores.GameInfoDataStore).get().update(EventDetails.universeId, { rootPlaceId = tostring(EventDetails.rootPlaceId) })
		LauncherStateStoreModule.get().press((request({
			universeId = EventDetails.universeId,
			referralSource = EventDetails.referralSource
		})))
		ExpectFunction((recordedIntents(CallbackResult))).toEqual((goldenIntents(PlayButton)))
		ExpectFunction(#launches(CallbackResult)).toBe(1)
	end)
	ItFunction("SHOULD send the golden SDUI tile gamePlayIntent for a launch with the tile's fields", function()
		-- upvalues: GoldenGamePlayIntentModule (upval), Callback (upval), Parent (upval), LauncherStateStoreModule (upval), request (upval), ExpectFunction (upval), recordedIntents (copy), goldenIntents (copy)
		local ExperienceTile = GoldenGamePlayIntentModule["experience-tile"]
		local Copy = table.clone(ExperienceTile.input.eventDetails)
		local CallbackResult = Callback()
		require(Parent.Games.Generated.DataStores.GameInfoDataStore).get().update(Copy.universeId, { rootPlaceId = tostring(Copy.rootPlaceId) })
		local ActionType = Copy.actionType
		Copy.actionType = nil
		Copy.rootPlaceId = tostring(Copy.rootPlaceId)
		Copy.eventContext = ExperienceTile.input.eventContext
		LauncherStateStoreModule.get().press((request({
			universeId = Copy.universeId,
			gamePlayIntent = Copy,
			actionType = ActionType
		})))
		ExpectFunction((recordedIntents(CallbackResult))).toEqual((goldenIntents(ExperienceTile)))
	end)
	ItFunction("SHOULD report the launched place when the tile's play intent has no place ids", function()
		-- upvalues: setUp (upval), LauncherStateStoreModule (upval), request (upval), events (upval), PlayIntentTelemetryModule (upval), ExpectFunction (upval)
		local SetUpResult = setUp()
		LauncherStateStoreModule.get().press((request({ gamePlayIntent = { eventContext = "ExperienceTile" } })))
		local EventsResult = events(SetUpResult, PlayIntentTelemetryModule.eventNames.gamePlayIntent)
		ExpectFunction(#EventsResult).toBe(1)
		ExpectFunction(EventsResult[1].data.customFields.placeId).toBe("10")
		ExpectFunction(EventsResult[1].data.customFields.rootPlaceId).toBe((tonumber("10")))
	end)
	
	local function opened(p5)
		local List = {}
		
		for _, call in p5.calls do
			if call.method == "showDialog" then
				table.insert(List, call.arguments[1].routeParameters.surface)
			end
		end
		return List
	end
	
	ItFunction("SHOULD open the unified purchase prompt under FFlagShipUnifiedPurchaseFlowToPaidAccess, else the legacy one", function()
		-- upvalues: DefaultHostFlagsModule (upval), Callback (upval), LauncherStateStoreModule (upval), request (upval), ExpectFunction (upval), opened (copy)
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagShipUnifiedPurchaseFlowToPaidAccess = true
		local CallbackResult = Callback({ flags = DefaultHostFlagsModuleResult })
		LauncherStateStoreModule.get().press((request({ state = "PaidAccess" })))
		ExpectFunction((opened(CallbackResult))).toEqual({ "UnifiedPurchasePrompt" })
		local DefaultHostFlagsModuleResult1 = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult1.FFlagShipUnifiedPurchaseFlowToPaidAccess = false
		local CallbackResult1 = Callback({ flags = DefaultHostFlagsModuleResult1 })
		LauncherStateStoreModule.get().press((request({ state = "PaidAccess" })))
		ExpectFunction((opened(CallbackResult1))).toEqual({ "PurchaseGame" })
	end)
	ItFunction("SHOULD prepare the Fiat purchase, then open its checkout and send unlockPlayIntent", function()
		-- upvalues: setUp (upval), Parent (upval), EncodeJsonModule (upval), LauncherStateStoreModule (upval), request (upval), events (upval), ExpectFunction (upval), TryJsonDecodeFunction (upval), opened (copy)
		local SetUpResult = setUp()
		require(Parent.Games.Generated.DataStores.ProductInfoDataStore).get().update("1", { fiatBasePriceId = "price" })
		local Bodies = {}
		SetUpResult.respond(function(p6)
			-- upvalues: Bodies (copy), EncodeJsonModule (upval)
			table.insert(Bodies, p6.body)
			
			return {
				ok = true,
				status = 200,
				body = EncodeJsonModule({
					checkoutUrl = EncodeJsonModule({ checkoutUrl = "https://checkout" })
				}),
				headers = {}
			}
		end)
		local GetResult = LauncherStateStoreModule.get()
		GetResult.press((request({ state = "FiatPaidAccess" })))
		local UnlockPlayIntent = events(SetUpResult, "unlockPlayIntent")
		ExpectFunction(#UnlockPlayIntent).toBe(1)
		ExpectFunction(UnlockPlayIntent[1].data.customFields.upsellName).toBe("FiatPurchase")
		ExpectFunction(#Bodies).toBe(1)
		ExpectFunction(TryJsonDecodeFunction(Bodies[1])).toEqual({ expected_base_price_id = "price", root_place_id = "10" })
		task.wait()
		ExpectFunction((opened(SetUpResult))).toEqual({ "FiatPurchasePage" })
		ExpectFunction(GetResult.isPreparingPurchase(false, "1")).toBe(false)
	end)
	ItFunction("SHOULD not open the Fiat checkout when the account changed during the request", function()
		-- upvalues: setUp (upval), Parent (upval), EncodeJsonModule (upval), LauncherStateStoreModule (upval), request (upval), ExpectFunction (upval), opened (copy)
		local SetUpResult = setUp()
		require(Parent.Games.Generated.DataStores.ProductInfoDataStore).get().update("1", { fiatBasePriceId = "price" })
		SetUpResult.respond(function()
			-- upvalues: SetUpResult (copy), EncodeJsonModule (upval)
			SetUpResult.set.userId(2)
			
			return {
				ok = true,
				status = 200,
				body = EncodeJsonModule({
					checkoutUrl = EncodeJsonModule({ checkoutUrl = "https://checkout" })
				}),
				headers = {}
			}
		end)
		LauncherStateStoreModule.get().press((request({ state = "FiatPaidAccess" })))
		task.wait()
		ExpectFunction((opened(SetUpResult))).toEqual({})
	end)
	ItFunction("SHOULD give each runtime host its own Launcher", function()
		-- upvalues: Callback (upval), LauncherStateStoreModule (upval), ExpectFunction (upval)
		Callback()
		local GetResult = LauncherStateStoreModule.get()
		Callback()
		ExpectFunction(LauncherStateStoreModule.get()).never.toBe(GetResult)
	end)
end)