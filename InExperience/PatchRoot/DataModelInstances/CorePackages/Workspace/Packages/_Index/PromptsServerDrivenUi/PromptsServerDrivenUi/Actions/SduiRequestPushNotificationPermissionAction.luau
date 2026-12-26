-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local Parent = script:FindFirstAncestor("PromptsServerDrivenUi").Parent
local RequestPushNotificationPermissionFunction = require(Parent.NotificationsUpsell).requestPushNotificationPermission
local Default = require(Parent.LoggingProtocol).default
local SduiErrorType = require(Parent.SduiCoreSystem).SduiErrors.SduiErrorType
local ModalEventConstants = require(Parent.NotificationsUpsell).ModalEventConstants
local PushUpsellEventConfig = require(Parent.NotificationsUpsell).PushUpsellEventConfig
local FFlagPushPermissionRequestOpensAndroidSettings = require(Parent.SharedFlags).FFlagPushPermissionRequestOpensAndroidSettings

local function getOpenSettingsStatus(p1) --[[ Line: 19 | Recovered 1 call inlined by the compiler ]]
	return if typeof(p1) == "table" and typeof(p1.openSettingsStatus) == "string" then p1.openSettingsStatus else nil
end

local function logRequestResult(p1, RequestFailed, p2)
	-- upvalues: Default (copy), PushUpsellEventConfig (copy), ModalEventConstants (copy), getOpenSettingsStatus (copy)
	local OpenSettingsStatus = getOpenSettingsStatus(p2)
	
	if OpenSettingsStatus == nil then
		Default:logRobloxTelemetryEvent(PushUpsellEventConfig, {}, {
			[ModalEventConstants.ActionType] = RequestFailed,
			[ModalEventConstants.EntryPoint] = p1
		}, ModalEventConstants.ModalContextSysUpsell)
	else
		Default:logRobloxTelemetryEvent(PushUpsellEventConfig, {}, {
			[ModalEventConstants.ActionType] = ModalEventConstants.SettingsOpened,
			[ModalEventConstants.EntryPoint] = p1,
			[ModalEventConstants.SettingsResult] = OpenSettingsStatus
		}, ModalEventConstants.ModalContextSettingsUpsell)
	end
end

return function(p1, _, p2, _)
	-- upvalues: SduiErrorType (copy), Default (copy), PushUpsellEventConfig (copy), ModalEventConstants (copy), FFlagPushPermissionRequestOpensAndroidSettings (copy), RequestPushNotificationPermissionFunction (copy), logRequestResult (copy)
	local Source = (p1 and p1.actionParams or {}).source
	
	if Source ~= nil and type(Source) ~= "string" then
		p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
			name = "RequestPushNotificationPermission",
			message = "Invalid source",
			propName = "source"
		}, p2.appPage)
		
		return
	end
	local Source1 = Source or "SDUI"
	Default:logRobloxTelemetryEvent(PushUpsellEventConfig, {}, {
		[ModalEventConstants.ActionType] = ModalEventConstants.Opened,
		[ModalEventConstants.EntryPoint] = Source1
	}, ModalEventConstants.ModalContextSysUpsell)
	
	if FFlagPushPermissionRequestOpensAndroidSettings then
		RequestPushNotificationPermissionFunction({ allowOpenSettings = true }):andThen(function(Result)
			-- upvalues: logRequestResult (upval), Source1 (copy), ModalEventConstants (upval)
			logRequestResult(Source1, ModalEventConstants.RequestSuccess, Result)
		end, function(p3)
			-- upvalues: logRequestResult (upval), Source1 (copy), ModalEventConstants (upval)
			logRequestResult(Source1, ModalEventConstants.RequestFailed, p3)
		end)
	else
		RequestPushNotificationPermissionFunction():andThen(function()
			-- upvalues: Default (upval), PushUpsellEventConfig (upval), ModalEventConstants (upval)
			Default:logRobloxTelemetryEvent(PushUpsellEventConfig, {}, {
				[ModalEventConstants.ActionType] = ModalEventConstants.RequestSuccess
			}, ModalEventConstants.ModalContextSysUpsell)
		end, function()
			-- upvalues: Default (upval), PushUpsellEventConfig (upval), ModalEventConstants (upval)
			Default:logRobloxTelemetryEvent(PushUpsellEventConfig, {}, {
				[ModalEventConstants.ActionType] = ModalEventConstants.RequestFailed
			}, ModalEventConstants.ModalContextSysUpsell)
		end)
	end
end