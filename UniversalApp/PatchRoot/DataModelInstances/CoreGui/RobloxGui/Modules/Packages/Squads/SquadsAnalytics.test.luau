local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local GoldenSquadsEventsModule = require(Parent.Dev.SquadsDev.Generated.GoldenSquadsEvents)
local SquadsAnalyticsModule = require(Squads.SquadsAnalytics)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
local list = {
	"playSessionId",
	"placeId",
	"universeId",
	"placeInstanceId"
}

local function _(p1)
	-- upvalues: list (copy)
	local TelemetryEntry = p1.recorded.telemetry[#p1.recorded.telemetry]
	local Copy = table.clone(TelemetryEntry.data.customFields)
	
	for _, value in list do
		Copy[value] = nil
	end
	return TelemetryEntry.config.eventName, TelemetryEntry.data.eventContext, Copy
end

local _ = function(p2)
	-- upvalues: GoldenSquadsEventsModule (copy)
	local Copy = table.clone(GoldenSquadsEventsModule[p2].input)
	Copy.squadId = nil
	Copy.squadLocation = nil
	Copy.notInTheList = nil
	
	return Copy
end

local function expectGolden(p2, p3)
	-- upvalues: GoldenSquadsEventsModule (copy), list (copy), ExpectFunction (copy)
	local Call = GoldenSquadsEventsModule[p3].calls[1]
	local TelemetryEntry = p2.recorded.telemetry[#p2.recorded.telemetry]
	local Copy = table.clone(TelemetryEntry.data.customFields)
	
	for _, value in list do
		Copy[value] = nil
	end
	local EventContext = TelemetryEntry.data.eventContext
	ExpectFunction(TelemetryEntry.config.eventName).toBe(Call.eventType)
	ExpectFunction(EventContext).toBe(Call.context)
	ExpectFunction(Copy).toEqual(Call.additionalInfo)
end

DescribeFunction("SquadsAnalytics", function()
	-- upvalues: ItFunction (copy), Callback (copy), SquadsAnalyticsModule (copy), GoldenSquadsEventsModule (copy), expectGolden (copy), ExpectFunction (copy)
	ItFunction("sends each event as lua-apps' fire path does", function()
		-- upvalues: Callback (upval), SquadsAnalyticsModule (upval), GoldenSquadsEventsModule (upval), expectGolden (upval)
		local CallbackResult = Callback()
		local Copy = table.clone(GoldenSquadsEventsModule["invite-api-call-success"].input)
		Copy.squadId = nil
		Copy.squadLocation = nil
		Copy.notInTheList = nil
		SquadsAnalyticsModule.sendSquadExperienceInviteApiCall("squad-1", Copy)
		expectGolden(CallbackResult, "invite-api-call-success")
		local Copy1 = table.clone(GoldenSquadsEventsModule["invite-api-call-failure"].input)
		Copy1.squadId = nil
		Copy1.squadLocation = nil
		Copy1.notInTheList = nil
		SquadsAnalyticsModule.sendSquadExperienceInviteApiCall("squad-1", Copy1)
		expectGolden(CallbackResult, "invite-api-call-failure")
		local Copy2 = table.clone(GoldenSquadsEventsModule["invite-state-change"].input)
		Copy2.squadId = nil
		Copy2.squadLocation = nil
		Copy2.notInTheList = nil
		SquadsAnalyticsModule.sendSquadExperienceInviteStateChange("squad-1", Copy2)
		expectGolden(CallbackResult, "invite-state-change")
		local Copy3 = table.clone(GoldenSquadsEventsModule["vote-api-call-failure"].input)
		Copy3.squadId = nil
		Copy3.squadLocation = nil
		Copy3.notInTheList = nil
		SquadsAnalyticsModule.sendSquadVoteApiCall("squad-1", Copy3)
		expectGolden(CallbackResult, "vote-api-call-failure")
		local Copy4 = table.clone(GoldenSquadsEventsModule["toast-action"].input)
		Copy4.squadId = nil
		Copy4.squadLocation = nil
		Copy4.notInTheList = nil
		SquadsAnalyticsModule.sendSquadToastActions("squad-1", Copy4)
		expectGolden(CallbackResult, "toast-action")
		local Copy5 = table.clone(GoldenSquadsEventsModule["invite-impression"].input)
		Copy5.squadId = nil
		Copy5.squadLocation = nil
		Copy5.notInTheList = nil
		SquadsAnalyticsModule.sendSquadExperienceInviteImpression(Copy5)
		expectGolden(CallbackResult, "invite-impression")
		SquadsAnalyticsModule.sendSquadDialogResponded("squad-1", "InvitedToExperience", "confirm")
		expectGolden(CallbackResult, "dialog-responded")
	end)
	ItFunction("sends the engine's play session id and leaves out the place values the engine has not set", function()
		-- upvalues: Callback (upval), SquadsAnalyticsModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		SquadsAnalyticsModule.sendSquadToastActions(nil, { toastAction = "ExpInvAccept" })
		local CustomFields = CallbackResult.recorded.telemetry[#CallbackResult.recorded.telemetry].data.customFields
		ExpectFunction(CustomFields.placeId).toBe(nil)
		ExpectFunction(CustomFields.universeId).toBe(nil)
		ExpectFunction(CustomFields.placeInstanceId).toBe(nil)
		ExpectFunction(CustomFields.squadId).toBe(nil)
		ExpectFunction(CustomFields.squadLocation).toBe("UniversalApp")
	end)
end)