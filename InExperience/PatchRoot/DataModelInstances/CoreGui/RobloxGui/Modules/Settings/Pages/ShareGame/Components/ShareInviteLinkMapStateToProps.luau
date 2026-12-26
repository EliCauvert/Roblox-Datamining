-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReducerDependencies = require(game:GetService("CorePackages").Workspace.Packages.NotificationsCommon).ReducerDependencies
local ShareLinksNetworking = ReducerDependencies.ShareLinksNetworking
local ShareLinksRodux = ReducerDependencies.ShareLinksRodux

return function(p1)
	-- upvalues: ShareLinksNetworking (copy), ShareLinksRodux (copy)
	return {
		shareInviteLink = p1.ShareLinks.Invites.ShareInviteLink,
		fetchShareInviteLinkNetworkStatus = ShareLinksNetworking.GenerateLink.getStatus(p1, {
			linkType = ShareLinksRodux.Enums.LinkType.ExperienceInvite.rawValue()
		})
	}
end