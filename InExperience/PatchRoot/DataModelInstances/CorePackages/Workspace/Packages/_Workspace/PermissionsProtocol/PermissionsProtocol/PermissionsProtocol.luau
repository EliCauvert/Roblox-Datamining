-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 11.1ms ]]

local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Parent = script.Parent.Parent
local MessageBus = require(Parent.MessageBus).MessageBus
local PromiseModule = require(Parent.Promise)
local TModule = require(Parent.t)
local IsVersionAtLeastModule = require(script.Parent.isVersionAtLeast)
local GetFFlagLuaEnableShowUpsellMethodFunction = require(Parent.SharedFlags).GetFFlagLuaEnableShowUpsellMethod
local ScopedSubscribersForPermissionsProtocol2 = game:DefineFastFlag("ScopedSubscribersForPermissionsProtocol2", false)
local _ = require(script.Parent.PermissionsProtocolTypes)
game:DefineFastFlag("DebugRomarkAudioPermissionsBypass", false)
game:DefineFastFlag("EnableAndroidOpenNotificationSettings", false)
game:DefineFastString("AndroidOpenNotificationSettingsMinVersion", "")
game:DefineFastFlag("PermissionsProtocolNonStickyResponses", false)
local Permissions = {
	CAMERA_ACCESS = "CAMERA_ACCESS",
	MICROPHONE_ACCESS = "MICROPHONE_ACCESS",
	LOCAL_NETWORK = "LOCAL_NETWORK",
	CONTACTS_ACCESS = "CONTACTS_ACCESS",
	WRITE_MEDIA_STORAGE = "WRITE_MEDIA_STORAGE",
	POST_NOTIFICATIONS = "POST_NOTIFICATIONS"
}
local Status = {
	AUTHORIZED = "AUTHORIZED",
	DENIED = "DENIED",
	RESTRICTED = "RESTRICTED",
	UNSUPPORTED = "UNSUPPORTED"
}
local UpsellStatus = {
	SHOW = "SHOW",
	HIDE = "HIDE",
	UNSUPPORTED = "UNSUPPORTED"
}
local OpenSettingsStatus = {
	OPENED_NOTIFICATION_SETTINGS = "OPENED_NOTIFICATION_SETTINGS",
	OPENED_APP_SETTINGS = "OPENED_APP_SETTINGS",
	FAILED = "FAILED"
}
local ArrayResult = TModule.array(TModule.valueOf(Permissions))
local ValueOfResult = TModule.valueOf(Status)
local ValueOfResult1 = TModule.valueOf(UpsellStatus)
local Module = {
	_openNotificationSettingsTimeoutSeconds = 5,
	_getPushNotificationsEnabledTimeoutSeconds = 1,
	Permissions = Permissions,
	Status = Status,
	UpsellStatus = UpsellStatus,
	OpenSettingsStatus = OpenSettingsStatus,
	PERMISSION_REQUEST_PROTOCOL_METHOD_REQUEST_DESCRIPTOR = {
		protocolName = "PermissionsProtocol",
		methodName = "PermissionsRequest",
		validateParams = TModule.strictInterface({ permissions = ArrayResult })
	},
	PERMISSION_REQUEST_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR = {
		protocolName = "PermissionsProtocol",
		methodName = "PermissionsRequest",
		validateParams = TModule.strictInterface({ status = ValueOfResult, missingPermissions = ArrayResult })
	},
	HAS_PERMISSIONS_PROTOCOL_METHOD_REQUEST_DESCRIPTOR = {
		protocolName = "PermissionsProtocol",
		methodName = "HasPermissions",
		validateParams = TModule.strictInterface({ permissions = ArrayResult })
	},
	HAS_PERMISSIONS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR = {
		protocolName = "PermissionsProtocol",
		methodName = "HasPermissions",
		validateParams = TModule.strictInterface({ status = ValueOfResult, missingPermissions = ArrayResult })
	},
	SUPPORTS_PERMISSIONS_PROTOCOL_METHOD_REQUEST_DESCRIPTOR = {
		protocolName = "PermissionsProtocol",
		methodName = "SupportsPermissions",
		validateParams = TModule.strictInterface({ includeStatus = TModule.literal(false) })
	},
	SUPPORTS_PERMISSIONS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR = {
		protocolName = "PermissionsProtocol",
		methodName = "SupportsPermissions",
		validateParams = TModule.strictInterface({ permissions = ArrayResult })
	},
	SHOULD_SHOW_PERMISSION_UPSELL_PROTOCOL_METHOD_REQUEST_DESCRIPTOR = {
		protocolName = "PermissionsProtocol",
		methodName = "ShouldShowPermissionUpsell",
		validateParams = TModule.strictInterface({ permissions = ArrayResult })
	},
	SHOULD_SHOW_PERMISSION_UPSELL_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR = {
		protocolName = "PermissionsProtocol",
		methodName = "ShouldShowPermissionUpsell",
		validateParams = TModule.strictInterface({
			hiddenUpsellPermissions = ArrayResult,
			upsellStatus = ValueOfResult1
		})
	},
	SHOULD_SHOW_PERMISSION_RATIONALE_PROTOCOL_METHOD_REQUEST_DESCRIPTOR = {
		protocolName = "PermissionsProtocol",
		methodName = "ShouldShowRequestPermissionRationale",
		validateParams = TModule.strictInterface({ permissions = ArrayResult })
	},
	SHOULD_SHOW_PERMISSION_RATIONALE_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR = {
		protocolName = "PermissionsProtocol",
		methodName = "ShouldShowRequestPermissionRationale",
		validateParams = TModule.strictInterface({
			hiddenUpsellPermissions = ArrayResult,
			upsellStatus = ValueOfResult1
		})
	},
	OPEN_NOTIFICATION_SETTINGS_PROTOCOL_METHOD_REQUEST_DESCRIPTOR = {
		protocolName = "PermissionsProtocol",
		methodName = "OpenNotificationSettings",
		validateParams = TModule.strictInterface({ permissions = ArrayResult })
	},
	OPEN_NOTIFICATION_SETTINGS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR = {
		protocolName = "PermissionsProtocol",
		methodName = "OpenNotificationSettings",
		validateParams = TModule.strictInterface({ status = TModule.valueOf(OpenSettingsStatus) })
	},
	GET_PUSH_NOTIFICATIONS_ENABLED_PROTOCOL_METHOD_REQUEST_DESCRIPTOR = {
		protocolName = "PermissionsProtocol",
		methodName = "GetPushNotificationsEnabled",
		validateParams = TModule.strictInterface({ permissions = ArrayResult })
	},
	GET_PUSH_NOTIFICATIONS_ENABLED_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR = {
		protocolName = "PermissionsProtocol",
		methodName = "GetPushNotificationsEnabled",
		validateParams = TModule.strictInterface({ enabled = TModule.boolean })
	},
	_getPlatform = function()
		-- upvalues: UserInputService (copy)
		return UserInputService:GetPlatform()
	end,
	_getVersion = function()
		-- upvalues: RunService (copy)
		return RunService:GetRobloxVersion()
	end
}
Module.__index = Module

