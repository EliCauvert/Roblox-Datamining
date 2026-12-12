local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local CryoModule = require(Parent.Cryo)
local SocialLuaAnalyticsModule = require(Parent.SocialLuaAnalytics)
local EventNamesModule = require(MomentsCommon.Analytics.EventNames)
local _ = require(MomentsCommon.Analytics.Types)
local TelemetryEmitterModule = require(MomentsCommon.Analytics.telemetryEmitter)
local FunnelEventActionListModule = require(MomentsCommon.Analytics.FunnelEventActionList)
local FunnelEventNamesModule = require(MomentsCommon.Analytics.FunnelEventNames)
local SessionManagerModule = require(MomentsCommon.Analytics.SessionManager)
local FireFunnelAnalyticsEventModule = require(MomentsCommon.Analytics.fireFunnelAnalyticsEvent)
local GetFFlagMomentsCreationSaveDraftModule = require(MomentsCommon.Flags.GetFFlagMomentsCreationSaveDraft)
local FFlagMomentsAvatarTelemetryParity = require(Parent.SharedFlags).FFlagMomentsAvatarTelemetryParity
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

return function(EventName, AdditionalInfo, SessionId)
	-- upvalues: TelemetryEmitterModule (copy), MomentsAnalyticsEvent (copy), FunnelEventActionListModule (copy), FFlagMomentsAvatarTelemetryParity (copy), FunnelEventNamesModule (copy), SessionManagerModule (copy), GetFFlagMomentsCreationSaveDraftModule (copy), EventNamesModule (copy), FireFunnelAnalyticsEventModule (copy)
	TelemetryEmitterModule.emit(MomentsAnalyticsEvent, { eventName = EventName, additionalInfo = AdditionalInfo })
	local FunnelEventActionListModuleEntry = FunnelEventActionListModule[EventName]
	
	if FunnelEventActionListModuleEntry ~= nil then
		for _, value in FunnelEventActionListModuleEntry do
			if (not FFlagMomentsAvatarTelemetryParity or SessionId == nil or value.funnelType ~= FunnelEventNamesModule.FunnelTypes.CreationFlow or SessionManagerModule.getSessionId(value.funnelType) == SessionId) and (not GetFFlagMomentsCreationSaveDraftModule() or not value.onlyIfSessionOpen or SessionManagerModule.getSessionId(value.funnelType) ~= nil) then
				local SessionId1 = SessionManagerModule.getSessionId(value.funnelType) or SessionManagerModule.startSession(value.funnelType)
				
				if value.endSession then
					if FFlagMomentsAvatarTelemetryParity and SessionId ~= nil and EventName == EventNamesModule.MomentsEditingFlowPublished and value.funnelType == FunnelEventNamesModule.FunnelTypes.CreationFlow then
						SessionManagerModule.endSession(value.funnelType, true)
					else
						SessionManagerModule.endSession(value.funnelType)
					end
				end
				if value.stepKey ~= nil then
					FireFunnelAnalyticsEventModule(value.funnelType, value.stepKey, SessionId1)
				end
			end
		end
	end
end