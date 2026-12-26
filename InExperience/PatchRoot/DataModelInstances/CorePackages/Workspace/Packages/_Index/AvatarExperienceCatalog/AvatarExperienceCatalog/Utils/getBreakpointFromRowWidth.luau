-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local WidgetListBreakPointEnumModule = require(AvatarExperienceCatalog.Components.ResultsList.WidgetListBreakPointEnum)
local WidgetListBreakPointThresholdsModule = require(AvatarExperienceCatalog.Components.ResultsList.WidgetListBreakPointThresholds)

return function(p1, p2)
	-- upvalues: WidgetListBreakPointEnumModule (copy), WidgetListBreakPointThresholdsModule (copy)
	local p3 = p2 or 1
	
	return if p1 then if p1 <= WidgetListBreakPointThresholdsModule.XSmall * p3 then WidgetListBreakPointEnumModule.XSmall elseif p1 <= WidgetListBreakPointThresholdsModule.Small * p3 then WidgetListBreakPointEnumModule.Small elseif p1 <= WidgetListBreakPointThresholdsModule.Medium * p3 then WidgetListBreakPointEnumModule.Medium elseif p1 <= WidgetListBreakPointThresholdsModule.Large * p3 then WidgetListBreakPointEnumModule.Large elseif p1 <= WidgetListBreakPointThresholdsModule.XLarge * p3 then WidgetListBreakPointEnumModule.XLarge else WidgetListBreakPointEnumModule.X2Large else WidgetListBreakPointEnumModule.Default
end