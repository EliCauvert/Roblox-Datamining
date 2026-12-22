local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateFakeNotificationServiceModule = require(Parent.Dev.RealtimeDev.createFakeNotificationService)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Flags = require(Parent.Dev.HostDev.defaultHostFlags)()
Flags.isSquadEnabled = true
local SquadsConstantsModule = require(Squads.SquadsConstants)
local PartySyncDriverModule = require(Squads.PartySyncDriver)
local GetServiceFunction = game.GetService
local v1 = nil
BeforeAllFunction(function()
	-- upvalues: Jest (copy), v1 (ref), GetServiceFunction (copy)
	Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: v1 (upval), GetServiceFunction (upval)
		return if p1 == "NotificationService" then v1 else GetServiceFunction(game, p1)
	end)
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
local StartResults = {}
AfterEachFunction(function()
	-- upvalues: StartResults (copy)
	for _, startResult in StartResults do
		startResult()
	end
	table.clear(StartResults)
end)

local function groupUp(GroupUpId, p1)
	local config = {
		initiatorId = 1,
		createdAtTime = "2024-01-01T00:00:00Z",
		updatedAtTime = "2024-01-01T00:00:10Z",
		parentChannelId = "channel-1",
		groupUpId = GroupUpId,
		members = { { userId = 1 }, { userId = 2 } },
		invitees = {}
	}
	local P3 = p1 or {}
	for i, value in P3 do
		config[i] = value
	end
	return config
end

local function _(GroupUpId, p2)
	-- upvalues: groupUp (copy)
	local GroupUpResult = groupUp(GroupUpId, p2)
	GroupUpResult.squadId = GroupUpResult.groupUpId
	GroupUpResult.groupUpId = nil
	
	return GroupUpResult
end

local _ = function(p2)
	-- upvalues: Parent (copy)
	return require(Parent.HttpClient.encodeJson)(p2)
end

local function setup(p2)
	-- upvalues: Callback (copy), Flags (copy), v1 (ref), CreateFakeNotificationServiceModule (copy), Parent (copy), Squads (copy), PartySyncDriverModule (copy), SquadsConstantsModule (copy)
	local CallbackResult = Callback({
		policies = if p2 then p2.policies else nil,
		flags = Flags
	})
	v1 = CreateFakeNotificationServiceModule()
	CallbackResult.set.userId(1)
	local Paths = {}
	local Active = nil
	CallbackResult.respond(function(p3)
		-- upvalues: Paths (copy), Active (ref), Parent (upval)
		local Match: string = string.match(p3.url, "^https://[^/]+(/[^?]*)") or p3.url
		table.insert(Paths, Match)
		
		return if string.find(Match, "active-status", 1, true) then {
			ok = true,
			status = 200,
			body = require(Parent.HttpClient.encodeJson)({ groupUp = Active }),
			headers = {}
		} else { ok = true, status = 200, body = "{}", headers = {} }
	end)
	local GetResult = require(Squads.Generated.StateStores.PartyStateStore).get()
	local GetResult1 = require(Squads.Generated.StateStores.ChatEligibilityStateStore).get()
	
	return {
		host = CallbackResult,
		driver = PartySyncDriverModule({
			host = CallbackResult,
			party = GetResult,
			invite = require(Squads.Generated.StateStores.InviteStateStore).get(),
			chat = GetResult1
		}),
		party = GetResult,
		chat = GetResult1,
		paths = Paths,
		setActive = function(Value)
			-- upvalues: Active (ref)
			Active = Value
		end,
		fire = function(COMMUNICATIONCHANNELNAMESPACE)
			-- upvalues: v1 (upval), SquadsConstantsModule (upval), Parent (upval)
			v1.fire(SquadsConstantsModule.COMMUNICATION_CHANNEL_NAMESPACE, require(Parent.HttpClient.encodeJson)(COMMUNICATIONCHANNELNAMESPACE), "")
		end
	}
end

local _ = function(p2)
	p2.chat.applyMetadata({ isChatEnabled = true })
	p2.chat.applyThirdPartyStatus("NotRestricted")
end

local function countPaths(p2, Pattern): number
	local Count = 0
	
	for _, path in p2.paths do
		if string.find(path, Pattern, 1, true) then
			Count += 1
		end
	end
	return Count
