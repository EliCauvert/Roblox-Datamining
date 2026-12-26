-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ConstantsModule = require(script:FindFirstAncestor("AbuseReportMenu").Components.Constants)
local UseStyleFunction = require(game:GetService("CorePackages").Packages.UIBlox).Core.Style.useStyle

function getMenuItemDimensions(p1)
	-- upvalues: UseStyleFunction (copy), ConstantsModule (copy)
	local UseStyleResult = UseStyleFunction()
	
	return if p1 < ConstantsModule.SmallLayoutThreshold then {
		LeftWidth = ConstantsModule.LeftContainerWidthSmall,
		RightWidth = ConstantsModule.RightContainerWidthSmall,
		TextSize = ConstantsModule.FieldLabelSizeSmall
	} else {
		LeftWidth = UseStyleResult.Tokens.Size.Size_2000 * 3,
		RightWidth = UseStyleResult.Tokens.Size.Size_2000 * 4,
		TextSize = UseStyleResult.Tokens.FontSize.FontSize_400
	}
end

return getMenuItemDimensions