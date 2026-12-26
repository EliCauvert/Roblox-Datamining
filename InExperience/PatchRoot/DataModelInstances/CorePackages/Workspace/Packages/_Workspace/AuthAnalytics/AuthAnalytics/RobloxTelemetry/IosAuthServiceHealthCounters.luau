-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.9ms ]]

local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Parent = script:FindFirstAncestor("AuthAnalytics").Parent
local Default = require(Parent.LoggingProtocol).default
local TelemetryConfigsModule = require(script.Parent.TelemetryConfigs)
local GetFFlagEnableIosAuthServiceLuaIXPFunction = require(Parent.SharedFlags).GetFFlagEnableIosAuthServiceLuaIXP

local function isIos(): boolean --[[ Line: 33 | Recovered 8 calls inlined by the compiler ]]
	-- upvalues: UserInputService (copy)
	return UserInputService:GetPlatform() == Enum.Platform.IOS
end

local function majorMinor(Text: string) --[[ Line: 40 | Recovered 1 call inlined by the compiler ]]
	if Text == nil or Text == "" then
		return nil
	else
		local Parts = string.split(Text, ".")
		
		return if #Parts == 0 then nil elseif #Parts == 1 then Parts[1] else Parts[1] .. "." .. Parts[2]
	end
end

local function buildCustomFields(Surface, CredentialType, ErrorCode, IosAuthServiceEnabled)
	-- upvalues: RunService (copy), majorMinor (copy)
	local Data = {
		source = "lua",
		surface = Surface,
		iosAuthServiceEnabled = if IosAuthServiceEnabled then "true" else "false"
	}
	
	if CredentialType ~= nil and CredentialType ~= "" then
		Data.credentialType = CredentialType
	end
	if ErrorCode ~= nil and ErrorCode ~= "" then
		Data.errorCode = ErrorCode
	end
	local RobloxVersion: string = RunService:GetRobloxVersion()
	local MajorMinorResult = majorMinor(RobloxVersion)
	if MajorMinorResult ~= nil and MajorMinorResult ~= "" then
		Data.robloxVersion = MajorMinorResult
	end
	return Data
end

local function logCounter(p1, Surface, CredentialType, ErrorCode, p2)
	-- upvalues: GetFFlagEnableIosAuthServiceLuaIXPFunction (copy), UserInputService (copy), Default (copy), buildCustomFields (copy), isIos (copy)
	if not GetFFlagEnableIosAuthServiceLuaIXPFunction() then return end
	if isIos() then
		Default:logRobloxTelemetryCounter(p1, 1, (buildCustomFields(Surface, CredentialType, ErrorCode, p2)))
	end
end

