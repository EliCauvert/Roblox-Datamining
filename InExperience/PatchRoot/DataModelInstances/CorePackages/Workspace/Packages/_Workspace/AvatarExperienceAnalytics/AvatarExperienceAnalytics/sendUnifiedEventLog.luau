-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local SessionService = game:GetService("SessionService")
local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local CryoModule = require(Parent.Cryo)
local IsRunningInStudioFunction = require(Parent.AppCommonLib).isRunningInStudio
local DebugPanelModule = require(Parent.DebugPanel)
local DeviceTier = require(Parent.Devices).DeviceTier
local AnalyticsServiceModule = require(script.Parent.AnalyticsService)
local UnifiedEventLogConstantsModule = require(script.Parent.UnifiedEventLogConstants)
local UnifiedEventPageStoreModule = require(script.Parent.Store.UnifiedEventPageStore)
local UnifiedEventCounterAggregatorModule = require(script.Parent.Lib.UnifiedEventCounterAggregator)
local JourneySessionModule = require(script.Parent.Lib.JourneySession)
local AXUnifiedEventFilterModule = require(script.Parent.AXUnifiedEventFilter)
local _ = require(script.Parent.Generated.UnifiedEventTypes)
local CheckUnifiedEventFieldsModule = require(script.Parent.checkUnifiedEventFields)
local AvatarExperienceFlagsModule = require(Parent.AvatarExperienceFlags)
local FFlagAXSendUnifiedEventLogWithInstance = AvatarExperienceFlagsModule.FFlagAXSendUnifiedEventLogWithInstance
local FFlagAXDebugPanelImpressed = AvatarExperienceFlagsModule.FFlagAXDebugPanelImpressed
local FFlagAXUnifiedEventPageContext = AvatarExperienceFlagsModule.FFlagAXUnifiedEventPageContext
local FFlagAXUnifiedEventCounters = AvatarExperienceFlagsModule.FFlagAXUnifiedEventCounters
local FFlagAXUnifiedEventStrictPayloads = AvatarExperienceFlagsModule.FFlagAXUnifiedEventStrictPayloads
local FFlagAXUnifiedEventJourneySession = AvatarExperienceFlagsModule.FFlagAXUnifiedEventJourneySession
local UnifiedLoggingSurface = require(Parent.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface
local AXSendUnifiedEventsInStudio = game:DefineFastFlag("AXSendUnifiedEventsInStudio", false)
local DeviceMemoryTier = DeviceTier.GetDeviceMemoryTier()

return function(p1, p2, p3)
	-- upvalues: FFlagAXUnifiedEventPageContext (copy), SessionService (copy), UnifiedEventPageStoreModule (copy), CryoModule (copy), DeviceMemoryTier (copy), FFlagAXUnifiedEventJourneySession (copy), JourneySessionModule (copy), FFlagAXUnifiedEventStrictPayloads (copy), UnifiedLoggingSurface (copy), FFlagAXDebugPanelImpressed (copy), DebugPanelModule (copy), FFlagAXSendUnifiedEventLogWithInstance (copy), UnifiedEventLogConstantsModule (copy), IsRunningInStudioFunction (copy), AXSendUnifiedEventsInStudio (copy), FFlagAXUnifiedEventCounters (copy), AXUnifiedEventFilterModule (copy), CheckUnifiedEventFieldsModule (copy), UnifiedEventCounterAggregatorModule (copy), AnalyticsServiceModule (copy)
	if FFlagAXUnifiedEventPageContext then
		local Level2aSessionTag = SessionService:GetSessionTag("level2a")
		local PageFields = UnifiedEventPageStoreModule.getPageFields()
		p1 = CryoModule.Dictionary.join({
			navigationPage = PageFields.navigationPage,
			navigationOpaquePage = PageFields.navigationOpaquePage,
			sessionTag = if Level2aSessionTag == nil or Level2aSessionTag == "" then UnifiedEventPageStoreModule.UNKNOWN else Level2aSessionTag
		}, p1)
	end
	local JoinResult = CryoModule.Dictionary.join({ deviceTier = DeviceMemoryTier or "Unknown" }, p1)
	
	if FFlagAXUnifiedEventJourneySession then
		JoinResult = CryoModule.Dictionary.join(JoinResult, { journeySessionId = JourneySessionModule.get() })
	end
	if FFlagAXUnifiedEventStrictPayloads and JoinResult.surface == nil then
		JoinResult = CryoModule.Dictionary.join(JoinResult, { surface = UnifiedLoggingSurface.UNDEFINED_SURFACE })
	end
	if FFlagAXDebugPanelImpressed then
		DebugPanelModule.AnalyticsFeed.notify({
			feedId = "ax.marketplaceLogging",
			fields = JoinResult,
			instance = if FFlagAXSendUnifiedEventLogWithInstance then p2 else nil,
			eventName = UnifiedEventLogConstantsModule.EVENT_NAME,
			ctx = UnifiedEventLogConstantsModule.EVENT_NAME
		})
	end
	if IsRunningInStudioFunction() and not AXSendUnifiedEventsInStudio then return end
	if FFlagAXUnifiedEventCounters then
		local FilterResult = if p3 == nil or p3.filterPassed == nil then AXUnifiedEventFilterModule.filter(JoinResult, { skipReporting = true }) else p3.filterPassed
		local CheckUnifiedEventFieldsModuleResult = if FFlagAXUnifiedEventStrictPayloads and (p3 == nil or not p3.skipConformanceCheck) then CheckUnifiedEventFieldsModule(JoinResult) else nil
		UnifiedEventCounterAggregatorModule.record(JoinResult, FilterResult, CheckUnifiedEventFieldsModuleResult)
	end
	AnalyticsServiceModule.EventStream:sendTelemetryEvent(UnifiedEventLogConstantsModule.EVENT_NAME, UnifiedEventLogConstantsModule.EVENT_NAME, JoinResult)
end