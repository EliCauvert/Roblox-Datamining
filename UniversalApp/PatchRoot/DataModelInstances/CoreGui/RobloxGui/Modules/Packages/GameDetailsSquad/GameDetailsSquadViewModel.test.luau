local Parent = script:FindFirstAncestor("GameDetailsSquad").Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local CreateFakeSquadsModule = require(Parent.Dev.SquadsDev.createFakeSquads)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local v1 = nil
local FFlagEnablePrivatePartyStartJoin2 = true
JestGlobalsModule.jest.mock(Parent.Squads.getSquadsFacade, function()
	-- upvalues: v1 (ref)
	return function()
		-- upvalues: v1 (upval)
		return v1
	end
end)
local GameDetailsSquadViewModelModule = require(script.Parent.GameDetailsSquadViewModel)
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
local list = {
	"Feature.Squads.Action.JoinWithParty",
	"Feature.Squads.Action.JoinWithPrivateParty",
	"Feature.Squads.Label.SoloPlay"
}

local function setUp()
	-- upvalues: list (copy), DefaultHostFlagsModule (copy), FFlagEnablePrivatePartyStartJoin2 (ref), Callback (copy), v1 (ref), CreateFakeSquadsModule (copy), Parent (copy), SignalsModule (copy), GameDetailsSquadViewModelModule (copy)
	local t = {}
	
	for _, value in list do
		t[value] = value
	end
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagEnablePrivatePartyStartJoin2 = FFlagEnablePrivatePartyStartJoin2
	local CallbackResult = Callback({
		localeTables = { ["en-us"] = t },
		flags = DefaultHostFlagsModuleResult
	})
	v1 = CreateFakeSquadsModule({ party = { 1, 2 } })
	require(Parent.Games.Generated.DataStores.GameInfoDataStore).get().update("1", { rootPlaceId = "10" })
	
	return CallbackResult, (GameDetailsSquadViewModelModule({
		routeParameters = SignalsModule.createSignal({ universeId = "1", referralSource = "Games" })
	}))
end

local function _(p1, Method): number
	local Count = 0
	
	for _, call in p1.calls do
		if call.method == Method then
			Count += 1
		end
	end
	return Count
end

DescribeFunction("GameDetailsSquad ViewModel", function()
	-- upvalues: AfterEachFunction (copy), FFlagEnablePrivatePartyStartJoin2 (ref), ItFunction (copy), setUp (copy), ExpectFunction (copy), v1 (ref), Parent (copy)
	AfterEachFunction(function()
		-- upvalues: FFlagEnablePrivatePartyStartJoin2 (upval)
		FFlagEnablePrivatePartyStartJoin2 = true
	end)
	ItFunction("SHOULD list the private party item only while FFlagEnablePrivatePartyStartJoin2 is on", function()
		-- upvalues: setUp (upval), ExpectFunction (upval), FFlagEnablePrivatePartyStartJoin2 (upval)
		local _, SetUpResult2 = setUp()
		ExpectFunction(#SetUpResult2.items(false)).toBe(3)
		FFlagEnablePrivatePartyStartJoin2 = false
		local _, SetUpResult2_1 = setUp()
		local Ids = {}
		
		for _, value in SetUpResult2_1.items(false) do
			table.insert(Ids, value.id)
		end
		ExpectFunction(Ids).toEqual({ "joinWithParty", "soloPlay" })
	end)
	ItFunction("SHOULD create one invite per party item, the private one for a private party server", function()
		-- upvalues: setUp (upval), ExpectFunction (upval), v1 (upval), Parent (upval)
		local SetUpResult, SetUpResult2 = setUp()
		SetUpResult2.onItemActivated("joinWithParty")
		SetUpResult2.onItemActivated("joinWithPrivateParty")
		ExpectFunction(v1.createCalls).toEqual({
			{ rootPlaceId = "10" },
			{
				rootPlaceId = "10",
				inviteType = require(Parent.Squads.SquadsConstants).INVITE_TYPE_PRIVATE_PARTY_SERVER
			}
		})
		local Count = 0
		
		for _, call in SetUpResult.calls do
			if call.method == "launchExperience" then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(0)
		local Count1 = 0
		
		for _, call1 in SetUpResult.calls do
			if call1.method == "goBack" then
				Count1 += 1
			end
		end
		ExpectFunction(Count1).toBe(2)
	end)
	ItFunction("SHOULD launch once by myself with the solo join attempt origin", function()
		-- upvalues: setUp (upval), ExpectFunction (upval), v1 (upval)
		local SetUpResult, SetUpResult2 = setUp()
		SetUpResult2.onItemActivated("soloPlay")
		local List = {}
		
		for _, call in SetUpResult.calls do
			if call.method == "launchExperience" then
				table.insert(List, call.arguments)
			end
		end
		ExpectFunction(#List).toBe(1)
		ExpectFunction(List[1][1]).toBe((tonumber("10")))
		ExpectFunction(List[1][2].referralPage).toBe("Games")
		ExpectFunction(List[1][2].joinAttemptOrigin).toBe("SquadJoinSoloButton")
		ExpectFunction(#v1.createCalls).toBe(0)
		local Count = 0
		
		for _, call1 in SetUpResult.calls do
			if call1.method == "goBack" then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(1)
	end)
end)