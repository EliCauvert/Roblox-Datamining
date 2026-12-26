-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local _ = require(AbuseReportMenu.Components.Types)
local ConstantsModule = require(AbuseReportMenu.Components.Constants)

return {
	componentType = "freeComments",
	componentName = "FreeComments",
	getIsVisible = function(_): boolean
		return true
	end,
	onUpdate = function(Comment, _, Callback: (any) -> (), p1)
		-- upvalues: ConstantsModule (copy)
		p1.analyticsDispatch({
			type = ConstantsModule.AnalyticsActions.SetCommentAdded,
			commentAdded = #Comment > 0
		})
		Callback({
			type = ConstantsModule.PlayerMenuActions.UpdateComment,
			comment = Comment
		})
	end
}