-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local _ = require(script.CredentialsProtocolTypes)

return {
	Constants = require(script.Constants),
	CredentialsProtocol = require(script.CredentialsProtocol),
	CredentialsProtocolErrorCodes = require(script.CredentialsProtocolErrorCodes),
	getCredentialsTimeoutSeconds = require(script.getCredentialsTimeoutSeconds),
	["jest.config"] = script["jest.config"],
	Flags = {
		FFlagCacheCredentialsProtocolIsAvailable = require(script.Flags.FFlagCacheCredentialsProtocolIsAvailable),
		GetFFlagLuaAppEnableCredentialsProtocol = require(script.Flags.GetFFlagLuaAppEnableCredentialsProtocol),
		GetFIntLuaAppCredentialsProtocolTimeout = require(script.Flags.GetFIntLuaAppCredentialsProtocolTimeout),
		GetFIntLuaAppCredentialsProtocolAvailableTimeout = require(script.Flags.GetFIntLuaAppCredentialsProtocolAvailableTimeout),
		FFlagLuaAppNormalizeUnifiedPasskeyResponse = require(script.Flags.FFlagLuaAppNormalizeUnifiedPasskeyResponse)
	}
}