end

DescribeFunction("the stored party id", function()
	-- upvalues: ItFunction (copy), setup (copy), groupUp (copy), SquadsConstantsModule (copy), StartResults (copy), ExpectFunction (copy), countPaths (copy)
	ItFunction("fetches the party once for a valid stored id with none, and keeps the id with the party", function()
		-- upvalues: setup (upval), groupUp (upval), SquadsConstantsModule (upval), StartResults (upval), ExpectFunction (upval), countPaths (upval)
		local SetupResult = setup()
		SetupResult.setActive((groupUp("11111111-2222-3333-4444-555555555555")))
		SetupResult.host.set.userId(1)
		SetupResult.host.storageValues[SquadsConstantsModule.ACTIVE_PARTY_STORAGE_KEY] = "11111111-2222-3333-4444-555555555555"
		StartResults[#StartResults + 1] = SetupResult.driver.start()
		SetupResult.chat.applyMetadata({ isChatEnabled = true })
		SetupResult.chat.applyThirdPartyStatus("NotRestricted")
		ExpectFunction((countPaths(SetupResult, "active-status"))).toBe(1)
		ExpectFunction(SetupResult.party.getPartyId(false)).toBe("11111111-2222-3333-4444-555555555555")
		ExpectFunction(SetupResult.host.storageValues[SquadsConstantsModule.ACTIVE_PARTY_STORAGE_KEY]).toBe("11111111-2222-3333-4444-555555555555")
	end)
	ItFunction("clears the party and the id when the stored id is invalid or differs", function()
		-- upvalues: setup (upval), SquadsConstantsModule (upval), StartResults (upval), ExpectFunction (upval), countPaths (upval), groupUp (upval)
		local SetupResult = setup()
		SetupResult.host.storageValues[SquadsConstantsModule.ACTIVE_PARTY_STORAGE_KEY] = "not-a-uuid"
		StartResults[#StartResults + 1] = SetupResult.driver.start()
		SetupResult.chat.applyMetadata({ isChatEnabled = true })
		SetupResult.chat.applyThirdPartyStatus("NotRestricted")
		ExpectFunction((countPaths(SetupResult, "active-status"))).toBe(0)
		ExpectFunction(SetupResult.host.storageValues[SquadsConstantsModule.ACTIVE_PARTY_STORAGE_KEY]).toBe("")
		local ApplyPartyFunction: (any) -> () = SetupResult.party.applyParty
		local _11111111222233334444555555555555 = groupUp("11111111-2222-3333-4444-555555555555", nil)
		_11111111222233334444555555555555.squadId = _11111111222233334444555555555555.groupUpId
		_11111111222233334444555555555555.groupUpId = nil
		ApplyPartyFunction(_11111111222233334444555555555555)
		SetupResult.host.storageValues[SquadsConstantsModule.ACTIVE_PARTY_STORAGE_KEY] = "66666666-7777-8888-9999-000000000000"
		SetupResult.chat.applyThirdPartyStatus("Unknown")
		ExpectFunction(SetupResult.party.getPartyId(false)).toBe("11111111-2222-3333-4444-555555555555")
	end)
end)
DescribeFunction("a fetch in flight when the user changes", function()
	-- upvalues: ItFunction (copy), setup (copy), groupUp (copy), ExpectFunction (copy)
	ItFunction("applies nothing for the user who sent it after an account switch", function()
		-- upvalues: setup (upval), groupUp (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.setActive((groupUp("11111111-2222-3333-4444-555555555555")))
		local HoldResult: () -> () = SetupResult.host.hold()
		SetupResult.driver.fetchActiveParty()
		SetupResult.host.set.userId(2)
		HoldResult()
		ExpectFunction(SetupResult.party.getPartyId(false)).toBe(nil)
	end)
	ItFunction("applies nothing when a policy refetch closed the squad access while the request was in flight", function()
		-- upvalues: setup (upval), groupUp (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.host.set.userId(1)
		SetupResult.setActive((groupUp("11111111-2222-3333-4444-555555555555")))
		local HoldResult: () -> () = SetupResult.host.hold()
		SetupResult.driver.fetchActiveParty()
		SetupResult.host.set.policies({ CanAccessParty = false })
		HoldResult()
		ExpectFunction(SetupResult.party.getPartyId(false)).toBe(nil)
	end)
end)
DescribeFunction("polling", function()
	-- upvalues: setup (copy), groupUp (copy), SquadsConstantsModule (copy), StartResults (copy), ItFunction (copy), ExpectFunction (copy), countPaths (copy)
	local function withParty()
		-- upvalues: setup (upval), groupUp (upval), SquadsConstantsModule (upval), StartResults (upval)
		local SetupResult = setup()
		SetupResult.chat.applyMetadata({ isChatEnabled = true })
		SetupResult.chat.applyThirdPartyStatus("NotRestricted")
		SetupResult.setActive((groupUp("11111111-2222-3333-4444-555555555555")))
		local ApplyPartyFunction: (any) -> () = SetupResult.party.applyParty
		local _11111111222233334444555555555555 = groupUp("11111111-2222-3333-4444-555555555555", nil)
		_11111111222233334444555555555555.squadId = _11111111222233334444555555555555.groupUpId
		_11111111222233334444555555555555.groupUpId = nil
		ApplyPartyFunction(_11111111222233334444555555555555)
		SetupResult.host.storageValues[SquadsConstantsModule.ACTIVE_PARTY_STORAGE_KEY] = "11111111-2222-3333-4444-555555555555"
		StartResults[#StartResults + 1] = SetupResult.driver.start()
		
		return SetupResult
	end
	
	ItFunction("does not poll while hidden and polls once at once on the show, then keeps its interval", function()
		-- upvalues: withParty (copy), ExpectFunction (upval), countPaths (upval)
		local WithPartyResult = withParty()
		WithPartyResult.host.advance(3.5)
		ExpectFunction((countPaths(WithPartyResult, "active-status"))).toBe(1)
		WithPartyResult.host.hide()
		WithPartyResult.host.advance(500)
		ExpectFunction((countPaths(WithPartyResult, "active-status"))).toBe(1)
		WithPartyResult.host.show()
		WithPartyResult.host.advance(0.1)
		ExpectFunction((countPaths(WithPartyResult, "active-status"))).toBe(2)
		WithPartyResult.host.advance(119)
		ExpectFunction((countPaths(WithPartyResult, "active-status"))).toBe(2)
		WithPartyResult.host.advance(2)
		ExpectFunction((countPaths(WithPartyResult, "active-status"))).toBe(3)
	end)
	ItFunction("fetches after 3 s, then every 120 s", function()
		-- upvalues: withParty (copy), ExpectFunction (upval), countPaths (upval)
		local WithPartyResult = withParty()
		WithPartyResult.host.advance(2.5)
		ExpectFunction((countPaths(WithPartyResult, "active-status"))).toBe(0)
		WithPartyResult.host.advance(1)
		ExpectFunction((countPaths(WithPartyResult, "active-status"))).toBe(1)
		WithPartyResult.host.advance(119)
		ExpectFunction((countPaths(WithPartyResult, "active-status"))).toBe(1)
		WithPartyResult.host.advance(2)
		ExpectFunction((countPaths(WithPartyResult, "active-status"))).toBe(2)
	end)
	ItFunction("polls faster while a party card or the lobby shows, and never without a party", function()
		-- upvalues: withParty (copy), SquadsConstantsModule (upval), ExpectFunction (upval), countPaths (upval)
		local WithPartyResult = withParty()
		WithPartyResult.driver.setViewFlags(SquadsConstantsModule.VIEW_FLAG_LOBBY)
		WithPartyResult.host.advance(3.5)
		WithPartyResult.host.advance(61)
		ExpectFunction((countPaths(WithPartyResult, "active-status"))).toBe(2)
		WithPartyResult.driver.setViewFlags(SquadsConstantsModule.VIEW_FLAG_SYSTEM_MESSAGE)
		WithPartyResult.host.advance(31)
		ExpectFunction((countPaths(WithPartyResult, "active-status"))).toBe(3)
		WithPartyResult.party.clearParty()
		WithPartyResult.host.advance(500)
		ExpectFunction((countPaths(WithPartyResult, "active-status"))).toBe(3)
	end)
end)
DescribeFunction("realtime and resume", function()
	-- upvalues: setup (copy), groupUp (copy), SquadsConstantsModule (copy), StartResults (copy), ItFunction (copy), ExpectFunction (copy), countPaths (copy)
	local function withParty()
		-- upvalues: setup (upval), groupUp (upval), SquadsConstantsModule (upval), StartResults (upval)
		local SetupResult = setup()
		SetupResult.chat.applyMetadata({ isChatEnabled = true })
		SetupResult.chat.applyThirdPartyStatus("NotRestricted")
		SetupResult.setActive((groupUp("11111111-2222-3333-4444-555555555555")))
		local ApplyPartyFunction: (any) -> () = SetupResult.party.applyParty
		local _11111111222233334444555555555555 = groupUp("11111111-2222-3333-4444-555555555555", nil)
		_11111111222233334444555555555555.squadId = _11111111222233334444555555555555.groupUpId
		_11111111222233334444555555555555.groupUpId = nil
		ApplyPartyFunction(_11111111222233334444555555555555)
		SetupResult.host.storageValues[SquadsConstantsModule.ACTIVE_PARTY_STORAGE_KEY] = "11111111-2222-3333-4444-555555555555"
		StartResults[#StartResults + 1] = SetupResult.driver.start()
		
		return SetupResult
	end
	
	ItFunction("refetches for the current party only when the sequence number is newer", function()
		-- upvalues: withParty (copy), SquadsConstantsModule (upval), ExpectFunction (upval), countPaths (upval)
		local WithPartyResult = withParty()
		local config = {
			ChannelId = "11111111-2222-3333-4444-555555555555",
			Type = "ParticipantsAdded",
			ChannelType = SquadsConstantsModule.PARTY_CHANNEL_TYPE
		}
		WithPartyResult.fire((table.clone(config)))
		ExpectFunction((countPaths(WithPartyResult, "active-status"))).toBe(0)
		config.SequenceNumber = 5
		WithPartyResult.fire(config)
		ExpectFunction((countPaths(WithPartyResult, "active-status"))).toBe(1)
		WithPartyResult.fire(config)
		config.SequenceNumber = 6
		WithPartyResult.fire(config)
		ExpectFunction((countPaths(WithPartyResult, "active-status"))).toBe(2)
	end)
	ItFunction("clears the party when the local user is removed or the channel is deleted", function()
		-- upvalues: withParty (copy), SquadsConstantsModule (upval), ExpectFunction (upval)
		local WithPartyResult = withParty()
		WithPartyResult.fire({
			ChannelId = "11111111-2222-3333-4444-555555555555",
			Type = "RemovedFromChannel",
			ChannelType = SquadsConstantsModule.PARTY_CHANNEL_TYPE
		})
		ExpectFunction(WithPartyResult.party.getPartyId(false)).toBe(nil)
	end)
	ItFunction("fetches for another party only when not joining and the local user created or was added", function()
		-- upvalues: withParty (copy), SquadsConstantsModule (upval), ExpectFunction (upval), countPaths (upval)
		local WithPartyResult = withParty()
		WithPartyResult.fire({
			ChannelId = "66666666-7777-8888-9999-000000000000",
			Type = "ChannelCreated",
			SequenceNumber = 1,
			ChannelType = SquadsConstantsModule.PARTY_CHANNEL_TYPE,
			Actor = { Type = "User", Id = "9" }
		})
		ExpectFunction((countPaths(WithPartyResult, "active-status"))).toBe(0)
		WithPartyResult.fire({
			ChannelId = "66666666-7777-8888-9999-000000000000",
			Type = "ChannelCreated",
			SequenceNumber = 2,
			ChannelType = SquadsConstantsModule.PARTY_CHANNEL_TYPE,
			Actor = { Type = "User", Id = "1" }
		})
		ExpectFunction((countPaths(WithPartyResult, "active-status"))).toBe(1)
		WithPartyResult.party.setIsJoining(true)
		WithPartyResult.fire({
			ChannelId = "66666666-7777-8888-9999-000000000000",
			Type = "AddedToChannel",
			SequenceNumber = 3,
			ChannelType = SquadsConstantsModule.PARTY_CHANNEL_TYPE
		})
		ExpectFunction((countPaths(WithPartyResult, "active-status"))).toBe(1)
	end)
	ItFunction("ends the party with its parent channel and refetches when a participant leaves it", function()
		-- upvalues: withParty (copy), ExpectFunction (upval), countPaths (upval)
		local WithPartyResult = withParty()
		WithPartyResult.fire({
			ChannelType = "PlatformChatGroup",
			ChannelId = "channel-1",
			Type = "ParticipantsRemoved"
		})
		ExpectFunction((countPaths(WithPartyResult, "active-status"))).toBe(1)
		WithPartyResult.fire({
			ChannelType = "PlatformChatGroup",
			ChannelId = "channel-1",
			Type = "ChannelArchived"
		})
		ExpectFunction(WithPartyResult.party.getPartyId(false)).toBe(nil)
	end)
	ItFunction("delivers no realtime event while hidden and refetches once on the show", function()
		-- upvalues: withParty (copy), SquadsConstantsModule (upval), ExpectFunction (upval), countPaths (upval)
		local WithPartyResult = withParty()
		local config = {
			ChannelId = "11111111-2222-3333-4444-555555555555",
			Type = "ParticipantsAdded",
			SequenceNumber = 5,
			ChannelType = SquadsConstantsModule.PARTY_CHANNEL_TYPE
		}
		WithPartyResult.host.hide()
		WithPartyResult.fire(config)
		ExpectFunction((countPaths(WithPartyResult, "active-status"))).toBe(0)
		WithPartyResult.host.show()
		WithPartyResult.host.advance(0.1)
		ExpectFunction((countPaths(WithPartyResult, "active-status"))).toBe(1)
	end)
end)
DescribeFunction("the gate, chat and experiences", function()
	-- upvalues: ItFunction (copy), setup (copy), groupUp (copy), Squads (copy), StartResults (copy), ExpectFunction (copy), countPaths (copy), SquadsConstantsModule (copy), Parent (copy)
	ItFunction("leaves the party once when chat is disabled, and releases the invite retry block", function()
		-- upvalues: setup (upval), groupUp (upval), Squads (upval), StartResults (upval), ExpectFunction (upval), countPaths (upval)
		local SetupResult = setup()
		SetupResult.chat.applyMetadata({ isChatEnabled = false })
		SetupResult.chat.applyThirdPartyStatus("NotRestricted")
		local ApplyPartyFunction: (any) -> () = SetupResult.party.applyParty
		local _11111111222233334444555555555555 = groupUp("11111111-2222-3333-4444-555555555555", nil)
		_11111111222233334444555555555555.squadId = _11111111222233334444555555555555.groupUpId
		_11111111222233334444555555555555.groupUpId = nil
		ApplyPartyFunction(_11111111222233334444555555555555)
		require(Squads.Generated.StateStores.InviteStateStore).get().block("11111111-2222-3333-4444-555555555555", 60)
		StartResults[#StartResults + 1] = SetupResult.driver.start()
		ExpectFunction((countPaths(SetupResult, "/leave"))).toBe(1)
		ExpectFunction(SetupResult.party.getPartyId(false)).toBe(nil)
		ExpectFunction(require(Squads.Generated.StateStores.InviteStateStore).get().getBlockedPartyId(false)).toBe(nil)
	end)
	ItFunction("clears the party when CanAccessParty is false and does not poll", function()
		-- upvalues: setup (upval), groupUp (upval), StartResults (upval), ExpectFunction (upval)
		local SetupResult = setup({ policies = { CanAccessParty = false } })
		SetupResult.chat.applyMetadata({ isChatEnabled = true })
		SetupResult.chat.applyThirdPartyStatus("NotRestricted")
		local ApplyPartyFunction: (any) -> () = SetupResult.party.applyParty
		local _11111111222233334444555555555555 = groupUp("11111111-2222-3333-4444-555555555555", nil)
		_11111111222233334444555555555555.squadId = _11111111222233334444555555555555.groupUpId
		_11111111222233334444555555555555.groupUpId = nil
		ApplyPartyFunction(_11111111222233334444555555555555)
		StartResults[#StartResults + 1] = SetupResult.driver.start()
		ExpectFunction(SetupResult.party.getPartyId(false)).toBe(nil)
		SetupResult.host.advance(500)
		ExpectFunction(#SetupResult.paths).toBe(0)
	end)
	ItFunction("freezes the party for an experience and adopts the memory-storage copy on leave", function()
		-- upvalues: setup (upval), groupUp (upval), SquadsConstantsModule (upval), ExpectFunction (upval), StartResults (upval), Parent (upval)
		local SetupResult = setup()
		SetupResult.chat.applyMetadata({ isChatEnabled = true })
		SetupResult.chat.applyThirdPartyStatus("NotRestricted")
		local ApplyPartyFunction: (any) -> () = SetupResult.party.applyParty
		local _11111111222233334444555555555555 = groupUp("11111111-2222-3333-4444-555555555555", nil)
		_11111111222233334444555555555555.squadId = _11111111222233334444555555555555.groupUpId
		_11111111222233334444555555555555.groupUpId = nil
		ApplyPartyFunction(_11111111222233334444555555555555)
		SetupResult.host.storageValues[SquadsConstantsModule.ACTIVE_PARTY_STORAGE_KEY] = "11111111-2222-3333-4444-555555555555"
		ExpectFunction((string.find(SetupResult.host.memoryValues[SquadsConstantsModule.PARTY_MEM_STORAGE_KEY] or "", "11111111-2222-3333-4444-555555555555", 1, true))).never.toBe(nil)
		StartResults[#StartResults + 1] = SetupResult.driver.start()
		SetupResult.host.emit("experienceJoin")
		ExpectFunction(SetupResult.party.getIsFrozen(false)).toBe(true)
		SetupResult.party.clearParty()
		ExpectFunction(SetupResult.party.getPartyId(false)).toBe("11111111-2222-3333-4444-555555555555")
		local MemoryValues = SetupResult.host.memoryValues
		local PARTYMEMSTORAGEKEY = SquadsConstantsModule.PARTY_MEM_STORAGE_KEY
		local _66666666777788889999000000000000 = groupUp("66666666-7777-8888-9999-000000000000", nil)
		_66666666777788889999000000000000.squadId = _66666666777788889999000000000000.groupUpId
		_66666666777788889999000000000000.groupUpId = nil
		MemoryValues[PARTYMEMSTORAGEKEY] = require(Parent.HttpClient.encodeJson)(_66666666777788889999000000000000)
		SetupResult.host.emit("experienceLeave")
		ExpectFunction(SetupResult.party.getIsFrozen(false)).toBe(false)
		ExpectFunction(SetupResult.party.getPartyId(false)).toBe("66666666-7777-8888-9999-000000000000")
	end)
	ItFunction("clears the stored id and the copy when the user leaves", function()
		-- upvalues: setup (upval), groupUp (upval), StartResults (upval), SquadsConstantsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.chat.applyMetadata({ isChatEnabled = true })
		SetupResult.chat.applyThirdPartyStatus("NotRestricted")
		local ApplyPartyFunction: (any) -> () = SetupResult.party.applyParty
		local _11111111222233334444555555555555 = groupUp("11111111-2222-3333-4444-555555555555", nil)
		_11111111222233334444555555555555.squadId = _11111111222233334444555555555555.groupUpId
		_11111111222233334444555555555555.groupUpId = nil
		ApplyPartyFunction(_11111111222233334444555555555555)
		StartResults[#StartResults + 1] = SetupResult.driver.start()
		SetupResult.host.storageValues[SquadsConstantsModule.ACTIVE_PARTY_STORAGE_KEY] = "11111111-2222-3333-4444-555555555555"
		SetupResult.host.set.userId(nil)
		ExpectFunction(SetupResult.host.storageValues[SquadsConstantsModule.ACTIVE_PARTY_STORAGE_KEY]).toBeNil()
		ExpectFunction(SetupResult.host.memoryValues[SquadsConstantsModule.PARTY_MEM_STORAGE_KEY]).toBe("")
		ExpectFunction(SetupResult.party.getPartyId(false)).toBe(nil)
	end)
end)