local function getPermissionRequestTelemetryData(Permissions)
	-- upvalues: Module (copy)
	local T = {}
	
	for _, Permission in pairs(Permissions) do
		if Permission == Module.Permissions.CAMERA_ACCESS then
			T.camera_access_requested = ""
		end
		if Permission == Module.Permissions.MICROPHONE_ACCESS then
			T.microphone_access_requested = ""
		end
		if Permission == Module.Permissions.LOCAL_NETWORK then
			T.local_network_requested = ""
		end
		if Permission == Module.Permissions.CONTACTS_ACCESS then
			T.contacts_access_requested = ""
		end
	end
	return T
end

local function createSequencedProtocolMethodCall(ActiveCalls, HasPermissionsProtocolMethodResponseDescriptor, HasPermissionsProtocolMethodRequestDescriptor, p1, p2, p3)
	-- upvalues: PromiseModule (copy), MessageBus (copy)
	assert(HasPermissionsProtocolMethodRequestDescriptor.validateParams(p1))
	local v1 = (ActiveCalls[HasPermissionsProtocolMethodResponseDescriptor] or PromiseModule.resolve()):finally(function()
		-- upvalues: PromiseModule (upval), MessageBus (upval), HasPermissionsProtocolMethodResponseDescriptor (copy), p3 (copy), HasPermissionsProtocolMethodRequestDescriptor (copy), p1 (copy), p2 (copy)
		return PromiseModule.new(function(Callback)
			-- upvalues: MessageBus (upval), HasPermissionsProtocolMethodResponseDescriptor (upval), p3 (upval), HasPermissionsProtocolMethodRequestDescriptor (upval), p1 (upval), p2 (upval)
			local NewResult = MessageBus.Subscriber.new()
			NewResult:subscribeProtocolMethodResponse(HasPermissionsProtocolMethodResponseDescriptor, function(p4)
				-- upvalues: NewResult (copy), HasPermissionsProtocolMethodResponseDescriptor (upval), Callback (copy)
				NewResult:unsubscribeToProtocolMethodResponse(HasPermissionsProtocolMethodResponseDescriptor)
				Callback(p4)
			end, p3)
			MessageBus.publishProtocolMethodRequest(HasPermissionsProtocolMethodRequestDescriptor, p1, p2)
		end)
	end)
	ActiveCalls[HasPermissionsProtocolMethodResponseDescriptor] = v1
	
	return v1
