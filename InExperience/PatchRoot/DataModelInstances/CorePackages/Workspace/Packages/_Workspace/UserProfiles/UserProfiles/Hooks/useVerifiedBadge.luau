-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local UserProfiles = script:FindFirstAncestor("UserProfiles")
local SignalsReactModule = require(UserProfiles.Parent.SignalsReact)
local GetResult = require(UserProfiles.Stores.VerifiedBadgeDisplayStore).get()

return function(Player)
	-- upvalues: GetResult (copy), SignalsReactModule (copy)
	return (SignalsReactModule.useSignalState((GetResult.getBadgeVisibilitySignal(Player.UserId))))
end