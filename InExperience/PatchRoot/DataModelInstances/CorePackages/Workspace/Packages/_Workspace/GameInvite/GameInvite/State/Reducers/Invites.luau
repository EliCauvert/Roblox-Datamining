-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent.Parent
local Actions = Parent.Actions
local Immutable = require(Parent.Parent.Parent.AppCommonLib).Immutable
local ReceivedUserInviteStatusModule = require(Actions.ReceivedUserInviteStatus)
local ResetUserInviteStatusModule = require(Actions.ResetUserInviteStatus)

return function(p1, p2)
	-- upvalues: ReceivedUserInviteStatusModule (copy), Immutable (copy), ResetUserInviteStatusModule (copy)
	local p3 = p1 or {}
	
	if p2.type == ReceivedUserInviteStatusModule.name then
		p3 = Immutable.Set(p3, p2.userId, p2.inviteStatus)
		
		return p3
	end
	if p2.type == ResetUserInviteStatusModule.name then
		p3 = {}
	end
	return p3
end