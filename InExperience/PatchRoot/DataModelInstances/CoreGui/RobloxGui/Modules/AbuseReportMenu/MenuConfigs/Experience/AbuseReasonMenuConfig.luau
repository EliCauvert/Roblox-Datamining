-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local _ = require(AbuseReportMenu.Components.Types)

return {
	componentType = "dropdown",
	fieldLabel = "ReasonForAbuse",
	componentName = "AbuseReason",
	getIsVisible = function(_): boolean
		return true
	end,
	getMenuItems = function(_)
		return {}
	end,
	onUpdateSelectedOption = function(_, _) end,
	readonlyValue = require(AbuseReportMenu.Components.Constants).InappropriateContentAbuseReason
}