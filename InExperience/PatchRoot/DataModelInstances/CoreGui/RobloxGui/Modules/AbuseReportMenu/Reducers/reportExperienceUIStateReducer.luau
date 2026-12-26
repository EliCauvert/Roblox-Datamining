-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local ConstantsModule = require(AbuseReportMenu.Components.Constants)
local _ = require(AbuseReportMenu.Components.Types)
local PlayerMenuActions = ConstantsModule.PlayerMenuActions

return function(Tbl, p1)
	-- upvalues: PlayerMenuActions (copy)
	local Copy = table.clone(Tbl)
	
	if p1.type == PlayerMenuActions.UpdateComment then
		Copy.comment = p1.comment
	end
	return Copy
end