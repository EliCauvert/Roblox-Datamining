local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local CreateFakeSquadsModule = require(Parent.Dev.SquadsDev.createFakeSquads)
local SignalsModule = require(Parent.Signals)
local GamePlayButtonTelemetryModule = require(script.Parent.Parent.Parent.Generated.GamePlayButtonTelemetry)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
Jest.mock(Parent.Squads.getSquadsFacade, function()
	-- upvalues: CreateFakeSquadsModule (copy)
	local FakeSquadsModule = CreateFakeSquadsModule()
	
	return function()
		-- upvalues: FakeSquadsModule (copy)
		return FakeSquadsModule
	end
end)
local Tbl = {}
Jest.mock(Parent.Impressions.attachImpressions, function()
	-- upvalues: Jest (copy), Parent (copy), Tbl (copy)
	local RequireActualResult = Jest.requireActual(Parent.Impressions.attachImpressions)
	
	return function(p1, Identity, Sources)
		-- upvalues: Tbl (upval), RequireActualResult (copy)
		table.insert(Tbl, { identity = Identity, sources = Sources })
		
		return RequireActualResult(p1, Identity, Sources)
	end
end)
local PlayButtonContextualMessageModule = require(script:FindFirstAncestor("Components").PlayButtonContextualMessage)
local LocaleTables = {
	["en-us"] = {
		["Feature.ExperienceDetails.PlayButtonMessage.AgreeToNotice"] = "Feature.ExperienceDetails.PlayButtonMessage.AgreeToNotice",
		["Feature.ExperienceDetails.UnplayableError.UnplayableOther"] = "Feature.ExperienceDetails.UnplayableError.UnplayableOther",
		["Feature.ExperienceDetails.UnplayableError.GameUnapproved"] = "Feature.ExperienceDetails.UnplayableError.GameUnapproved",
		["Feature.ExperienceDetails.UnplayableError.DeviceRestrictedCustom"] = "{device}"
	}
}
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local function setUp(p1, Policies, p2, Flags)
	-- upvalues: Callback (copy), LocaleTables (copy), Parent (copy), CreateViewModelParentModule (copy), List (copy), PlayButtonContextualMessageModule (copy)
	local CallbackResult = Callback(nil, {
		localeTables = LocaleTables,
		policies = Policies,
		flags = Flags
	})
	require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get().update("1", p1)
	require(Parent.Games.Generated.DataStores.GameInfoDataStore).get().update("1", p2 or { rootPlaceId = "10", maxPlayers = 10 })
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	table.insert(List, ViewModelParentModule2)
	local config = {
		universeId = "1",
		fetchDelaySec = 0,
		pageContext = "Home"
	}
	
	return CallbackResult, (ViewModelParentModule.createChild(PlayButtonContextualMessageModule.definition, function()
		-- upvalues: config (copy)
		return config
	end)())
end

