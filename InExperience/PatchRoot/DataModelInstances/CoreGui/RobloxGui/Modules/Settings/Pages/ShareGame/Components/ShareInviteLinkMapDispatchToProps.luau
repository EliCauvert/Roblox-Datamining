-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReducerDependencies = require(game:GetService("CorePackages").Workspace.Packages.NotificationsCommon).ReducerDependencies
local ShareLinksNetworking = ReducerDependencies.ShareLinksNetworking
local ShareLinksRodux = ReducerDependencies.ShareLinksRodux

return function(Callback)
	-- upvalues: ShareLinksNetworking (copy), ShareLinksRodux (copy)
	return {
		fetchShareInviteLink = function()
			-- upvalues: Callback (copy), ShareLinksNetworking (upval), ShareLinksRodux (upval)
			Callback(ShareLinksNetworking.GenerateLink.API({
				linkType = ShareLinksRodux.Enums.LinkType.ExperienceInvite.rawValue()
			}))
		end
	}
end