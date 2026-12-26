-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local _ = require(AbuseReportMenu.Components.Types)
local MenuConfigs = AbuseReportMenu.MenuConfigs

return {
	require(MenuConfigs.Players.MethodOfAbuseModalMenuConfig),
	require(MenuConfigs.Players.PlayerModalSelectorMenuConfig),
	require(MenuConfigs.Players.AbuseReasonModalSelectorMenuConfig),
	require(MenuConfigs.Players.OptionalAttachScreenshotMenuConfig),
	require(MenuConfigs.Players.FreeFormCommentMenuConfig),
	(require(MenuConfigs.Players.SubmitReportButtonMenuConfig))
}