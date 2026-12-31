local Parent = script.Parent.Parent
local Default = require(Parent.LoggingProtocol).default
local NotificationsCommonModule = require(Parent.NotificationsCommon)
local SharedFlagsModule = require(Parent.SharedFlags)
local ModalEventConstantsModule = require(script.Parent.Analytics.ModalEventConstants)
local PushUpsellEventNameModule = require(script.Parent.Analytics.RobloxTelemetryConfigs.PushUpsellEventName)
local NotificationsUpsellConstantsModule = require(script.Parent.NotificationsUpsellConstants)
local SetupPushNotificationsUpsellModule = require(script.Parent.setupPushNotificationsUpsell)
local FFlagPushNotificationsUpsellHomePromptsExperiment = SharedFlagsModule.FFlagPushNotificationsUpsellHomePromptsExperiment
local FFlagPushNotificationsUpsellHomeReportImpressionModule = require(script.Parent.Flags.FFlagPushNotificationsUpsellHomeReportImpression)
local Flag = false

local function _()
	-- upvalues: SharedFlagsModule (copy), Parent (copy)
	local FStringPushNotificationsUpsellHomeCustomPromptName = SharedFlagsModule.FStringPushNotificationsUpsellHomeCustomPromptName
	local Success, Result = pcall(function()
		-- upvalues: Parent (upval), FStringPushNotificationsUpsellHomeCustomPromptName (copy)
		local HttpRequestModule = require(Parent.HttpRequest)
		require(Parent.ServerTriggeredModalImpressions).postPromptImpression(HttpRequestModule.config({
			maxRetryCount = 0,
			requestFunction = HttpRequestModule.requestFunctions.HttpRbxApi
		}), FStringPushNotificationsUpsellHomeCustomPromptName, FStringPushNotificationsUpsellHomeCustomPromptName):catch(function(Err)
			warn(`Home push upsell impression failed: {tostring(Err)}`)
		end)
	end)
	
	if not Success then
		warn(`Home push upsell impression failed: {tostring(Result)}`)
	end
end

local function requestPermission()
	-- upvalues: Flag (ref), NotificationsCommonModule (copy), SharedFlagsModule (copy), Default (copy), PushUpsellEventNameModule (copy), ModalEventConstantsModule (copy), SetupPushNotificationsUpsellModule (copy), NotificationsUpsellConstantsModule (copy), FFlagPushNotificationsUpsellHomeReportImpressionModule (copy), Parent (copy)
	if Flag then return end
	Flag = true
	NotificationsCommonModule.ixpHelper.logUserLayerExposure(SharedFlagsModule.FStringPushNotificationsUpsellHomePromptsExperimentLayer)
	Default:logRobloxTelemetryEvent(PushUpsellEventNameModule, {}, {
		[ModalEventConstantsModule.ActionType] = ModalEventConstantsModule.ShouldRequest,
		[ModalEventConstantsModule.EntryPoint] = "Home"
	}, ModalEventConstantsModule.ModalContextSysUpsell)
	SetupPushNotificationsUpsellModule.OpenModal(NotificationsUpsellConstantsModule.ModalKey.PushUpsellHome, false, "Home")
	
	if FFlagPushNotificationsUpsellHomeReportImpressionModule and SharedFlagsModule.GetFFlagEnablePushNotificationsUpsellModal() then
		local FStringPushNotificationsUpsellHomeCustomPromptName = SharedFlagsModule.FStringPushNotificationsUpsellHomeCustomPromptName
		local Success, Result = pcall(function()
			-- upvalues: Parent (upval), FStringPushNotificationsUpsellHomeCustomPromptName (copy)
			local HttpRequestModule = require(Parent.HttpRequest)
			require(Parent.ServerTriggeredModalImpressions).postPromptImpression(HttpRequestModule.config({
				maxRetryCount = 0,
				requestFunction = HttpRequestModule.requestFunctions.HttpRbxApi
			}), FStringPushNotificationsUpsellHomeCustomPromptName, FStringPushNotificationsUpsellHomeCustomPromptName):catch(function(Err)
				warn(`Home push upsell impression failed: {tostring(Err)}`)
			end)
		end)
		
		if not Success then
			warn(`Home push upsell impression failed: {tostring(Result)}`)
		end
	end
end

return {
	isEnabled = function()
		-- upvalues: FFlagPushNotificationsUpsellHomePromptsExperiment (copy), SharedFlagsModule (copy)
		return FFlagPushNotificationsUpsellHomePromptsExperiment and SharedFlagsModule.FFlagNotificationsUpsellUseRequestPushPermissionHelper
	end,
	handlePromptsResponse = function(p1)
		-- upvalues: FFlagPushNotificationsUpsellHomePromptsExperiment (copy), SharedFlagsModule (copy), requestPermission (copy)
		if not FFlagPushNotificationsUpsellHomePromptsExperiment or not SharedFlagsModule.FFlagNotificationsUpsellUseRequestPushPermissionHelper or type(p1) ~= "table" then return end
		local CustomPrompts = p1.custom_prompts
		
		if type(CustomPrompts) == "table" and CustomPrompts[SharedFlagsModule.FStringPushNotificationsUpsellHomeCustomPromptName] ~= nil then
			requestPermission()
			
			return
		end
	end
}