-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local AvatarEditorService = game:GetService("AvatarEditorService")
local Parent = script:FindFirstAncestor("AvatarExperienceSave").Parent
local PromiseModule = require(Parent.Promise)
local _ = require(Parent.LuauPolyfill)
local AvatarExperienceAnalyticsModule = require(Parent.AvatarExperienceAnalytics)
local AvatarExperienceFlagsModule = require(Parent.AvatarExperienceFlags)
local BuildProfileConfigurationApplyConfigModule = require(script.Parent.buildProfileConfigurationApplyConfig)
local ReportAvatarEventCounterNoAnalyticsArgumentFunction = AvatarExperienceAnalyticsModule.reportAvatarEventCounterNoAnalyticsArgument
local ReportAvatarEditorServiceCounterFunction = AvatarExperienceAnalyticsModule.reportAvatarEditorServiceCounter
local AvatarEditorServiceErrors = AvatarExperienceAnalyticsModule.Constants.AVATAR_EDITOR_SERVICE_ERRORS
local AvatarEditorServiceEvents = AvatarExperienceAnalyticsModule.Constants.AVATAR_EDITOR_SERVICE_EVENTS
local AvatarEditorServiceCounterStatus = AvatarExperienceAnalyticsModule.Constants.AVATAR_EDITOR_SERVICE_COUNTER_STATUS
local FFlagAXAvatarEditorServiceTelemetryV2 = AvatarExperienceFlagsModule.FFlagAXAvatarEditorServiceTelemetryV2
local FFlagAXDeprecateAvatarEditorServiceTelemetryV1 = AvatarExperienceFlagsModule.FFlagAXDeprecateAvatarEditorServiceTelemetryV1

return function(BackgroundAssetId)
	-- upvalues: PromiseModule (copy), AvatarExperienceFlagsModule (copy), BuildProfileConfigurationApplyConfigModule (copy), FFlagAXAvatarEditorServiceTelemetryV2 (copy), ReportAvatarEditorServiceCounterFunction (copy), AvatarEditorServiceEvents (copy), AvatarEditorServiceCounterStatus (copy), AvatarEditorService (copy), FFlagAXDeprecateAvatarEditorServiceTelemetryV1 (copy), ReportAvatarEventCounterNoAnalyticsArgumentFunction (copy), AvatarEditorServiceErrors (copy)
	return PromiseModule.new(function(Callback: (any) -> (), Callback1: (any) -> ())
		-- upvalues: AvatarExperienceFlagsModule (upval), BuildProfileConfigurationApplyConfigModule (upval), BackgroundAssetId (copy), FFlagAXAvatarEditorServiceTelemetryV2 (upval), ReportAvatarEditorServiceCounterFunction (upval), AvatarEditorServiceEvents (upval), AvatarEditorServiceCounterStatus (upval), AvatarEditorService (upval), FFlagAXDeprecateAvatarEditorServiceTelemetryV1 (upval), ReportAvatarEventCounterNoAnalyticsArgumentFunction (upval), AvatarEditorServiceErrors (upval)
		local ProfileConfigurationApplyConfigModule = if AvatarExperienceFlagsModule.FFlagAXProfileConfigurationMultiFieldApply then BuildProfileConfigurationApplyConfigModule(BackgroundAssetId) else { BackgroundAssetId = BackgroundAssetId }
		
		if FFlagAXAvatarEditorServiceTelemetryV2 then
			ReportAvatarEditorServiceCounterFunction(AvatarEditorServiceEvents.NoPromptApplyProfileConfiguration, AvatarEditorServiceCounterStatus.Request)
		end
		local NoPromptApplyProfileConfigurationResult = AvatarEditorService:NoPromptApplyProfileConfiguration(ProfileConfigurationApplyConfigModule)
		while not NoPromptApplyProfileConfigurationResult do
			if FFlagAXAvatarEditorServiceTelemetryV2 then
				ReportAvatarEditorServiceCounterFunction(AvatarEditorServiceEvents.NoPromptApplyProfileConfiguration, AvatarEditorServiceCounterStatus.Error)
			end
			AvatarEditorService.PromptApplyProfileConfigurationCompleted:Wait()
			
			if not FFlagAXDeprecateAvatarEditorServiceTelemetryV1 then
				ReportAvatarEventCounterNoAnalyticsArgumentFunction(AvatarEditorServiceErrors.NoPromptApplyProfileConfiguration)
			end
			if FFlagAXAvatarEditorServiceTelemetryV2 then
				ReportAvatarEditorServiceCounterFunction(AvatarEditorServiceEvents.NoPromptApplyProfileConfiguration, AvatarEditorServiceCounterStatus.Request)
			end
			NoPromptApplyProfileConfigurationResult = AvatarEditorService:NoPromptApplyProfileConfiguration(ProfileConfigurationApplyConfigModule)
		end
		local Result = AvatarEditorService.PromptApplyProfileConfigurationCompleted:Wait()
		
		if Result == Enum.AvatarPromptResult.Success then
			if FFlagAXAvatarEditorServiceTelemetryV2 then
				ReportAvatarEditorServiceCounterFunction(AvatarEditorServiceEvents.NoPromptApplyProfileConfiguration, AvatarEditorServiceCounterStatus.Success)
			end
			Callback({ avatarPromptResult = Result })
		else
			if not FFlagAXDeprecateAvatarEditorServiceTelemetryV1 then
				ReportAvatarEventCounterNoAnalyticsArgumentFunction(AvatarEditorServiceErrors.PromptApplyProfileConfigurationCompleted)
			end
			if FFlagAXAvatarEditorServiceTelemetryV2 then
				ReportAvatarEditorServiceCounterFunction(AvatarEditorServiceEvents.NoPromptApplyProfileConfiguration, AvatarEditorServiceCounterStatus.Error, Result)
			end
			Callback1({ avatarPromptResult = Result })
		end
	end)
end