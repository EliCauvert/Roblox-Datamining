-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")

return require(ProfilePlatform.Parent.Rodux).combineReducers({
	Community = require(ProfilePlatform.Rodux.ProfileTypes.Community),
	User = require(ProfilePlatform.Rodux.ProfileTypes.User),
	Contact = require(ProfilePlatform.Rodux.ProfileTypes.Contact)
})