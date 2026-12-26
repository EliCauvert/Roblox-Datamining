-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local GameInvite = script:FindFirstAncestor("GameInvite")

return require(GameInvite.utils.createSpacedSender)({
	minIntervalSeconds = require(GameInvite.Flags.FIntGameInviteSendSpacing) / 1000,
	now = os.clock,
	delay = task.delay
})