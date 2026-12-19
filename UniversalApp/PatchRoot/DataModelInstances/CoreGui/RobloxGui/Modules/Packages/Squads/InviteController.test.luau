local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local EncodeJsonModule = require(Parent.HttpClient.encodeJson)
local TryJsonDecodeFunction = require(Parent.HttpClient.codecs).tryJsonDecode
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateFakeNotificationServiceModule = require(Parent.Dev.RealtimeDev.createFakeNotificationService)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
DefaultHostFlagsModuleResult.isSquadEnabled = true
DefaultHostFlagsModuleResult.FFlagEnablePrivatePartyAcceptInvite = true
local SquadsConstantsModule = require(Squads.SquadsConstants)
local InviteControllerModule = require(Squads.InviteController)
local SquadsTelemetryModule = require(script.Parent.Generated.SquadsTelemetry)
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
local TOASTNOTIFICATIONTYPEINVITE = SquadsConstantsModule.TOAST_NOTIFICATION_TYPE_INVITE

local function inviteBody(p1)
	local config = {
		createdAtTime = "2024-01-01T00:00:00Z",
		experienceInviteId = "invite-1",
		inviterId = 7,
		membershipEntityId = "squad-1",
		state = "Active",
		totalSpots = 6,
		versionId = 1,
		experienceDetail = { placeId = 1818, gameInstanceId = "instance-1" },
		votes = {}
	}
	local P2 = p1 or {}
	for i, value in P2 do
		config[i] = value
	end
	return config
end

local function _(p2)
	-- upvalues: EncodeJsonModule (copy)
	return EncodeJsonModule(p2)
end

