local _ = require(script.CredentialsProtocolTypes)

return {
	Constants = require(script.Constants),
	CredentialsProtocol = require(script.CredentialsProtocol),
	CredentialsProtocolErrorCodes = require(script.CredentialsProtocolErrorCodes),
	getCredentialsTimeoutSeconds = require(script.getCredentialsTimeoutSeconds),
	["jest.config"] = script["jest.config"],
	Flags = {
		FFlagCacheCredentialsProtocolIsAvailable = require(script.Flags.FFlagCacheCredentialsProtocolIsAvailable),
		FFlagCancelInFlightGetCredentials = require(script.Flags.FFlagCancelInFlightGetCredentials),
		GetFFlagLuaAppEnableCredentialsProtocol = require(script.Flags.GetFFlagLuaAppEnableCredentialsProtocol),
		GetFIntLuaAppCredentialsProtocolTimeout = require(script.Flags.GetFIntLuaAppCredentialsProtocolTimeout),
		GetFIntLuaAppCredentialsProtocolAvailableTimeout = require(script.Flags.GetFIntLuaAppCredentialsProtocolAvailableTimeout),
		FFlagLuaAppNormalizeUnifiedPasskeyResponse = require(script.Flags.FFlagLuaAppNormalizeUnifiedPasskeyResponse)
	}
}