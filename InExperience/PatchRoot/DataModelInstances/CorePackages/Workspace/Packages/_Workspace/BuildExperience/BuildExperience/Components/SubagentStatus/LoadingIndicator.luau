-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local Icon = FoundationModule.Icon
local Progress = FoundationModule.Progress
local View = FoundationModule.View
local IconName = FoundationModule.Enums.IconName
local IconSize = FoundationModule.Enums.IconSize
local ProgressShape = FoundationModule.Enums.ProgressShape
local ProgressSize = FoundationModule.Enums.ProgressSize
local SubagentTaskStatus = CreatorAgentChatModule.SubagentTaskStatus

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), SubagentTaskStatus (copy), View (copy), Progress (copy), ProgressShape (copy), ProgressSize (copy), Icon (copy), IconName (copy), IconSize (copy)
	local UseBindingResult = ReactModule.useBinding(0)
	local TestId = p1.testId or "subagent-status-loading-indicator"
	local LayoutOrder = p1.layoutOrder
	
	if p1.status == SubagentTaskStatus.InProgress then
		return ReactModule.createElement(View, {
			tag = "auto-xy clip",
			LayoutOrder = LayoutOrder,
			GroupTransparency = UseBindingResult
		}, {
			Progress = ReactModule.createElement(Progress, {
				shape = ProgressShape.Circle,
				size = ProgressSize.Small,
				testId = `{TestId}-loading`
			})
		})
	elseif p1.status == SubagentTaskStatus.Done then
		return ReactModule.createElement(Icon, {
			tag = "auto-xy content-system-success",
			LayoutOrder = LayoutOrder,
			name = IconName.CircleCheck,
			size = IconSize.Small,
			testId = `{TestId}-check-icon`
		})
	elseif p1.status == SubagentTaskStatus.Deleted then
		return ReactModule.createElement(Icon, {
			tag = "auto-xy content-emphasis",
			LayoutOrder = LayoutOrder,
			name = IconName.CircleSlash,
			size = IconSize.Small,
			testId = `{TestId}-deleted-icon`
		})
	elseif p1.status == SubagentTaskStatus.Error then
		return ReactModule.createElement(Icon, {
			tag = "auto-xy content-system-alert",
			LayoutOrder = LayoutOrder,
			name = IconName.TriangleExclamation,
			size = IconSize.Small,
			testId = `{TestId}-error-icon`
		})
	else
		return nil
	end
end)