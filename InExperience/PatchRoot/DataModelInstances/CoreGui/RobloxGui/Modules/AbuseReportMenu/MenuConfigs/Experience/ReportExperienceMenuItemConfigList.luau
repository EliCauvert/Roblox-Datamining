-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local _ = require(AbuseReportMenu.Components.Types)
local MenuConfigs = AbuseReportMenu.MenuConfigs

return {
	require(MenuConfigs.Experience.AbuseReasonMenuConfig),
	require(MenuConfigs.Experience.OptionalAttachScreenshotMenuConfig),
	require(MenuConfigs.Experience.FreeFormCommentMenuConfig),
	(require(MenuConfigs.Experience.SubmitReportButtonMenuConfig))
}