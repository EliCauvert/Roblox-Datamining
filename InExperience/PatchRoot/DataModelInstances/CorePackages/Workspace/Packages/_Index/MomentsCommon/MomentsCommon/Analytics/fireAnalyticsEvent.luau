-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local CryoModule = require(Parent.Cryo)
local SocialLuaAnalyticsModule = require(Parent.SocialLuaAnalytics)
local _ = require(MomentsCommon.Analytics.EventNames)
local _ = require(MomentsCommon.Analytics.Types)
local TelemetryEmitterModule = require(MomentsCommon.Analytics.telemetryEmitter)
local FunnelEventActionListModule = require(MomentsCommon.Analytics.FunnelEventActionList)
local SessionManagerModule = require(MomentsCommon.Analytics.SessionManager)
local FireFunnelAnalyticsEventModule = require(MomentsCommon.Analytics.fireFunnelAnalyticsEvent)
local GetFFlagMomentsCreationSaveDraftModule = require(MomentsCommon.Flags.GetFFlagMomentsCreationSaveDraft)
local MomentsAnalyticsEvent = SocialLuaAnalyticsModule.Telemetry.new({
	name = "MomentsAnalyticsEvent",
	description = "Moments analytics events ported from moments-repo. The wire eventName is taken from the per-emission `eventName` field via `overrideName`; one config covers all moments EventNames values.",
	lastUpdated = { 2026, 5, 28 },
	eventStreamCtx = SocialLuaAnalyticsModule.Analytics.Enums.Contexts.Moments,
	backendsList = {
		{
			type = "EventIngest",
			standardizedFields = { Enum.TelemetryStandardizedField.AddSessionInfo },
			overrideName = function(p1)
				return p1.eventName
			end,
			format = function(p1, _)
				-- upvalues: CryoModule (copy)
				return CryoModule.Dictionary.join(p1.additionalInfo or {}, {
					client_event_timestamp_ms = DateTime.now().UnixTimestampMillis
				})
			end
		}
	}
})

return function(EventName, AdditionalInfo)
	-- upvalues: TelemetryEmitterModule (copy), MomentsAnalyticsEvent (copy), FunnelEventActionListModule (copy), GetFFlagMomentsCreationSaveDraftModule (copy), SessionManagerModule (copy), FireFunnelAnalyticsEventModule (copy)
	TelemetryEmitterModule.emit(MomentsAnalyticsEvent, { eventName = EventName, additionalInfo = AdditionalInfo })
	local FunnelEventActionListModuleEntry = FunnelEventActionListModule[EventName]
	
	if FunnelEventActionListModuleEntry ~= nil then
		for _, Value in FunnelEventActionListModuleEntry do
			if not GetFFlagMomentsCreationSaveDraftModule() or not Value.onlyIfSessionOpen or SessionManagerModule.getSessionId(Value.funnelType) ~= nil then
				local SessionId = SessionManagerModule.getSessionId(Value.funnelType) or SessionManagerModule.startSession(Value.funnelType)
				
				if Value.endSession then
					SessionManagerModule.endSession(Value.funnelType)
				end
				if Value.stepKey ~= nil then
					FireFunnelAnalyticsEventModule(Value.funnelType, Value.stepKey, SessionId)
				end
			end
		end
	end
end