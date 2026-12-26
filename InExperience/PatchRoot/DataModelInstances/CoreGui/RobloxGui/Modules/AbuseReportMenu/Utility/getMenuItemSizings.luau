-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ConstantsModule = require(script:FindFirstAncestor("AbuseReportMenu").Components.Constants)
local UseStyleFunction = require(game:GetService("CorePackages").Packages.UIBlox).Core.Style.useStyle

function getMenuItemSizings()
	-- upvalues: UseStyleFunction (copy), ConstantsModule (copy)
	local UseStyleResult = UseStyleFunction()
	
	return {
		ItemPadding = UseStyleResult.Tokens.Size.Size_250,
		DropdownTextSize = UseStyleResult.Tokens.FontSize.FontSize_400,
		FontStyle = ConstantsModule.ReportMenuFontStyle,
		ButtonSize = ConstantsModule.ReportMenuButtonSizeConsole,
		ButtonInsideVerticalPadding = UseStyleResult.Tokens.Size.Size_100
	}
end

return getMenuItemSizings