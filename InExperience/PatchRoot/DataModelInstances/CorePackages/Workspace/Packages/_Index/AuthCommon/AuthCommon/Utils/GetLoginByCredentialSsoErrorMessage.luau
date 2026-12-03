local AuthCommon = script:FindFirstAncestor("AuthCommon")
local GetAppFeaturePoliciesFunction = require(AuthCommon.Parent.UniversalAppPolicy).getAppFeaturePolicies
local LoginErrorCodesModule = require(AuthCommon.Enums.LoginErrorCodes)
local LoginErrorCodeSSOModule = require(AuthCommon.Enums.LoginErrorCodeSSO)
local FFlagEnableIllegalChildAccountLinkingErrorMessageOnSSOModule = require(AuthCommon.Flags.FFlagEnableIllegalChildAccountLinkingErrorMessageOnSSO)
local config = {
	[LoginErrorCodesModule.AccountLocked] = true,
	[LoginErrorCodesModule.EmptyAccountSwitchBlobRequired] = true,
	[LoginErrorCodesModule.ParentEmptyAccountSwitchBlobRequired] = true
}

local function _(p1): boolean
	return string.find(p1 or "", "Xbox", 1, true) ~= nil
end

local _ = function(p1): boolean
	return string.find(p1 or "", "PlayStation", 1, true) ~= nil
end

local _ = function(p1, Platform)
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
	-- upvalues: LoginErrorCodeSSOModule (copy), AuthCommon (copy), LoginErrorCodesModule (copy)
	if ExternalIdentityAlreadyConnected == LoginErrorCodeSSOModule.IncorrectCValueOrPassword then
		return p1
	elseif ExternalIdentityAlreadyConnected == LoginErrorCodeSSOModule.ExternalIdentityAlreadyConnected then
		return {
			"Authentication.Login.Response.PlatformAlreadyLinked",
			platform = Platform
		}
	elseif ExternalIdentityAlreadyConnected == LoginErrorCodeSSOModule.FloodedPS then
		return "Authentication.TwoStepVerification.Response.TooManyAttempts"
	elseif ExternalIdentityAlreadyConnected == LoginErrorCodeSSOModule.Require2FA then
		return "Authentication.Login.Response.Require2FAGeneric"
	elseif ExternalIdentityAlreadyConnected == LoginErrorCodeSSOModule.RelinkingCooldown then
		return {
			"Authentication.Login.Response.RelinkingFreeze",
			platform = Platform
		}
	elseif require(AuthCommon.Flags.FFlagEnablePlayStationMultipleAccountsError) and (string.find(Platform or "", "PlayStation", 1, true) ~= nil and ExternalIdentityAlreadyConnected == LoginErrorCodesModule.MultipleUsersPerCredential) then
		return "Authentication.Login.Response.MoreThanOneUsername"
	else
		return "Authentication.Login.Response.SomethingWentWrong"
	end
end

return {
	getMessage = function(p1, p2, p3)
		-- upvalues: GetAppFeaturePoliciesFunction (copy), xboxErrorMessage (copy), playstationErrorMessage (copy)
		local PlatformAccountName = GetAppFeaturePoliciesFunction().getPlatformAccountName()
		
		return if string.find(PlatformAccountName or "", "Xbox", 1, true) ~= nil then xboxErrorMessage(p1, PlatformAccountName, p2, p3) else playstationErrorMessage(p1, PlatformAccountName, p2)
	end,
	getUiErrorCode = function(p1)
		-- upvalues: GetAppFeaturePoliciesFunction (copy), config (copy)
		return if string.find(GetAppFeaturePoliciesFunction().getPlatformAccountName() or "", "Xbox", 1, true) ~= nil and config[p1] then p1 else nil
	end,
	isMultipleAccountsError = function(MultipleUsersPerCredential): boolean
		-- upvalues: GetAppFeaturePoliciesFunction (copy), LoginErrorCodesModule (copy), AuthCommon (copy)
		local PlatformAccountName = GetAppFeaturePoliciesFunction().getPlatformAccountName()
		
		if string.find(PlatformAccountName or "", "Xbox", 1, true) ~= nil and MultipleUsersPerCredential == LoginErrorCodesModule.MultipleUsersPerCredential then
			return true
		elseif require(AuthCommon.Flags.FFlagEnablePlayStationMultipleAccountsError) and (string.find(PlatformAccountName or "", "PlayStation", 1, true) ~= nil and MultipleUsersPerCredential == LoginErrorCodesModule.MultipleUsersPerCredential) then
			return true
		else
			return false
		end
	end
}