-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("ProfileQRCode").Parent
local ConvertActionsFunction = require(Parent.SocialReducerAdaptors).convertActions
local UsersActionAdaptorFunction = require(Parent.SocialReducerAdaptors).usersActionAdaptor
local RoduxUsersModule = require(script.Parent.RoduxUsers)
local Config = { byUserId = {}, byUsername = {} }
local InstallReducerResult = RoduxUsersModule.installReducer()

return function()
	-- upvalues: ConvertActionsFunction (copy), InstallReducerResult (copy), UsersActionAdaptorFunction (copy), RoduxUsersModule (copy), Config (copy)
	return ConvertActionsFunction(InstallReducerResult, UsersActionAdaptorFunction(RoduxUsersModule), Config)
end