local function setup(Enabled)
	-- upvalues: Callback (copy), DefaultHostFlagsModuleResult (copy), v1 (ref), CreateFakeNotificationServiceModule (copy), TOASTNOTIFICATIONTYPEINVITE (copy), inviteBody (copy), TryJsonDecodeFunction (copy), EncodeJsonModule (copy), Squads (copy), InviteControllerModule (copy), StartResults (copy)
	local CallbackResult = Callback({ flags = DefaultHostFlagsModuleResult })
	CallbackResult.set.userId(1)
	CallbackResult.storageValues.BrowserTrackerId = "device-1"
	v1 = CreateFakeNotificationServiceModule()
	local t = {}
	local Updates = {}
	local Dismissed = {}
	
	local function _(p2)
		-- upvalues: t (copy)
		return function(p3, p4)
			-- upvalues: t (upval), p2 (copy)
			t[p2] = t[p2] or {}
			t[p2][p3] = t[p2][p3] or {}
			table.insert(t[p2][p3], p4)
			
			return function() end
		end
	end
	
	local v2 = "receive"
	
	local function OnReceive(p2, p3)
		-- upvalues: t (copy), v2 (copy)
		t[v2] = t[v2] or {}
		t[v2][p2] = t[v2][p2] or {}
		table.insert(t[v2][p2], p3)
		
		return function() end
	end
	
	local v3 = "shown"
	
	local function OnShown(p2, p3)
		-- upvalues: t (copy), v3 (copy)
		t[v3] = t[v3] or {}
		t[v3][p2] = t[v3][p2] or {}
		table.insert(t[v3][p2], p3)
		
		return function() end
	end
	
	local v4 = "action"
	
	local function OnUserAction(p2, p3)
		-- upvalues: t (copy), v4 (copy)
		t[v4] = t[v4] or {}
		t[v4][p2] = t[v4][p2] or {}
		table.insert(t[v4][p2], p3)
		
		return function() end
	end
	
	local v5 = "dismiss"
	
	local function OnDismiss(p2, p3)
		-- upvalues: t (copy), v5 (copy)
		t[v5] = t[v5] or {}
		t[v5][p2] = t[v5][p2] or {}
		table.insert(t[v5][p2], p3)
		
		return function() end
	end
	
	local v6 = "timer"
	local Toast = {
		onReceive = OnReceive,
		onShown = OnShown,
		onUserAction = OnUserAction,
		onDismiss = OnDismiss,
		onTimerElapsed = function(p2, p3)
			-- upvalues: t (copy), v6 (copy)
			t[v6] = t[v6] or {}
			t[v6][p2] = t[v6][p2] or {}
			table.insert(t[v6][p2], p3)
			
			return function() end
		end,
		updateState = function(Id, State)
			-- upvalues: Updates (copy)
			table.insert(Updates, { id = Id, state = State })
		end,
		dismiss = function(p2)
			-- upvalues: Dismissed (copy)
			table.insert(Dismissed, p2)
		end
	}
	
	local function fire(p2, p3)
		-- upvalues: t (copy), TOASTNOTIFICATIONTYPEINVITE (upval)
		local Entry = t[p2][TOASTNOTIFICATIONTYPEINVITE] or {}
		for _, value in Entry do
			value(p3)
		end
	end
	
	local InviteBodyResult = inviteBody()
	local Requests = {}
	CallbackResult.respond(function(p4)
		-- upvalues: Requests (copy), TryJsonDecodeFunction (upval), InviteBodyResult (ref), EncodeJsonModule (upval)
		table.insert(Requests, {
			path = string.match(p4.url, "^https://[^/]+(/[^?]*)") or p4.url,
			body = TryJsonDecodeFunction(p4.body or "")
		})
		
		return {
			ok = true,
			status = 200,
			body = EncodeJsonModule(InviteBodyResult),
			headers = {}
		}
	end)
	local GetResult = require(Squads.Generated.StateStores.PartyStateStore).get()
	GetResult.applyParty({
		squadId = "squad-1",
		initiatorId = 1,
		createdAtTime = "2024-01-01T00:00:00Z",
		updatedAtTime = "2024-01-01T00:00:10Z",
		parentChannelId = "channel-1",
		members = { { userId = 1 }, { userId = 7 } },
		invitees = {}
	})
	local GetResult1 = require(Squads.Generated.StateStores.InviteStateStore).get()
	local Launches = {}
	StartResults[#StartResults + 1] = InviteControllerModule({
		host = CallbackResult,
		party = GetResult,
		invite = GetResult1,
		toast = Toast,
		launchExperience = function(p4)
			-- upvalues: Launches (copy)
			table.insert(Launches, p4)
		end
	}).start()
	
	return {
		host = CallbackResult,
		party = GetResult,
		invite = GetResult1,
		requests = Requests,
		updates = Updates,
		dismissed = Dismissed,
		launches = Launches,
		fire = fire,
		setServer = function(p4)
			-- upvalues: InviteBodyResult (ref), inviteBody (upval)
			InviteBodyResult = inviteBody(p4)
		end,
		receive = function()
			-- upvalues: fire (copy), TOASTNOTIFICATIONTYPEINVITE (upval), Enabled (copy), EncodeJsonModule (upval)
			fire("receive", {
				notificationId = "notification-1",
				notificationType = TOASTNOTIFICATIONTYPEINVITE,
				lifecycleData = EncodeJsonModule({
					experienceInviteId = "invite-1",
					membershipEntityId = "squad-1",
					isInviter = Enabled == true
				})
			})
		end,
		update = function(p4)
			-- upvalues: v1 (upval), inviteBody (upval), EncodeJsonModule (upval)
			v1.fire("ExperienceInviteUpdate", EncodeJsonModule((inviteBody(p4))), "")
		end,
		count = function(Pattern): number
			-- upvalues: Requests (copy)
			local Count = 0
			
			for _, request in Requests do
				if string.find(request.path, Pattern, 1, true) then
					Count += 1
				end
			end
			return Count
		end,
		eventNames = function()
			-- upvalues: CallbackResult (copy)
			local EventNames = {}
			
			for _, value in CallbackResult.recorded.telemetry do
				table.insert(EventNames, value.config.eventName)
			end
			return EventNames
		end
	}
end

local _ = function(UserId)
	return {
		voteIdentifier = "device-1",
		voteType = "Accept",
		userId = UserId
	}
end

