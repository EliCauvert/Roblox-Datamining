-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local _ = require(script.PolicyTypes)

return {
	getAppFeaturePolicies = require(script.getAppFeaturePolicies),
	GetAppPolicyStore = require(script.GetAppPolicyStore),
	AppFeaturePolicies = require(script.AppFeaturePolicies),
	RoactAppPolicy = require(script.RoactAppPolicy),
	UniversalAppPolicy = require(script.UniversalAppPolicy),
	useAppPolicy = require(script.useAppPolicy),
	Enum = {
		CrossPlayCapabilities = require(script.Enum.CrossPlayCapabilities)
	}
}