-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local GetAppFeaturePoliciesFunction = require(AuthCommon.Parent.UniversalAppPolicy).getAppFeaturePolicies
local LoginErrorCodesModule = require(AuthCommon.Enums.LoginErrorCodes)
local LoginErrorCodeSSOModule = require(AuthCommon.Enums.LoginErrorCodeSSO)
local FFlagEnableIllegalChildAccountLinkingErrorMessageOnSSOModule = require(AuthCommon.Flags.FFlagEnableIllegalChildAccountLinkingErrorMessageOnSSO)
local FFlagEnableQuickLoginNetworkChangedErrorModule = require(AuthCommon.Flags.FFlagEnableQuickLoginNetworkChangedError)
local PlatformAccountName = GetAppFeaturePoliciesFunction().getPlatformAccountName()
local Map = {
	[LoginErrorCodeSSOModule.AuthError] = "Authentication.Login.Response.SomethingWentWrong",
	[LoginErrorCodeSSOModule.ExternalIdentityAlreadyConnected] = {
		"Authentication.Login.Response.PlatformAlreadyLinked",
		platform = PlatformAccountName
	},
	[LoginErrorCodeSSOModule.IncorrectCValueOrPassword] = "Authentication.Login.Response.IncorrectUsernamePassword",
	[LoginErrorCodeSSOModule.FloodedPS] = "Authentication.TwoStepVerification.Response.TooManyAttempts",
	[LoginErrorCodeSSOModule.Require2FA] = "Authentication.Login.Response.Require2FAGeneric",
	[LoginErrorCodeSSOModule.RelinkingCooldown] = {
		"Authentication.Login.Response.RelinkingFreeze",
		platform = PlatformAccountName
	},
	[LoginErrorCodesModule.IncorrectCValueOrPassword] = "Authentication.Login.Response.IncorrectUsernamePassword",
	[LoginErrorCodeSSOModule.FloodedXbox] = "Authentication.TwoStepVerification.Response.TooManyAttempts",
	[LoginErrorCodeSSOModule.RobloxAccountAlreadyConnectedXbox] = {
		"Authentication.Login.Response.AlreadyLinked",
		platform = PlatformAccountName
	},
	[LoginErrorCodeSSOModule.ExternalIdentityAlreadyConnectedXbox] = {
		"Authentication.Login.Response.PlatformAlreadyLinked",
		platform = PlatformAccountName
	}
}

if FFlagEnableIllegalChildAccountLinkingErrorMessageOnSSOModule then
	Map[LoginErrorCodesModule.IllegalChildAccountLinking] = "Authentication.Login.LinkIllegalChildAccountLinking"
end
if FFlagEnableQuickLoginNetworkChangedErrorModule then
	Map[LoginErrorCodesModule.NetworkChanged] = "Authentication.CrossDevice.Label.InvalidLocationError"
end
return function(p1)
	-- upvalues: Map (copy)
	return if Map[p1] then Map[p1] else "Authentication.Login.Response.SomethingWentWrong"
end