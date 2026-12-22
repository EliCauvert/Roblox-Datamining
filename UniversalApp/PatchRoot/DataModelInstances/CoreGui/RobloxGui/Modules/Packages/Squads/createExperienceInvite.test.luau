local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local TryJsonDecodeFunction = require(Parent.HttpClient.codecs).tryJsonDecode
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local GoldenSquadsModule = require(Parent.Dev.SquadsDev.Generated.GoldenSquads)
local SquadsTelemetryModule = require(Squads.Generated.SquadsTelemetry)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
DefaultHostFlagsModuleResult.isSquadEnabled = true
DefaultHostFlagsModuleResult.FFlagEnablePrivatePartyStartJoin2 = false
local Callback = FakeRuntimeHostsModule(AfterEach)

local function setup(Callback1)
	-- upvalues: Callback (copy), DefaultHostFlagsModuleResult (copy), Squads (copy), TryJsonDecodeFunction (copy)
	local CallbackResult = Callback({ flags = DefaultHostFlagsModuleResult })
	CallbackResult.set.userId(1)
	CallbackResult.storageValues.BrowserTrackerId = "vote-1"
	local Requests = {}
	local PendingAtRequest = {}
	local GetResult = require(Squads.Generated.StateStores.InviteStateStore).get()
	CallbackResult.respond(function(p1)
		-- upvalues: Requests (copy), TryJsonDecodeFunction (upval), PendingAtRequest (copy), GetResult (copy), Callback1 (copy)
		table.insert(Requests, {
			url = p1.url,
			body = TryJsonDecodeFunction(p1.body or "")
		})
		table.insert(PendingAtRequest, GetResult.getIsInvitePending(false))
		local CallbackResult = Callback1()
		
		return {
			ok = CallbackResult.status < 300,
			status = CallbackResult.status,
			body = CallbackResult.body,
			headers = {}
		}
	end)
	local GetResult1 = require(Squads.Generated.StateStores.PartyStateStore).get()
	GetResult1.applyParty({
		squadId = "squad-1",
		initiatorId = 1,
		createdAtTime = "2024-01-01T00:00:00Z",
		updatedAtTime = "2024-01-01T00:00:10Z",
		parentChannelId = "channel-1",
		members = { { userId = 1 }, { userId = 2 } },
		invitees = {}
	})
	
	return {
		host = CallbackResult,
		invite = GetResult,
		party = GetResult1,
		requests = Requests,
		pendingAtRequest = PendingAtRequest,
		create = require(Squads.Generated.StateStores.InviteStateStore).get().createExperienceInvite
	}
end

local function events(Host)
	local List = {}
	
	for _, value in Host.recorded.telemetry do
		table.insert(List, {
			name = value.config.eventName,
			fields = value.data.customFields
		})
	end
	return List
end

local function modalCalls(Host)
	local Arguments = {}
	
	for _, call in Host.calls do
		if call.hostInterface == "transients" and call.method == "showDialog" then
			table.insert(Arguments, call.arguments[1])
		end
	end
	return Arguments
end