DescribeFunction("polling and updates", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("starts an invite from the toast and polls every 4 s while the model is missing, Active or Reserving", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.receive()
		ExpectFunction(SetupResult.invite.getCurrentInvite(false).notification.notificationId).toBe("notification-1")
		SetupResult.host.advance(3.5)
		ExpectFunction(SetupResult.count("get-experience-invite-status")).toBe(0)
		SetupResult.host.advance(1)
		ExpectFunction(SetupResult.count("get-experience-invite-status")).toBe(1)
		ExpectFunction(SetupResult.invite.getCurrentInvite(false).model.versionId).toBe(1)
		SetupResult.host.advance(4)
		ExpectFunction(SetupResult.count("get-experience-invite-status")).toBe(2)
		SetupResult.setServer({ state = "ReservationFailed", versionId = 2 })
		SetupResult.host.advance(4)
		ExpectFunction(SetupResult.count("get-experience-invite-status")).toBe(3)
		SetupResult.host.advance(20)
		ExpectFunction(SetupResult.count("get-experience-invite-status")).toBe(3)
	end)
	ItFunction("never replaces a newer version with an older one", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.receive()
		SetupResult.update({ versionId = 3 })
		SetupResult.update({ versionId = 2, state = "Cancelled" })
		ExpectFunction(SetupResult.invite.getCurrentInvite(false).model.versionId).toBe(3)
		ExpectFunction(SetupResult.invite.getCurrentInvite(false).model.state).toBe("Active")
	end)
end)
DescribeFunction("the toast for the inviter", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("shows spots filled above one and launching once reserving", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup(true)
		SetupResult.receive()
		SetupResult.update({
			inviterId = 1,
			versionId = 2,
			votes = {
				{
					userId = 1,
					voteIdentifier = "device-1",
					voteType = "Accept"
				}
			}
		})
		ExpectFunction(#SetupResult.updates).toBe(0)
		SetupResult.update({
			inviterId = 1,
			versionId = 3,
			votes = {
				{
					userId = 1,
					voteIdentifier = "device-1",
					voteType = "Accept"
				},
				{
					userId = 7,
					voteIdentifier = "device-1",
					voteType = "Accept"
				}
			}
		})
		ExpectFunction(SetupResult.updates[1]).toEqual({ id = "notification-1", state = "2SpotsFilled" })
		SetupResult.update({
			inviterId = 1,
			state = "Reserving",
			versionId = 4,
			votes = {
				{
					userId = 1,
					voteIdentifier = "device-1",
					voteType = "Accept"
				},
				{
					userId = 7,
					voteIdentifier = "device-1",
					voteType = "Accept"
				}
			}
		})
		ExpectFunction(SetupResult.updates[2]).toEqual({ id = "notification-1", state = "launching" })
	end)
end)
DescribeFunction("the toast for an invitee", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), SquadsTelemetryModule (copy), inviteBody (copy), TOASTNOTIFICATIONTYPEINVITE (copy), EncodeJsonModule (copy)
	ItFunction("launches once, a second after the reservation, when the invitee accepted", function()
		-- upvalues: setup (upval), ExpectFunction (upval), SquadsTelemetryModule (upval), inviteBody (upval)
		local SetupResult = setup()
		SetupResult.receive()
		SetupResult.update({
			state = "ReservationSuccessful",
			versionId = 2,
			votes = {
				{
					userId = 1,
					voteIdentifier = "device-1",
					voteType = "Accept"
				}
			}
		})
		ExpectFunction(#SetupResult.launches).toBe(0)
		SetupResult.host.advance(1.1)
		ExpectFunction(#SetupResult.launches).toBe(1)
		ExpectFunction(SetupResult.launches[1].placeId).toBe(1818)
		ExpectFunction(SetupResult.launches[1].gameInstanceId).toBe("instance-1")
		ExpectFunction(SetupResult.launches[1].joinAttemptOrigin).toBe("SquadExperienceInviteFromUA")
		ExpectFunction((type(SetupResult.launches[1].joinAttemptId))).toBe("string")
		ExpectFunction(SetupResult.launches[1].isPrivateParty).toBe(false)
		ExpectFunction(SetupResult.dismissed).toEqual({ "notification-1" })
		ExpectFunction(SetupResult.invite.getCurrentInvite(false)).toBe(nil)
		SetupResult.host.advance(5)
		ExpectFunction(#SetupResult.launches).toBe(1)
		local EventNamesResult = SetupResult.eventNames()
		ExpectFunction(EventNamesResult[#EventNamesResult]).toBe(SquadsTelemetryModule.eventNames.squadExperienceInviteStateChange)
		local InviteBodyResult = inviteBody({ state = "ReservationSuccessful" })
		local EventHasCustomFields = assert(assert(SetupResult.host.recorded.telemetry[#EventNamesResult].data, "event has data").customFields, "event has customFields")
		ExpectFunction(EventHasCustomFields.experienceInviteId).toBe(InviteBodyResult.experienceInviteId)
		ExpectFunction(EventHasCustomFields.inviteState).toBe(InviteBodyResult.state)
		ExpectFunction(EventHasCustomFields.invitationPlaceId).toBe(InviteBodyResult.experienceDetail.placeId)
		ExpectFunction(EventHasCustomFields.inviterId).toBe(InviteBodyResult.inviterId)
		ExpectFunction(EventHasCustomFields.joinAttemptId).toBe(SetupResult.launches[1].joinAttemptId)
	end)
	ItFunction("launches once even when the invite updates during the second before the launch", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.receive()
		SetupResult.update({
			state = "ReservationSuccessful",
			versionId = 2,
			votes = {
				{
					userId = 1,
					voteIdentifier = "device-1",
					voteType = "Accept"
				}
			}
		})
		SetupResult.host.advance(0.5)
		SetupResult.update({
			state = "ReservationSuccessful",
			versionId = 3,
			votes = {
				{
					userId = 1,
					voteIdentifier = "device-1",
					voteType = "Accept"
				}
			}
		})
		ExpectFunction(#SetupResult.launches).toBe(0)
		SetupResult.host.advance(0.6)
		ExpectFunction(#SetupResult.launches).toBe(1)
	end)
	ItFunction("does not launch an invite that goes away or changes user inside the second before the launch", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.receive()
		SetupResult.update({
			state = "ReservationSuccessful",
			versionId = 2,
			votes = {
				{
					userId = 1,
					voteIdentifier = "device-1",
					voteType = "Accept"
				}
			}
		})
		SetupResult.host.advance(0.5)
		SetupResult.host.set.userId(2)
		SetupResult.host.advance(1)
		ExpectFunction(#SetupResult.launches).toBe(0)
	end)
	ItFunction("launches only the replacement invite, after its own second, when the invite is replaced during the second", function()
		-- upvalues: setup (upval), TOASTNOTIFICATIONTYPEINVITE (upval), EncodeJsonModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.receive()
		SetupResult.update({
			state = "ReservationSuccessful",
			versionId = 2,
			votes = {
				{
					userId = 1,
					voteIdentifier = "device-1",
					voteType = "Accept"
				}
			}
		})
		SetupResult.host.advance(0.5)
		local config = {
			experienceInviteId = "invite-2",
			state = "ReservationSuccessful",
			versionId = 2,
			votes = {
				{
					userId = 1,
					voteIdentifier = "device-1",
					voteType = "Accept"
				}
			},
			experienceDetail = { placeId = 2929, gameInstanceId = "instance-2" }
		}
		SetupResult.setServer(config)
		SetupResult.fire("receive", {
			notificationId = "notification-2",
			notificationType = TOASTNOTIFICATIONTYPEINVITE,
			lifecycleData = EncodeJsonModule({
				experienceInviteId = "invite-2",
				membershipEntityId = "squad-1",
				isInviter = false
			})
		})
		SetupResult.update(config)
		SetupResult.host.advance(0.6)
		ExpectFunction(#SetupResult.launches).toBe(0)
		SetupResult.host.advance(0.5)
		ExpectFunction(#SetupResult.launches).toBe(1)
		ExpectFunction(SetupResult.launches[1].placeId).toBe(2929)
		SetupResult.host.advance(5)
		ExpectFunction(#SetupResult.launches).toBe(1)
	end)
	ItFunction("launches a private party without a game instance id, with the private flag", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.receive()
		SetupResult.update({
			state = "ReservationSuccessful",
			versionId = 2,
			inviteType = "PlayWithPartyInPrivatePartyServer",
			votes = {
				{
					userId = 1,
					voteIdentifier = "device-1",
					voteType = "Accept"
				}
			},
			experienceDetail = { placeId = 1818 }
		})
		SetupResult.host.advance(1.1)
		ExpectFunction(SetupResult.launches[1].isPrivateParty).toBe(true)
		ExpectFunction(SetupResult.launches[1].gameInstanceId).toBe(nil)
	end)
	ItFunction("expires the toast for a reservation the invitee did not answer, and waits for one who accepted", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.receive()
		SetupResult.update({ state = "Reserving", versionId = 2 })
		ExpectFunction(SetupResult.updates[#SetupResult.updates]).toEqual({ id = "notification-1", state = "expired" })
		SetupResult.update({
			state = "Reserving",
			versionId = 3,
			votes = {
				{
					userId = 1,
					voteIdentifier = "device-1",
					voteType = "Accept"
				}
			}
		})
		ExpectFunction(SetupResult.updates[#SetupResult.updates]).toEqual({ id = "notification-1", state = "waiting" })
	end)
	ItFunction("cleans up after 30 s, when the party changes and when the vote came from another device", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.receive()
		SetupResult.host.advance(35)
		ExpectFunction(SetupResult.invite.getCurrentInvite(false)).toBe(nil)
		ExpectFunction(SetupResult.dismissed).toEqual({ "notification-1" })
		SetupResult.receive()
		SetupResult.party.clearParty()
		ExpectFunction(SetupResult.invite.getCurrentInvite(false)).toBe(nil)
		local SetupResult1 = setup()
		SetupResult1.receive()
		SetupResult1.update({
			versionId = 2,
			votes = {
				{
					userId = 1,
					voteIdentifier = "device-2",
					voteType = "Accept"
				}
			}
		})
		ExpectFunction(SetupResult1.invite.getCurrentInvite(false)).toBe(nil)
	end)
	ItFunction("votes Dismiss for an unanswered toast that is dismissed, and keeps an accepted invite going", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.receive()
		SetupResult.fire("dismiss", "notification-1")
		ExpectFunction(SetupResult.count("vote-for-experience-invite")).toBe(1)
		ExpectFunction(SetupResult.requests[#SetupResult.requests].body.voteType).toBe("Dismiss")
		ExpectFunction(SetupResult.requests[#SetupResult.requests].body.voteIdentifier).toBe("device-1")
		local SetupResult1 = setup()
		SetupResult1.receive()
		SetupResult1.update({
			versionId = 2,
			votes = {
				{
					userId = 1,
					voteIdentifier = "device-1",
					voteType = "Accept"
				}
			}
		})
		SetupResult1.fire("dismiss", "notification-1")
		ExpectFunction(SetupResult1.count("vote-for-experience-invite")).toBe(0)
		ExpectFunction(SetupResult1.invite.getCurrentInvite(false)).never.toBe(nil)
	end)
	ItFunction("votes from the buttons and logs the toast action", function()
		-- upvalues: setup (upval), EncodeJsonModule (upval), TOASTNOTIFICATIONTYPEINVITE (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local EncodeJsonModuleResult = EncodeJsonModule({
			experienceInviteId = "invite-1",
			membershipEntityId = "squad-1",
			isInviter = false
		})
		
		for EventName, value in {
			GroupUpSquadExperience = "Accept",
			DismissSquadExperienceInvited = "Decline",
			CancelSquadExperienceSpotsFilled = "Cancel"
		} do
			SetupResult.fire("action", {
				notificationId = "notification-1",
				userActionType = "click",
				notificationType = TOASTNOTIFICATIONTYPEINVITE,
				eventName = EventName,
				parameters = EncodeJsonModuleResult
			})
			ExpectFunction(SetupResult.requests[#SetupResult.requests].body.voteType).toBe(value)
		end
		ExpectFunction(SetupResult.count("vote-for-experience-invite")).toBe(3)
		ExpectFunction(SetupResult.invite.getCurrentInvite(false).model.experienceInviteId).toBe("invite-1")
	end)
	ItFunction("sends the impression once per display, not for an update in place", function()
		-- upvalues: setup (upval), EncodeJsonModule (upval), ExpectFunction (upval), SquadsTelemetryModule (upval)
		local SetupResult = setup()
		local EncodeJsonModuleResult = EncodeJsonModule({ experienceInviteId = "invite-1" })
		SetupResult.fire("shown", {
			id = "notification-1",
			isUpdate = false,
			firstButtonParameters = EncodeJsonModuleResult
		})
		SetupResult.fire("shown", {
			id = "notification-1",
			isUpdate = true,
			firstButtonParameters = EncodeJsonModuleResult
		})
		ExpectFunction(SetupResult.eventNames()).toEqual({
			SquadsTelemetryModule.eventNames.squadExperienceInviteImpression
		})
	end)
end)