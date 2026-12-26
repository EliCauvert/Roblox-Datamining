-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local CryoModule = require(AppChat.Parent.Cryo)
local GetUserDisplayNameFunction = require(AppChat.SocialLibraries).User.getUserDisplayName
local GetThumbnailsForUserIdsModule = require(script.Parent.getThumbnailsForUserIds)

return function(p1, p2, p3)
	-- upvalues: CryoModule (copy), GetUserDisplayNameFunction (copy), GetThumbnailsForUserIdsModule (copy)
	return CryoModule.Dictionary.join(p2, {
		isLocalUser = p1.LocalUserId == p2.id,
		displayName = if p3 then p3.names.combinedName else GetUserDisplayNameFunction(p1, p2),
		thumbnail = GetThumbnailsForUserIdsModule({ p2.id })[1]
	})
end