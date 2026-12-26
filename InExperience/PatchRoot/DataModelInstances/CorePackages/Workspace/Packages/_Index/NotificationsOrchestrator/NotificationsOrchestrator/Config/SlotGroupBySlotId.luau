-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local NotificationsOrchestrator = script:FindFirstAncestor("NotificationsOrchestrator")
local SlotIdModule = require(NotificationsOrchestrator.Enums.SlotId)
local SlotGroupModule = require(NotificationsOrchestrator.Enums.SlotGroup)

return {
	[SlotIdModule.EducationTooltipOnHamburger] = SlotGroupModule.PopUps,
	[SlotIdModule.EducationTooltipOnShopIcon] = SlotGroupModule.PopUps
}