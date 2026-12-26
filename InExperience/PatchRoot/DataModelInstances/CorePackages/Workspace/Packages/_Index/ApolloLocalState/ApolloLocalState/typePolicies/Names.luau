-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local FFlagUserProfilePlatformProfile = require(script:FindFirstAncestor("ApolloLocalState").Parent.SharedFlags).FFlagUserProfilePlatformProfile
local MakeDefaultReadPolicyModule = require(script.Parent.utils.makeDefaultReadPolicy)

return {
	fields = {
		alias = { read = MakeDefaultReadPolicyModule("") },
		contactName = { read = MakeDefaultReadPolicyModule("") },
		platformName = {
			read = if FFlagUserProfilePlatformProfile then nil else MakeDefaultReadPolicyModule("")
		}
	}
}