DescribeFunction("PlayButtonContextualMessage ViewModel", function()
	-- upvalues: ItFunction (copy), setUp (copy), ExpectFunction (copy), Callback (copy), LocaleTables (copy), SignalsModule (copy), CreateViewModelParentModule (copy), List (copy), PlayButtonContextualMessageModule (copy), DefaultHostFlagsModule (copy), Tbl (copy), GamePlayButtonTelemetryModule (copy), Parent (copy)
	ItFunction("SHOULD show the legal notice over the server text on a playable game", function()
		-- upvalues: setUp (upval), ExpectFunction (upval)
		local _, SetUpResult2 = setUp({
			isPlayable = true,
			playabilityStatus = "Playable",
			unplayableDisplayText = "Server"
		}, { experienceDetailsNoticeType = "InExperiencePurchase" })
		ExpectFunction(SetUpResult2.message(false)).toBe("Feature.ExperienceDetails.PlayButtonMessage.AgreeToNotice")
	end)
	ItFunction("policy default: experienceDetailsNoticeType (unset shows the server text)", function()
		-- upvalues: setUp (upval), ExpectFunction (upval)
		local _, SetUpResult2 = setUp({
			isPlayable = true,
			playabilityStatus = "Playable",
			unplayableDisplayText = "Server"
		})
		ExpectFunction(SetUpResult2.message(false)).never.toBe("Feature.ExperienceDetails.PlayButtonMessage.AgreeToNotice")
	end)
	ItFunction("SHOULD build a new ViewModel when the node's universe changes", function()
		-- upvalues: Callback (upval), LocaleTables (upval), SignalsModule (upval), CreateViewModelParentModule (upval), List (upval), PlayButtonContextualMessageModule (upval), ExpectFunction (upval)
		Callback(nil, { localeTables = LocaleTables })
		local _1, _12 = SignalsModule.createSignal("1")
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		table.insert(List, ViewModelParentModule2)
		local Child = ViewModelParentModule.createChild(PlayButtonContextualMessageModule.definition, function(p1)
			-- upvalues: _1 (copy)
			return {
				fetchDelaySec = 0,
				pageContext = "Home",
				universeId = _1(p1)
			}
		end)
		local ChildResult = Child(false)
		_12("2")
		ExpectFunction(Child(false)).never.toBe(ChildResult)
	end)
	ItFunction("SHOULD recompute the message when experienceDetailsNoticeType is set again", function()
		-- upvalues: setUp (upval), SignalsModule (upval), ExpectFunction (upval)
		local SetUpResult, SetUpResult2 = setUp({
			isPlayable = true,
			playabilityStatus = "Playable",
			unplayableDisplayText = "Server"
		}, { experienceDetailsNoticeType = "InExperiencePurchase" })
		local List = {}
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: SetUpResult2 (copy), List (copy)
			table.insert(List, (SetUpResult2.message(p1)))
		end)
		ExpectFunction(List[#List]).toBe("Feature.ExperienceDetails.PlayButtonMessage.AgreeToNotice")
		SetUpResult.set.policies({})
		ExpectFunction(List[#List]).never.toBe("Feature.ExperienceDetails.PlayButtonMessage.AgreeToNotice")
		Effect()
	end)
	ItFunction("SHOULD show nothing on a Plus-gated early access game", function()
		-- upvalues: DefaultHostFlagsModule (upval), setUp (upval), ExpectFunction (upval)
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagEnableGameJoinEarlyAccess = true
		local _, SetUpResult2 = setUp({
			isPlayable = false,
			playabilityStatus = "PlusSubscriptionRequired",
			unplayableDisplayText = "Server"
		}, nil, nil, DefaultHostFlagsModuleResult)
		ExpectFunction(SetUpResult2.message(false)).toBe(nil)
	end)
	ItFunction("SHOULD show the server text", function()
		-- upvalues: setUp (upval), ExpectFunction (upval)
		local _, SetUpResult2 = setUp({
			isPlayable = false,
			playabilityStatus = "GameUnapproved",
			unplayableDisplayText = "Server"
		})
		ExpectFunction(SetUpResult2.message(false)).toBe("Server")
	end)
	ItFunction("SHOULD show the status's launch error without server text", function()
		-- upvalues: setUp (upval), ExpectFunction (upval)
		local _, SetUpResult2 = setUp({ isPlayable = false, playabilityStatus = "GameUnapproved" })
		ExpectFunction(SetUpResult2.message(false)).toBe("Feature.ExperienceDetails.UnplayableError.GameUnapproved")
	end)
	ItFunction("SHOULD show the default launch error without a root place", function()
		-- upvalues: setUp (upval), ExpectFunction (upval)
		local _, SetUpResult2 = setUp({ isPlayable = false, playabilityStatus = "GameUnapproved" }, nil, { maxPlayers = 10 })
		ExpectFunction(SetUpResult2.message(false)).toBe("Feature.ExperienceDetails.UnplayableError.UnplayableOther")
	end)
	ItFunction("SHOULD name the platform on a device-restricted game", function()
		-- upvalues: setUp (upval), ExpectFunction (upval)
		local _, SetUpResult2 = setUp({
			isPlayable = false,
			playabilityStatus = "DeviceRestricted"
		}, { platformDisplayName = "Xbox" })
		ExpectFunction(SetUpResult2.message(false)).toBe("Xbox")
	end)
	ItFunction("policy default: platformDisplayName (unset names no platform)", function()
		-- upvalues: setUp (upval), ExpectFunction (upval)
		local _, SetUpResult2 = setUp({
			isPlayable = false,
			playabilityStatus = "DeviceRestricted"
		})
		ExpectFunction(SetUpResult2.message(false)).toBe("Feature.ExperienceDetails.UnplayableError.DeviceRestrictedDefault")
	end)
	ItFunction("SHOULD send one impression per non-empty batch with the page as context", function()
		-- upvalues: Tbl (upval), setUp (upval), GamePlayButtonTelemetryModule (upval), ExpectFunction (upval)
		table.clear(Tbl)
		local SetUpResult = setUp({ isPlayable = false, playabilityStatus = "GameUnapproved" })
		local Entry = Tbl[#Tbl]
		local SendResult: (any) -> () = Entry.sources.send(false)
		SendResult({})
		SendResult({ 1 })
		local List = {}
		
		for _, value in SetUpResult.recorded.telemetry do
			if value.config.eventName == GamePlayButtonTelemetryModule.eventNames.playButtonContextualMessageImpression then
				table.insert(List, value.data)
			end
		end
		ExpectFunction(#List).toBe(1)
		ExpectFunction(List[1].eventContext).toBe("Home")
		ExpectFunction(List[1].customFields).toEqual({
			universeId = "1",
			playabilityStatus = "GameUnapproved",
			contextualMessage = "Feature.ExperienceDetails.UnplayableError.GameUnapproved"
		})
		ExpectFunction(Entry.sources.impressionsTag(false)).toBe("PLAY_BUTTON_CONTEXTUAL_MESSAGE_1_GameUnapproved")
	end)
	ItFunction("SHOULD attach its surface once, under its route entry's key, across its page being covered and uncovered", function()
		-- upvalues: Tbl (upval), Callback (upval), LocaleTables (upval), Parent (upval), SignalsModule (upval), CreateViewModelParentModule (upval), List (upval), PlayButtonContextualMessageModule (upval), ExpectFunction (upval)
		table.clear(Tbl)
		Callback(nil, { localeTables = LocaleTables })
		require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get().update("1", { isPlayable = false, playabilityStatus = "GameUnapproved" })
		require(Parent.Games.Generated.DataStores.GameInfoDataStore).get().update("1", { rootPlaceId = "10", maxPlayers = 10 })
		local Signal, Signal2 = SignalsModule.createSignal(true)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ entryKey = "entry-1", attached = Signal })
		table.insert(List, ViewModelParentModule2)
		ViewModelParentModule.createChild(PlayButtonContextualMessageModule.definition, function()
			return {
				universeId = "1",
				fetchDelaySec = 0,
				pageContext = "Home"
			}
		end)()
		ExpectFunction(#Tbl).toBe(1)
		Signal2(false)
		Signal2(true)
		ExpectFunction(#Tbl).toBe(1)
		ExpectFunction(Tbl[1].identity.entryKey).toBe("entry-1")
	end)
end)