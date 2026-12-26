-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local Parent = script.Parent.Parent
local RoduxModule = require(Parent.Parent.Rodux)
local _ = require(Parent.roduxFriendsTypes)

return RoduxModule.makeActionCreator(script.Name, function(UserId1, UserId2)
	return { payload = { userId1 = UserId1, userId2 = UserId2 } }
end)