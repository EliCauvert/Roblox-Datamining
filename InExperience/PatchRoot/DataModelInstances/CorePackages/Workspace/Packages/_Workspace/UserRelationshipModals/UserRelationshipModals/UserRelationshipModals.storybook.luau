-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local UserRelationshipModals = script:FindFirstAncestor("UserRelationshipModals")
local Parent = UserRelationshipModals.Parent

return {
	name = "UserRelationshipModals",
	storyRoots = { UserRelationshipModals.Stories },
	roact = require(Parent.React),
	reactRoblox = require(Parent.ReactRoblox)
}