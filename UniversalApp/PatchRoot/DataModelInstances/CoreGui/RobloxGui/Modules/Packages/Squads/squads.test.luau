local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local EncodeJsonModule = require(Parent.HttpClient.encodeJson)
local SignalsModule = require(Parent.Signals)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateFakeMessageBusModule = require(Parent.Dev.MessageBusDev.createFakeMessageBus)
local CreateFakeNotificationServiceModule = require(Parent.Dev.RealtimeDev.createFakeNotificationService)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEach = JestGlobalsModule.afterEach
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Flags = require(Parent.Dev.HostDev.defaultHostFlags)()
Flags.isSquadEnabled = true
local GetSquadsFacadeModule = require(Parent.Squads.getSquadsFacade)
local StartSquadsModule = require(Parent.Squads.startSquads)
local GetServiceFunction = game.GetService
local v1 = nil
local v2 = nil
local v3 = nil
BeforeAllFunction(function()
	-- upvalues: Jest (copy), v1 (ref), v2 (ref), v3 (ref), GetServiceFunction (copy)
	Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: v1 (upval), v2 (upval), v3 (upval), GetServiceFunction (upval)
		return if p1 == "NotificationService" then v1 elseif p1 == "MessageBusService" then v2 elseif p1 == "ThirdPartyUserService" then v3 else GetServiceFunction(game, p1)
	end)
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
local Callback = FakeRuntimeHostsModule(AfterEach)

local function noopRegister()
	return function() end
end

DescribeFunction("Squads", function()
	-- upvalues: ItFunction (copy), Callback (copy), Flags (copy), v1 (ref), CreateFakeNotificationServiceModule (copy), v2 (ref), CreateFakeMessageBusModule (copy), v3 (ref), EncodeJsonModule (copy), StartSquadsModule (copy), noopRegister (copy), GetSquadsFacadeModule (copy), ExpectFunction (copy), Squads (copy), SignalsModule (copy)
	ItFunction("loads the stored party at start and reads it through the facade", function()
		-- upvalues: Callback (upval), Flags (upval), v1 (upval), CreateFakeNotificationServiceModule (upval), v2 (upval), CreateFakeMessageBusModule (upval), v3 (upval), EncodeJsonModule (upval), StartSquadsModule (upval), noopRegister (upval), GetSquadsFacadeModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback({ flags = Flags })
		CallbackResult.set.userId(1)
		v1 = CreateFakeNotificationServiceModule()
		v2 = CreateFakeMessageBusModule()
		v3 = {
			FriendCommunicationRestrictionStatus = { Name = "NotRestricted" },
			IsChatRestrictionSupported = function(): boolean
				return true
			end,
			GetPropertyChangedSignal = function()
				return {
					Connect = function()
						return { Disconnect = function() end }
					end
				}
			end
		}
		CallbackResult.storageValues.ActivePartyId = "11111111-2222-3333-4444-555555555555"
		CallbackResult.respond(function(p1)
			-- upvalues: EncodeJsonModule (upval)
			return if string.find(p1.url, "platform-chat-api/v1/metadata", 1, true) then {
				ok = true,
				status = 200,
				body = "{\"isChatEnabled\":true}",
				headers = {}
			} else {
				ok = true,
				status = 200,
				body = EncodeJsonModule({
					groupUp = {
						groupUpId = "11111111-2222-3333-4444-555555555555",
						initiatorId = 1,
						createdAtTime = "2024-01-01T00:00:00Z",
						updatedAtTime = "2024-01-01T00:00:10Z",
						parentChannelId = "channel-1",
						members = { { userId = 1 }, { userId = 2 } },
						invitees = {}
					}
				}),
				headers = {}
			}
		end)
		local StartSquadsModuleResult = StartSquadsModule({
			host = CallbackResult,
			toast = {
				onReceive = noopRegister,
				onShown = noopRegister,
				onUserAction = noopRegister,
				onDismiss = noopRegister,
				onTimerElapsed = noopRegister,
				updateState = function() end,
				dismiss = function() end
			},
			launchExperience = function() end
		})
		local SquadsFacadeModule = GetSquadsFacadeModule()
		ExpectFunction(SquadsFacadeModule.getIsInParty(false)).toBe(true)
		ExpectFunction(SquadsFacadeModule.getPartySize(false)).toBe(2)
		ExpectFunction(SquadsFacadeModule.getMembers(false)[2].userId).toBe(2)
		StartSquadsModuleResult.stop()
	end)
	ItFunction("keeps the stored party copy cleared when a synchronous reader clears the party it was just given", function()
		-- upvalues: Callback (upval), Flags (upval), Squads (upval), SignalsModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback({ flags = Flags })
		CallbackResult.set.userId(1)
		local GetResult = require(Squads.Generated.StateStores.PartyStateStore).get()
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: GetResult (copy)
			if GetResult.getPartyId(p1) ~= nil then
				GetResult.clearParty()
			end
		end)
		GetResult.applyParty({
			squadId = "11111111-2222-3333-4444-555555555555",
			initiatorId = 1,
			createdAtTime = "2024-01-01T00:00:00Z",
			updatedAtTime = "2024-01-01T00:00:10Z",
			parentChannelId = "channel-1",
			members = { { userId = 1 } },
			invitees = {}
		})
		Effect()
		ExpectFunction(GetResult.getPartyId(false)).toBe(nil)
		ExpectFunction(CallbackResult.memoryValues.currentSquadStore or "").toBe("")
	end)
	ItFunction("is invite pending for a party with a create, an invite or a retry block for that party only", function()
		-- upvalues: Callback (upval), Flags (upval), GetSquadsFacadeModule (upval), Squads (upval), ExpectFunction (upval)
		Callback({ flags = Flags }).set.userId(1)
		local SquadsFacadeModule = GetSquadsFacadeModule()
		local GetResult = require(Squads.Generated.StateStores.InviteStateStore).get()
		GetResult.setIsInvitePending(true)
		ExpectFunction(SquadsFacadeModule.getIsInvitePending(false)).toBe(false)
		require(Squads.Generated.StateStores.PartyStateStore).get().applyParty({
			squadId = "11111111-2222-3333-4444-555555555555",
			initiatorId = 1,
			createdAtTime = "2024-01-01T00:00:00Z",
			updatedAtTime = "2024-01-01T00:00:10Z",
			parentChannelId = "channel-1",
			members = { { userId = 1 } },
			invitees = {}
		})
		ExpectFunction(SquadsFacadeModule.getIsInvitePending(false)).toBe(true)
		GetResult.setIsInvitePending(false)
		ExpectFunction(SquadsFacadeModule.getIsInvitePending(false)).toBe(false)
		GetResult.block("another-party", 30)
		ExpectFunction(SquadsFacadeModule.getIsInvitePending(false)).toBe(false)
		GetResult.block("11111111-2222-3333-4444-555555555555", 30)
		ExpectFunction(SquadsFacadeModule.getIsInvitePending(false)).toBe(true)
		GetResult.unblock("11111111-2222-3333-4444-555555555555")
		GetResult.receiveInvite({
			experienceInviteId = "invite-1",
			membershipEntityId = "11111111-2222-3333-4444-555555555555",
			notificationId = "notification-1",
			isInviter = true
		})
		ExpectFunction(SquadsFacadeModule.getIsInvitePending(false)).toBe(true)
	end)
end)