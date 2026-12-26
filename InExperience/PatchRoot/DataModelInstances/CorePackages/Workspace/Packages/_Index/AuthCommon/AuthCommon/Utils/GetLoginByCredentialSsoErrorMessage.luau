-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local GetAppFeaturePoliciesFunction = require(AuthCommon.Parent.UniversalAppPolicy).getAppFeaturePolicies
local LoginErrorCodesModule = require(AuthCommon.Enums.LoginErrorCodes)
local LoginErrorCodeSSOModule = require(AuthCommon.Enums.LoginErrorCodeSSO)
local FFlagEnableIllegalChildAccountLinkingErrorMessageOnSSOModule = require(AuthCommon.Flags.FFlagEnableIllegalChildAccountLinkingErrorMessageOnSSO)
local Set = {
	[LoginErrorCodesModule.AccountLocked] = true,
	[LoginErrorCodesModule.EmptyAccountSwitchBlobRequired] = true,
	[LoginErrorCodesModule.ParentEmptyAccountSwitchBlobRequired] = true
}

local function isXboxPlatform(PlatformAccountName): boolean --[[ Line: 29 | Recovered 3 calls inlined by the compiler ]]
	return string.find(PlatformAccountName or "", "Xbox", 1, true) ~= nil
end

local function isPlayStationPlatform(Platform): boolean --[[ Line: 33 | Recovered 2 calls inlined by the compiler ]]
	return string.find(Platform or "", "PlayStation", 1, true) ~= nil
end

local function withPlatform(p1, Platform)
	return { p1, platform = Platform }
end

local function xboxErrorMessage(AccountNotVerified, Platform, p1, p2)
	-- upvalues: LoginErrorCodesModule (copy), LoginErrorCodeSSOModule (copy), FFlagEnableIllegalChildAccountLinkingErrorMessageOnSSOModule (copy)
	return if AccountNotVerified == LoginErrorCodesModule.IncorrectCValueOrPassword then p1 elseif AccountNotVerified == LoginErrorCodesModule.MoreThanOneUsername or AccountNotVerified == LoginErrorCodesModule.MultipleUsersPerCredential then "Authentication.Login.Response.MoreThanOneUsername" elseif AccountNotVerified == LoginErrorCodesModule.AccountNotVerified then p2 elseif AccountNotVerified == LoginErrorCodesModule.ServiceUnavailable then "Authentication.Login.Response.ServiceUnavailable" elseif AccountNotVerified == LoginErrorCodeSSOModule.FloodedXbox then "Authentication.TwoStepVerification.Response.TooManyAttempts" elseif AccountNotVerified == LoginErrorCodeSSOModule.RobloxAccountAlreadyConnectedXbox then {
		"Authentication.Login.Response.AlreadyLinked",
		platform = Platform
	} elseif AccountNotVerified == LoginErrorCodeSSOModule.ExternalIdentityAlreadyConnectedXbox then {
		"Authentication.Login.Response.PlatformAlreadyLinked",
		platform = Platform
	} elseif FFlagEnableIllegalChildAccountLinkingErrorMessageOnSSOModule and AccountNotVerified == LoginErrorCodesModule.IllegalChildAccountLinking then "Authentication.Login.LinkIllegalChildAccountLinking" else "Authentication.Login.Response.SomethingWentWrong"
end

local function playstationErrorMessage(ExternalIdentityAlreadyConnected, Platform, p1)
	-- upvalues: LoginErrorCodeSSOModule (copy), AuthCommon (copy), LoginErrorCodesModule (copy), isPlayStationPlatform (copy)
	return if ExternalIdentityAlreadyConnected == LoginErrorCodeSSOModule.IncorrectCValueOrPassword then p1 elseif ExternalIdentityAlreadyConnected == LoginErrorCodeSSOModule.ExternalIdentityAlreadyConnected then {
		"Authentication.Login.Response.PlatformAlreadyLinked",
		platform = Platform
	} elseif ExternalIdentityAlreadyConnected == LoginErrorCodeSSOModule.FloodedPS then "Authentication.TwoStepVerification.Response.TooManyAttempts" elseif ExternalIdentityAlreadyConnected == LoginErrorCodeSSOModule.Require2FA then "Authentication.Login.Response.Require2FAGeneric" elseif ExternalIdentityAlreadyConnected == LoginErrorCodeSSOModule.RelinkingCooldown then {
		"Authentication.Login.Response.RelinkingFreeze",
		platform = Platform
	} elseif require(AuthCommon.Flags.FFlagEnablePlayStationMultipleAccountsError) and (isPlayStationPlatform(Platform) and ExternalIdentityAlreadyConnected == LoginErrorCodesModule.MultipleUsersPerCredential) then "Authentication.Login.Response.MoreThanOneUsername" else "Authentication.Login.Response.SomethingWentWrong"
end

return {
	getMessage = function(p1, p2, p3)
		-- upvalues: GetAppFeaturePoliciesFunction (copy), xboxErrorMessage (copy), playstationErrorMessage (copy), isXboxPlatform (copy)
		local PlatformAccountName = GetAppFeaturePoliciesFunction().getPlatformAccountName()
		
		return if isXboxPlatform(PlatformAccountName) then xboxErrorMessage(p1, PlatformAccountName, p2, p3) else playstationErrorMessage(p1, PlatformAccountName, p2)
	end,
	getUiErrorCode = function(p1)
		-- upvalues: GetAppFeaturePoliciesFunction (copy), Set (copy), isXboxPlatform (copy)
		return if isXboxPlatform(GetAppFeaturePoliciesFunction().getPlatformAccountName()) and Set[p1] then p1 else nil
	end,
	isMultipleAccountsError = function(MultipleUsersPerCredential): boolean
		-- upvalues: GetAppFeaturePoliciesFunction (copy), LoginErrorCodesModule (copy), AuthCommon (copy), isXboxPlatform (copy), isPlayStationPlatform (copy)
		local PlatformAccountName = GetAppFeaturePoliciesFunction().getPlatformAccountName()
		
		return isXboxPlatform(PlatformAccountName) and MultipleUsersPerCredential == LoginErrorCodesModule.MultipleUsersPerCredential or (require(AuthCommon.Flags.FFlagEnablePlayStationMultipleAccountsError) and (isPlayStationPlatform(PlatformAccountName) and MultipleUsersPerCredential == LoginErrorCodesModule.MultipleUsersPerCredential) or false)
	end
}