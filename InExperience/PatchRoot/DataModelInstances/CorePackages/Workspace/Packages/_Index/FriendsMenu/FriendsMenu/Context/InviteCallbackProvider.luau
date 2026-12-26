-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script.Parent
local ReactModule = require(Parent.Parent.Parent.React)
local InviteCallbackContextModule = require(Parent.InviteCallbackContext)

return function(p1)
	-- upvalues: ReactModule (copy), InviteCallbackContextModule (copy)
	return ReactModule.createElement(InviteCallbackContextModule.Provider, {
		value = {
			inviteSingleFriend = p1.inviteSingleFriend,
			inviteMultiFriends = p1.inviteMultiFriends
		}
	}, p1.children)
end