local config = {
	status = 200,
	body = "{\"experienceInviteId\":\"invite-1\"}"
}
DescribeFunction("createExperienceInvite", function()
	-- upvalues: ItFunction (copy), setup (copy), config (copy), ExpectFunction (copy), GoldenSquadsModule (copy), events (copy), SquadsTelemetryModule (copy), Squads (copy), modalCalls (copy)
	ItFunction("sends the golden body and is pending until 2 s after the success", function()
		-- upvalues: setup (upval), config (upval), ExpectFunction (upval), GoldenSquadsModule (upval), events (upval), SquadsTelemetryModule (upval)
		local SetupResult = setup(function()
			-- upvalues: config (upval)
			return config
		end)
		local v1 = nil
		SetupResult.create({ rootPlaceId = "1818", source = "Regroup" }):andThen(function(Result)
			-- upvalues: v1 (ref)
			v1 = Result
		end)
		ExpectFunction(v1).toBe("invite-1")
		local Call = GoldenSquadsModule["create-experience-invite-regroup-on"].calls[1]
		local Copy = table.clone(SetupResult.requests[1].body)
		ExpectFunction((string.find(SetupResult.requests[1].url, Call.path, 1, true))).never.toBe(nil)
		ExpectFunction((type(Copy.requestId))).toBe("string")
		Copy.requestId = Call.body.requestId
		ExpectFunction(Copy).toEqual(Call.body)
		ExpectFunction(SetupResult.pendingAtRequest[1]).toBe(true)
		ExpectFunction(SetupResult.invite.getIsInvitePending(false)).toBe(true)
		SetupResult.host.advance(1.9)
		ExpectFunction(SetupResult.invite.getIsInvitePending(false)).toBe(true)
		SetupResult.host.advance(0.2)
		ExpectFunction(SetupResult.invite.getIsInvitePending(false)).toBe(false)
		local EventsResultEntry = events(SetupResult.host)[1]
		ExpectFunction(EventsResultEntry.name).toBe(SquadsTelemetryModule.eventNames.squadExperienceInviteApiCall)
		ExpectFunction(EventsResultEntry.fields.isSuccess).toBe(true)
		ExpectFunction(EventsResultEntry.fields.squadMembers).toBe("[1,2]")
		ExpectFunction(EventsResultEntry.fields.squadMembersCount).toBe(2)
		ExpectFunction(EventsResultEntry.fields.invitationPlaceId).toBe(1818)
	end)
	ItFunction("lets a second create cancel the pending tail", function()
		-- upvalues: setup (upval), config (upval), ExpectFunction (upval)
		local SetupResult = setup(function()
			-- upvalues: config (upval)
			return config
		end)
		SetupResult.create({ rootPlaceId = "1818" })
		SetupResult.host.advance(1.5)
		SetupResult.create({ rootPlaceId = "1818" })
		SetupResult.host.advance(1.5)
		ExpectFunction(SetupResult.invite.getIsInvitePending(false)).toBe(true)
		SetupResult.host.advance(1)
		ExpectFunction(SetupResult.invite.getIsInvitePending(false)).toBe(false)
	end)
	ItFunction("sends nothing without a party", function()
		-- upvalues: setup (upval), config (upval), ExpectFunction (upval)
		local SetupResult = setup(function()
			-- upvalues: config (upval)
			return config
		end)
		SetupResult.party.clearParty()
		local v1 = "unset"
		SetupResult.create({ rootPlaceId = "1818" }):andThen(function(Result)
			-- upvalues: v1 (ref)
			v1 = Result
		end)
		ExpectFunction(v1).toBe(nil)
		ExpectFunction(#SetupResult.requests).toBe(0)
	end)
	ItFunction("blocks only that party for a 409 with retryAfterSeconds, and a leave releases it", function()
		-- upvalues: setup (upval), ExpectFunction (upval), Squads (upval), modalCalls (upval), events (upval)
		local SetupResult = setup(function()
			return {
				status = 409,
				body = "{\"errorType\":\"AlreadyExists\",\"retryAfterSeconds\":30}"
			}
		end)
		SetupResult.create({ rootPlaceId = "1818" })
		ExpectFunction(SetupResult.invite.getBlockedPartyId(false)).toBe("squad-1")
		ExpectFunction(SetupResult.invite.getIsInvitePending(false)).toBe(false)
		ExpectFunction(require(Squads.Generated.StateStores.InviteStateStore).get().getIsPending(false)).toBe(true)
		ExpectFunction(#modalCalls(SetupResult.host)).toBe(0)
		local EventsResultEntry = events(SetupResult.host)[1]
		ExpectFunction(EventsResultEntry.fields.isSuccess).toBe(false)
		ExpectFunction(EventsResultEntry.fields.errorMessage).toBe("AlreadyExists")
		ExpectFunction(EventsResultEntry.fields.errorType).toBe("409")
		SetupResult.host.advance(31)
		ExpectFunction(SetupResult.invite.getBlockedPartyId(false)).toBe(nil)
		ExpectFunction(require(Squads.Generated.StateStores.InviteStateStore).get().getIsPending(false)).toBe(false)
	end)
	ItFunction("shows the InvitedToExperience dialog for a 409 without a window, and its confirm creates again", function()
		-- upvalues: setup (upval), modalCalls (upval), ExpectFunction (upval), events (upval), SquadsTelemetryModule (upval)
		local SetupResult = setup(function()
			return { status = 409, body = "{}" }
		end)
		SetupResult.create({ rootPlaceId = "1818" })
		local ModalCallsResult = modalCalls(SetupResult.host)
		ExpectFunction(#ModalCallsResult).toBe(1)
		ExpectFunction(ModalCallsResult[1].actions[1].text).toBe("Feature.Squads.Action.Retry")
		ModalCallsResult[1].actions[1].onActivated()
		ExpectFunction(#SetupResult.requests).toBe(2)
		ExpectFunction(events(SetupResult.host)[#events(SetupResult.host)].name).toBe(SquadsTelemetryModule.eventNames.squadExperienceInviteApiCall)
	end)
	ItFunction("shows the Error dialog for any other failure and reports the dialog's answer", function()
		-- upvalues: setup (upval), modalCalls (upval), ExpectFunction (upval), events (upval), SquadsTelemetryModule (upval)
		local SetupResult = setup(function()
			return { status = 500, body = "" }
		end)
		SetupResult.create({ rootPlaceId = "1818" })
		local ModalCallsResult = modalCalls(SetupResult.host)
		ExpectFunction(#ModalCallsResult).toBe(1)
		ExpectFunction(ModalCallsResult[1].title).toBe("Feature.Squads.Label.PartyOperationFailed")
		ModalCallsResult[1].onDismiss()
		ExpectFunction(SetupResult.host.calls[#SetupResult.host.calls].method).toBe("closeDialog")
		local EventsResult = events(SetupResult.host)
		ExpectFunction(EventsResult[#EventsResult].name).toBe(SquadsTelemetryModule.eventNames.squadPromptResponded)
		ExpectFunction(EventsResult[#EventsResult].fields.responseType).toBe("cancel")
		ExpectFunction(EventsResult[#EventsResult].fields.promptType).toBe("Error")
	end)
end)