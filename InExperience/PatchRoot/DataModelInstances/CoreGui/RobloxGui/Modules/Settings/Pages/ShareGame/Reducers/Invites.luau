-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ShareGame = game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame
local Immutable = require(game:GetService("CorePackages").Workspace.Packages.AppCommonLib).Immutable
local ReceivedUserInviteStatusModule = require(ShareGame.Actions.ReceivedUserInviteStatus)

return function(p1, p2)
	-- upvalues: ReceivedUserInviteStatusModule (copy), Immutable (copy)
	local p3 = p1 or {}
	
	if p2.type == ReceivedUserInviteStatusModule.name then
		p3 = Immutable.Set(p3, p2.userId, p2.inviteStatus)
	end
	return p3
end