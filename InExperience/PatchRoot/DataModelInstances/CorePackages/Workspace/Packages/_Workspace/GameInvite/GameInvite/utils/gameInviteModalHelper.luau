-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local GameInvite = script:FindFirstAncestor("GameInvite")
local GameInviteConstantsModule = require(GameInvite.GameInviteConstants)
local _ = require(GameInvite.gameInviteModalType)

function isTriggerDDI(DeveloperMultiple): boolean
	-- upvalues: GameInviteConstantsModule (copy)
	return DeveloperMultiple == GameInviteConstantsModule.Triggers.DeveloperSingle or DeveloperMultiple == GameInviteConstantsModule.Triggers.DeveloperMultiple
end

function isTriggerGameMenu(GameMenu): boolean
	-- upvalues: GameInviteConstantsModule (copy)
	return GameMenu == GameInviteConstantsModule.Triggers.GameMenu
end

return {
	isTriggerDDI = isTriggerDDI,
	isTriggerGameMenu = isTriggerGameMenu
}