return {
	reportLoginSuccess = function(p1)
		-- upvalues: TelemetryConfigsModule (copy), GetFFlagEnableIosAuthServiceLuaIXPFunction (copy), UserInputService (copy), Default (copy), buildCustomFields (copy), isIos (copy)
		local IosAuthServiceLoginSuccessConfig = TelemetryConfigsModule.IosAuthServiceLoginSuccessConfig
		local CredentialType = p1.credentialType
		local IosAuthServiceEnabled = p1.iosAuthServiceEnabled
		
		if not GetFFlagEnableIosAuthServiceLuaIXPFunction() then return end
		if isIos() then
			Default:logRobloxTelemetryCounter(IosAuthServiceLoginSuccessConfig, 1, (buildCustomFields("login", CredentialType, nil, IosAuthServiceEnabled)))
		end
	end,
	reportLoginFailure = function(p1)
		-- upvalues: TelemetryConfigsModule (copy), GetFFlagEnableIosAuthServiceLuaIXPFunction (copy), UserInputService (copy), Default (copy), buildCustomFields (copy), isIos (copy)
		local IosAuthServiceLoginFailureConfig = TelemetryConfigsModule.IosAuthServiceLoginFailureConfig
		local CredentialType = p1.credentialType
		local ErrorCode = p1.errorCode
		local IosAuthServiceEnabled = p1.iosAuthServiceEnabled
		
		if not GetFFlagEnableIosAuthServiceLuaIXPFunction() then return end
		if isIos() then
			Default:logRobloxTelemetryCounter(IosAuthServiceLoginFailureConfig, 1, (buildCustomFields("login", CredentialType, ErrorCode, IosAuthServiceEnabled)))
		end
	end,
	reportLoginTwoStepRequired = function(p1)
		-- upvalues: TelemetryConfigsModule (copy), GetFFlagEnableIosAuthServiceLuaIXPFunction (copy), UserInputService (copy), Default (copy), buildCustomFields (copy), isIos (copy)
		local IosAuthServiceLoginTwoStepRequiredConfig = TelemetryConfigsModule.IosAuthServiceLoginTwoStepRequiredConfig
		local CredentialType = p1.credentialType
		local IosAuthServiceEnabled = p1.iosAuthServiceEnabled
		
		if not GetFFlagEnableIosAuthServiceLuaIXPFunction() then return end
		if isIos() then
			Default:logRobloxTelemetryCounter(IosAuthServiceLoginTwoStepRequiredConfig, 1, (buildCustomFields("login", CredentialType, nil, IosAuthServiceEnabled)))
		end
	end,
	reportSignupSuccess = function(p1)
		-- upvalues: TelemetryConfigsModule (copy), GetFFlagEnableIosAuthServiceLuaIXPFunction (copy), UserInputService (copy), Default (copy), buildCustomFields (copy), isIos (copy)
		local IosAuthServiceSignupSuccessConfig = TelemetryConfigsModule.IosAuthServiceSignupSuccessConfig
		local CredentialType = p1.credentialType
		local IosAuthServiceEnabled = p1.iosAuthServiceEnabled
		
		if not GetFFlagEnableIosAuthServiceLuaIXPFunction() then return end
		if isIos() then
			Default:logRobloxTelemetryCounter(IosAuthServiceSignupSuccessConfig, 1, (buildCustomFields("signup", CredentialType, nil, IosAuthServiceEnabled)))
		end
	end,
	reportSignupFailure = function(p1)
		-- upvalues: TelemetryConfigsModule (copy), GetFFlagEnableIosAuthServiceLuaIXPFunction (copy), UserInputService (copy), Default (copy), buildCustomFields (copy), isIos (copy)
		local IosAuthServiceSignupFailureConfig = TelemetryConfigsModule.IosAuthServiceSignupFailureConfig
		local CredentialType = p1.credentialType
		local ErrorCode = p1.errorCode
		local IosAuthServiceEnabled = p1.iosAuthServiceEnabled
		
		if not GetFFlagEnableIosAuthServiceLuaIXPFunction() then return end
		if isIos() then
			Default:logRobloxTelemetryCounter(IosAuthServiceSignupFailureConfig, 1, (buildCustomFields("signup", CredentialType, ErrorCode, IosAuthServiceEnabled)))
		end
	end,
	reportPasswordSaveSuccess = function(p1)
		-- upvalues: TelemetryConfigsModule (copy), GetFFlagEnableIosAuthServiceLuaIXPFunction (copy), UserInputService (copy), Default (copy), buildCustomFields (copy), isIos (copy)
		local IosAuthServicePasswordSaveSuccessConfig = TelemetryConfigsModule.IosAuthServicePasswordSaveSuccessConfig
		local CredentialType = p1.credentialType
		local IosAuthServiceEnabled = p1.iosAuthServiceEnabled
		
		if not GetFFlagEnableIosAuthServiceLuaIXPFunction() then return end
		if isIos() then
			Default:logRobloxTelemetryCounter(IosAuthServicePasswordSaveSuccessConfig, 1, (buildCustomFields("passwordSave", CredentialType, nil, IosAuthServiceEnabled)))
		end
	end,
	reportPasswordSaveFailure = function(p1)
		-- upvalues: TelemetryConfigsModule (copy), GetFFlagEnableIosAuthServiceLuaIXPFunction (copy), UserInputService (copy), Default (copy), buildCustomFields (copy), isIos (copy)
		local IosAuthServicePasswordSaveFailureConfig = TelemetryConfigsModule.IosAuthServicePasswordSaveFailureConfig
		local CredentialType = p1.credentialType
		local ErrorCode = p1.errorCode
		local IosAuthServiceEnabled = p1.iosAuthServiceEnabled
		
		if not GetFFlagEnableIosAuthServiceLuaIXPFunction() then return end
		if isIos() then
			Default:logRobloxTelemetryCounter(IosAuthServicePasswordSaveFailureConfig, 1, (buildCustomFields("passwordSave", CredentialType, ErrorCode, IosAuthServiceEnabled)))
		end
	end
}