end

local function getResponseSticky() --[[ Line: 257 | Recovered 10 calls inlined by the compiler ]]
	return not game:GetFastFlag("PermissionsProtocolNonStickyResponses") and nil
end

local function getPlatform()
	-- upvalues: Module (copy)
	local Success, Result = pcall(Module._getPlatform)
	
	return if Success then Result else nil
end

local function isAndroidNotificationSettingsGateOpen() --[[ Line: 266 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: IsVersionAtLeastModule (copy), Module (copy)
	return game:GetFastFlag("EnableAndroidOpenNotificationSettings") and IsVersionAtLeastModule(Module._getVersion(), game:GetFastString("AndroidOpenNotificationSettingsMinVersion"))
end

local function callPushNotificationSettingsMethod(p1, GetPushNotificationsEnabledProtocolMethodRequestDescriptor, GetPushNotificationsEnabledProtocolMethodResponseDescriptor)
	-- upvalues: Module (copy), getPermissionRequestTelemetryData (copy), ScopedSubscribersForPermissionsProtocol2 (copy), createSequencedProtocolMethodCall (copy), PromiseModule (copy), MessageBus (copy)
	local Permissions = { Module.Permissions.POST_NOTIFICATIONS }
	local Data = { permissions = Permissions }
	local PermissionRequestTelemetryData = getPermissionRequestTelemetryData(Permissions)
	
	if ScopedSubscribersForPermissionsProtocol2 then
		return (createSequencedProtocolMethodCall(p1.activeCalls, GetPushNotificationsEnabledProtocolMethodResponseDescriptor, GetPushNotificationsEnabledProtocolMethodRequestDescriptor, Data, PermissionRequestTelemetryData, false))
	else
		local NewPromise = PromiseModule.new(function(Callback, _)
			-- upvalues: p1 (copy), GetPushNotificationsEnabledProtocolMethodResponseDescriptor (copy)
			p1.subscriber:subscribeProtocolMethodResponse(GetPushNotificationsEnabledProtocolMethodResponseDescriptor, function(p2)
				-- upvalues: p1 (upval), GetPushNotificationsEnabledProtocolMethodResponseDescriptor (upval), Callback (copy)
				p1.subscriber:unsubscribeToProtocolMethodResponse(GetPushNotificationsEnabledProtocolMethodResponseDescriptor)
				Callback(p2)
			end, false)
		end)
		MessageBus.publishProtocolMethodRequest(GetPushNotificationsEnabledProtocolMethodRequestDescriptor, Data, PermissionRequestTelemetryData)
		
		return NewPromise
	end
end

function Module.new()
	-- upvalues: ScopedSubscribersForPermissionsProtocol2 (copy), MessageBus (copy), Module (copy)
	return (setmetatable({
		activeCalls = if ScopedSubscribersForPermissionsProtocol2 then {} else nil,
		subscriber = if ScopedSubscribersForPermissionsProtocol2 then nil else MessageBus.Subscriber.new()
	}, Module))
end

function Module:hasPermissions(Permissions)
	-- upvalues: ScopedSubscribersForPermissionsProtocol2 (copy), createSequencedProtocolMethodCall (copy), getPermissionRequestTelemetryData (copy), PromiseModule (copy), MessageBus (copy), getResponseSticky (copy)
	if ScopedSubscribersForPermissionsProtocol2 then
		return (createSequencedProtocolMethodCall(self.activeCalls, self.HAS_PERMISSIONS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR, self.HAS_PERMISSIONS_PROTOCOL_METHOD_REQUEST_DESCRIPTOR, { permissions = Permissions }, getPermissionRequestTelemetryData(Permissions), getResponseSticky()))
	else
		local NewPromise = PromiseModule.new(function(Callback, _)
			-- upvalues: self (copy), getResponseSticky (upval)
			local HasPermissionsProtocolMethodResponseDescriptor = self.HAS_PERMISSIONS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR
			self.subscriber:subscribeProtocolMethodResponse(HasPermissionsProtocolMethodResponseDescriptor, function(p1)
				-- upvalues: self (upval), HasPermissionsProtocolMethodResponseDescriptor (copy), Callback (copy)
				self.subscriber:unsubscribeToProtocolMethodResponse(HasPermissionsProtocolMethodResponseDescriptor)
				Callback(p1)
			end, getResponseSticky())
		end)
		MessageBus.publishProtocolMethodRequest(self.HAS_PERMISSIONS_PROTOCOL_METHOD_REQUEST_DESCRIPTOR, { permissions = Permissions }, (getPermissionRequestTelemetryData(Permissions)))
		
		return NewPromise
	end
end

function Module:requestPermissions(Permissions)
	-- upvalues: Module (copy), PromiseModule (copy), ScopedSubscribersForPermissionsProtocol2 (copy), createSequencedProtocolMethodCall (copy), getPermissionRequestTelemetryData (copy), MessageBus (copy), getResponseSticky (copy)
	if game:GetFastFlag("DebugRomarkAudioPermissionsBypass") then
		return PromiseModule.resolve({
			missingPermissions = {},
			status = Module.Status.AUTHORIZED
		})
	elseif ScopedSubscribersForPermissionsProtocol2 then
		return (createSequencedProtocolMethodCall(self.activeCalls, self.PERMISSION_REQUEST_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR, self.PERMISSION_REQUEST_PROTOCOL_METHOD_REQUEST_DESCRIPTOR, { permissions = Permissions }, getPermissionRequestTelemetryData(Permissions), getResponseSticky()))
	else
		local NewPromise = PromiseModule.new(function(Callback, _)
			-- upvalues: self (copy), getResponseSticky (upval)
			local PermissionRequestProtocolMethodResponseDescriptor = self.PERMISSION_REQUEST_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR
			self.subscriber:subscribeProtocolMethodResponse(PermissionRequestProtocolMethodResponseDescriptor, function(p1)
				-- upvalues: self (upval), PermissionRequestProtocolMethodResponseDescriptor (copy), Callback (copy)
				self.subscriber:unsubscribeToProtocolMethodResponse(PermissionRequestProtocolMethodResponseDescriptor)
				Callback(p1)
			end, getResponseSticky())
		end)
		MessageBus.publishProtocolMethodRequest(self.PERMISSION_REQUEST_PROTOCOL_METHOD_REQUEST_DESCRIPTOR, { permissions = Permissions }, (getPermissionRequestTelemetryData(Permissions)))
		
		return NewPromise
	end
end

function Module:getSupportedPermissionsList()
	-- upvalues: ScopedSubscribersForPermissionsProtocol2 (copy), createSequencedProtocolMethodCall (copy), PromiseModule (copy), MessageBus (copy), getResponseSticky (copy)
	if ScopedSubscribersForPermissionsProtocol2 then
		return (createSequencedProtocolMethodCall(self.activeCalls, self.SUPPORTS_PERMISSIONS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR, self.SUPPORTS_PERMISSIONS_PROTOCOL_METHOD_REQUEST_DESCRIPTOR, { includeStatus = false }, {}, getResponseSticky()))
	else
		local NewPromise = PromiseModule.new(function(Callback, _)
			-- upvalues: self (copy), getResponseSticky (upval)
			local SupportsPermissionsProtocolMethodResponseDescriptor = self.SUPPORTS_PERMISSIONS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR
			self.subscriber:subscribeProtocolMethodResponse(SupportsPermissionsProtocolMethodResponseDescriptor, function(p1)
				-- upvalues: self (upval), SupportsPermissionsProtocolMethodResponseDescriptor (copy), Callback (copy)
				self.subscriber:unsubscribeToProtocolMethodResponse(SupportsPermissionsProtocolMethodResponseDescriptor)
				Callback(p1)
			end, getResponseSticky())
		end)
		MessageBus.publishProtocolMethodRequest(self.SUPPORTS_PERMISSIONS_PROTOCOL_METHOD_REQUEST_DESCRIPTOR, { includeStatus = false }, {})
		
		return NewPromise
	end
end

function Module:supportsPermissions(p1)
	-- upvalues: ArrayResult (copy), PromiseModule (copy)
	assert(ArrayResult(p1))
	
	return (self:getSupportedPermissionsList():andThen(function(Result)
		-- upvalues: p1 (copy), PromiseModule (upval)
		local Permissions = Result and Result.permissions
		
		if not Permissions then
			return PromiseModule.reject()
		end
		local Flag = nil
		for _, Value in pairs(p1) do
			Flag = false
			
			for _, Permission in pairs(Permissions) do
				if Value == Permission then
					Flag = true
					break
				end
			end
			if not Flag then
				return PromiseModule.resolve(false)
			end
		end
		return PromiseModule.resolve(true)
	end))
end

function Module:checkOrRequestPermissions(Permissions)
	-- upvalues: ArrayResult (copy), PromiseModule (copy), Module (copy)
	assert(ArrayResult(Permissions))
	
	return self:supportsPermissions(Permissions):andThen(function(Result)
		-- upvalues: PromiseModule (upval), Module (upval), self (copy), Permissions (copy)
		if Result then
			return (self:hasPermissions(Permissions):andThen(function(Result)
				-- upvalues: Module (upval), PromiseModule (upval), self (upval), Permissions (upval)
				if Result.status == Module.Status.AUTHORIZED then
					return PromiseModule.resolve(Result.status)
				else
					return self:requestPermissions(Permissions):andThen(function(Result)
						-- upvalues: PromiseModule (upval)
						return PromiseModule.resolve(Result.status)
					end)
				end
			end))
		else
			return PromiseModule.resolve(Module.Status.UNSUPPORTED)
		end
	end, function(_)
		-- upvalues: PromiseModule (upval), Module (upval)
		return PromiseModule.resolve(Module.Status.UNSUPPORTED)
	end)
end

function Module:shouldShowUpsell(Permissions)
	-- upvalues: GetFFlagLuaEnableShowUpsellMethodFunction (copy), PromiseModule (copy), ScopedSubscribersForPermissionsProtocol2 (copy), createSequencedProtocolMethodCall (copy), getPermissionRequestTelemetryData (copy), MessageBus (copy), getResponseSticky (copy)
	if not GetFFlagLuaEnableShowUpsellMethodFunction() then
		return PromiseModule.resolve({})
	elseif ScopedSubscribersForPermissionsProtocol2 then
		return (createSequencedProtocolMethodCall(self.activeCalls, self.SHOULD_SHOW_PERMISSION_UPSELL_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR, self.SHOULD_SHOW_PERMISSION_UPSELL_PROTOCOL_METHOD_REQUEST_DESCRIPTOR, { permissions = Permissions }, getPermissionRequestTelemetryData(Permissions), getResponseSticky()))
	else
		local NewPromise = PromiseModule.new(function(Callback, _)
			-- upvalues: self (copy), getResponseSticky (upval)
			local ShouldShowPermissionUpsellProtocolMethodResponseDescriptor = self.SHOULD_SHOW_PERMISSION_UPSELL_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR
			self.subscriber:subscribeProtocolMethodResponse(ShouldShowPermissionUpsellProtocolMethodResponseDescriptor, function(p2)
				-- upvalues: self (upval), ShouldShowPermissionUpsellProtocolMethodResponseDescriptor (copy), Callback (copy)
				self.subscriber:unsubscribeToProtocolMethodResponse(ShouldShowPermissionUpsellProtocolMethodResponseDescriptor)
				Callback(p2)
			end, getResponseSticky())
		end)
		MessageBus.publishProtocolMethodRequest(self.SHOULD_SHOW_PERMISSION_UPSELL_PROTOCOL_METHOD_REQUEST_DESCRIPTOR, { permissions = Permissions }, (getPermissionRequestTelemetryData(Permissions)))
		
		return NewPromise
	end
end

function Module:shouldShowRationale(Permissions)
	-- upvalues: ScopedSubscribersForPermissionsProtocol2 (copy), createSequencedProtocolMethodCall (copy), getPermissionRequestTelemetryData (copy), PromiseModule (copy), MessageBus (copy), getResponseSticky (copy)
	if ScopedSubscribersForPermissionsProtocol2 then
		return (createSequencedProtocolMethodCall(self.activeCalls, self.SHOULD_SHOW_PERMISSION_RATIONALE_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR, self.SHOULD_SHOW_PERMISSION_RATIONALE_PROTOCOL_METHOD_REQUEST_DESCRIPTOR, { permissions = Permissions }, getPermissionRequestTelemetryData(Permissions), getResponseSticky()))
	else
		local NewPromise = PromiseModule.new(function(Callback, _)
			-- upvalues: self (copy), getResponseSticky (upval)
			local ShouldShowPermissionRationaleProtocolMethodResponseDescriptor = self.SHOULD_SHOW_PERMISSION_RATIONALE_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR
			self.subscriber:subscribeProtocolMethodResponse(ShouldShowPermissionRationaleProtocolMethodResponseDescriptor, function(p2)
				-- upvalues: self (upval), ShouldShowPermissionRationaleProtocolMethodResponseDescriptor (copy), Callback (copy)
				self.subscriber:unsubscribeToProtocolMethodResponse(ShouldShowPermissionRationaleProtocolMethodResponseDescriptor)
				Callback(p2)
			end, getResponseSticky())
		end)
		MessageBus.publishProtocolMethodRequest(self.SHOULD_SHOW_PERMISSION_RATIONALE_PROTOCOL_METHOD_REQUEST_DESCRIPTOR, { permissions = Permissions }, (getPermissionRequestTelemetryData(Permissions)))
		
		return NewPromise
	end
end

function Module.isOpenNotificationSettingsSupported()
	-- upvalues: Module (copy), IsVersionAtLeastModule (copy), isAndroidNotificationSettingsGateOpen (copy)
	local Success, Result = pcall(Module._getPlatform)
	local Result1 = if Success then Result else nil
	
	return Result1 == Enum.Platform.IOS or Result1 == Enum.Platform.Android and isAndroidNotificationSettingsGateOpen()
end

function Module:openNotificationSettings()
	-- upvalues: Module (copy), PromiseModule (copy), OpenSettingsStatus (copy), callPushNotificationSettingsMethod (copy)
	if not Module.isOpenNotificationSettingsSupported() then
		return PromiseModule.resolve({ status = OpenSettingsStatus.FAILED })
	end
	local Success, Result = pcall(Module._getPlatform)
	
	if (if Success then Result else nil) == Enum.Platform.IOS then
		return self:requestPermissions({ Module.Permissions.POST_NOTIFICATIONS }):andThen(function()
			-- upvalues: OpenSettingsStatus (upval)
			return { status = OpenSettingsStatus.OPENED_APP_SETTINGS }
		end, function()
			-- upvalues: OpenSettingsStatus (upval)
			return { status = OpenSettingsStatus.FAILED }
		end)
	else
		return callPushNotificationSettingsMethod(self, self.OPEN_NOTIFICATION_SETTINGS_PROTOCOL_METHOD_REQUEST_DESCRIPTOR, self.OPEN_NOTIFICATION_SETTINGS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR):timeout(Module._openNotificationSettingsTimeoutSeconds):andThen(function(Result)
			return { status = Result.status }
		end, function()
			-- upvalues: OpenSettingsStatus (upval)
			return { status = OpenSettingsStatus.FAILED }
		end)
	end
end

function Module:getPushNotificationsEnabled()
	-- upvalues: Module (copy), IsVersionAtLeastModule (copy), PromiseModule (copy), callPushNotificationSettingsMethod (copy), isAndroidNotificationSettingsGateOpen (copy)
	local Success, Result = pcall(Module._getPlatform)
	
	if (if Success then Result else nil) == Enum.Platform.Android and isAndroidNotificationSettingsGateOpen() then
		return callPushNotificationSettingsMethod(self, self.GET_PUSH_NOTIFICATIONS_ENABLED_PROTOCOL_METHOD_REQUEST_DESCRIPTOR, self.GET_PUSH_NOTIFICATIONS_ENABLED_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR):timeout(Module._getPushNotificationsEnabledTimeoutSeconds, "TIMEOUT"):andThen(function(Result)
			return { enabled = Result.enabled }
		end)
	else
		return PromiseModule.reject("UNSUPPORTED")
	end
end

Module.default = Module.new()

return Module