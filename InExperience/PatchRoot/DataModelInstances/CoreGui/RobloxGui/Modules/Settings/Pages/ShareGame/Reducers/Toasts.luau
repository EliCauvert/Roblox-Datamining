-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local ShareGame = game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame
local Immutable = require(game:GetService("CorePackages").Workspace.Packages.AppCommonLib).Immutable
local ReceivedUserInviteStatusModule = require(ShareGame.Actions.ReceivedUserInviteStatus)
local StoppedToastTimerModule = require(ShareGame.Actions.StoppedToastTimer)
local InviteStatus = require(ShareGame.Constants).InviteStatus

return function(p1, p2)
	-- upvalues: ReceivedUserInviteStatusModule (copy), InviteStatus (copy), Immutable (copy), StoppedToastTimerModule (copy)
	local p3 = p1 or { failedInvites = {} }
	
	if p2.type == ReceivedUserInviteStatusModule.name then
		local InviteStatus1 = p2.inviteStatus
		
		if InviteStatus1 == InviteStatus.Moderated or InviteStatus1 == InviteStatus.Failed then
			p3 = Immutable.JoinDictionaries(p3, {
				failedInvites = Immutable.JoinDictionaries(p3.failedInvites, Immutable.Append(p3.failedInvites, {
					timeStamp = tick(),
					userId = p2.userId,
					status = InviteStatus1
				}))
			})
			
			return p3
		end
	elseif p2.type == StoppedToastTimerModule.name then
		p3 = Immutable.JoinDictionaries(p3, { failedInvites = {} })
	end
	return p3
end