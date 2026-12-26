-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Icon = require(Foundation.Parent.BuilderIcons).Icon
local AlertSeverityModule = require(Foundation.Enums.AlertSeverity)
local _ = require(Foundation.Enums.ButtonVariant)

return {
	MAX_ACTION_COUNT = 3,
	SEVERITY_TO_ICON = {
		[AlertSeverityModule.Info] = Icon.CircleI,
		[AlertSeverityModule.Warning] = Icon.TriangleExclamation,
		[AlertSeverityModule.Success] = Icon.CircleCheck,
		[AlertSeverityModule.Error] = Icon.CircleX
	}
}