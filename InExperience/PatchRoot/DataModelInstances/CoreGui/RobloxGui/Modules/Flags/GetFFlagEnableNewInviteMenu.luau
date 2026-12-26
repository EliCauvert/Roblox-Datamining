-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Players = game:GetService("Players")
local NewInviteMenuExperimentManagerModule = require(game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.NewInviteMenuExperimentManager)
game:DefineFastInt("EnableNewInviteMenuStyleRollout", 0)
game:DefineFastFlag("EnableNewInviteMenuStyle", false)

return function()
	-- upvalues: Players (copy), NewInviteMenuExperimentManagerModule (copy)
	if not Players.LocalPlayer then
		return false
	elseif game:GetFastFlag("EnableNewInviteMenuStyle") then
		return true
	elseif Players.LocalPlayer.UserId % 100 < game:GetFastInt("EnableNewInviteMenuStyleRollout") then
		return true
	else
		return NewInviteMenuExperimentManagerModule.default:getStyleEnabled()
	end
end