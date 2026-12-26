-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.6ms ]]

local UserInputService = game:GetService("UserInputService")
local NotificationsUpsell = script:FindFirstAncestor("NotificationsUpsell")
local Parent = NotificationsUpsell.Parent
local PermissionsProtocol = require(Parent.PermissionsProtocol).PermissionsProtocol
local PromiseModule = require(Parent.Promise)
local SystemInfoProtocol = require(Parent.SystemInfoProtocol).SystemInfoProtocol
local FIntStreamPushPermissionClientAttributesTimeoutMsModule = require(NotificationsUpsell.Flags.FIntStreamPushPermissionClientAttributesTimeoutMs)
local Keys = {
	PERMISSION_STATUS = "pushNotificationPermissionStatus",
	UPSELL_STATUS = "pushNotificationUpsellStatus",
	RATIONALE_STATUS = "pushNotificationRationaleStatus",
	PUSH_NOTIFICATIONS_ENABLED = "pushNotificationsEnabled",
	CAN_OPEN_NOTIFICATION_SETTINGS = "canOpenNotificationSettings",
	ANDROID_SDK_LEVEL = "androidSdkLevel"
}
local Module = {
	Keys = Keys,
	UNKNOWN = "UNKNOWN",
	_getPlatform = function()
		-- upvalues: UserInputService (copy)
		return UserInputService:GetPlatform()
	end,
	_permissionsProtocol = PermissionsProtocol,
	_systemInfoProtocol = SystemInfoProtocol
}

local function toAttributeValue(SystemVersion) --[[ Line: 44 | Recovered 3 calls inlined by the compiler ]]
	return if typeof(SystemVersion) == "string" and SystemVersion ~= "" then SystemVersion else "UNKNOWN"
end

local function getField(p1, p2) --[[ Line: 48 | Recovered 4 calls inlined by the compiler ]]
	return if typeof(p1) == "table" then p1[p2] else nil
end

local function getPlatform()
	-- upvalues: Module (copy)
	local Success, Result = pcall(Module._getPlatform)
	
	return if Success then Result else nil
end

local function readCanOpenNotificationSettings(): string
	-- upvalues: Module (copy)
	local Success, Result = pcall(Module._permissionsProtocol.isOpenNotificationSettingsSupported)
	
	return if Success then if Result == true then "true" else "false" else "UNKNOWN"
end

local function readAndroidSdkLevel()
	-- upvalues: Module (copy), toAttributeValue (copy)
	local SystemInfoProtocol = Module._systemInfoProtocol
	local Success, Result = pcall(function()
		-- upvalues: SystemInfoProtocol (copy)
		return SystemInfoProtocol.default:getSystemInfo({ SystemInfoProtocol.InfoNames.SYSTEM_VERSION })
	end)
	local SystemVersion = if Success and typeof(Result) == "table" then Result.systemVersion else nil
	
	return toAttributeValue(SystemVersion)
end

local function settleWithin(Read)
	-- upvalues: PromiseModule (copy), FIntStreamPushPermissionClientAttributesTimeoutMsModule (copy), toAttributeValue (copy)
	return PromiseModule.new(function(Callback)
		-- upvalues: PromiseModule (upval), Read (copy), FIntStreamPushPermissionClientAttributesTimeoutMsModule (upval), toAttributeValue (upval)
		PromiseModule.try(Read):andThen(function(Result)
			-- upvalues: Callback (copy), toAttributeValue (upval)
			Callback(toAttributeValue(Result))
		end, function()
			-- upvalues: Callback (copy)
			Callback("UNKNOWN")
		end)
		task.delay(FIntStreamPushPermissionClientAttributesTimeoutMsModule / 1000, Callback, "UNKNOWN")
	end)
end

function Module.build()
	-- upvalues: Module (copy), PromiseModule (copy), Keys (copy), settleWithin (copy), toAttributeValue (copy), getField (copy)
	local Success, Result = pcall(Module._getPlatform)
	local Result1 = if Success then Result else nil
	local IsResultMatch = Result1 == Enum.Platform.Android
	
	if Result1 ~= Enum.Platform.IOS and not IsResultMatch then
		return PromiseModule.resolve({})
	end
	local PermissionsProtocol = Module._permissionsProtocol
	local List = { PermissionsProtocol.Permissions.POST_NOTIFICATIONS }
	local Success1, Result2 = pcall(Module._permissionsProtocol.isOpenNotificationSettingsSupported)
	local True: string = if Success1 then if Result2 == true then "true" else "false" else "UNKNOWN"
	local Map = { [Keys.CAN_OPEN_NOTIFICATION_SETTINGS] = True }
	
	if IsResultMatch then
		local AndroidSdkLevel = Keys.ANDROID_SDK_LEVEL
		local SystemInfoProtocol = Module._systemInfoProtocol
		local Success2, Result3 = pcall(function()
			-- upvalues: SystemInfoProtocol (copy)
			return SystemInfoProtocol.default:getSystemInfo({ SystemInfoProtocol.InfoNames.SYSTEM_VERSION })
		end)
		local SystemVersion = if Success2 and typeof(Result3) == "table" then Result3.systemVersion else nil
		Map[AndroidSdkLevel] = toAttributeValue(SystemVersion)
	end
	local List1 = {
		{
			key = Keys.PERMISSION_STATUS,
			read = function()
				-- upvalues: PermissionsProtocol (copy), List (copy), getField (upval)
				return PermissionsProtocol.default:hasPermissions(List):andThen(function(Result)
					-- upvalues: getField (upval)
					return getField(Result, "status")
				end)
			end
		},
		{
			key = Keys.UPSELL_STATUS,
			read = function()
				-- upvalues: PermissionsProtocol (copy), List (copy), getField (upval)
				return PermissionsProtocol.default:shouldShowUpsell(List):andThen(function(Result)
					-- upvalues: getField (upval)
					return getField(Result, "upsellStatus")
				end)
			end
		},
		{
			key = Keys.RATIONALE_STATUS,
			read = function()
				-- upvalues: PermissionsProtocol (copy), List (copy), getField (upval)
				return PermissionsProtocol.default:shouldShowRationale(List):andThen(function(Result)
					-- upvalues: getField (upval)
					return getField(Result, "upsellStatus")
				end)
			end
		}
	}
	
	if IsResultMatch and True == "true" then
		table.insert(List1, {
			key = Keys.PUSH_NOTIFICATIONS_ENABLED,
			read = function()
				-- upvalues: PermissionsProtocol (copy), getField (upval)
				return PermissionsProtocol.default:getPushNotificationsEnabled():andThen(function(Result)
					-- upvalues: getField (upval)
					local Enabled = getField(Result, "enabled")
					
					return if Enabled == true then "true" elseif Enabled == false then "false" else nil
				end)
			end
		})
	end
	local List2 = {}
	
	for _, Value in List1 do
		table.insert(List2, settleWithin(Value.read))
	end
	return PromiseModule.all(List2):andThen(function(Result)
		-- upvalues: List1 (copy), Map (copy)
		for i, Value in List1 do
			Map[Value.key] = Result[i]
		end
		return Map
	end)
end

return Module