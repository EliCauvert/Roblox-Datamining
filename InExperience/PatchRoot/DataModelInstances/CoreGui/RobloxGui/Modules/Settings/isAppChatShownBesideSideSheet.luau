-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local InExperienceSideSheetModule = require(game:GetService("CorePackages").Workspace.Packages.InExperienceSideSheet)
local FFlagKeepSideSheetOpenBesideMenu = InExperienceSideSheetModule.Flags.FFlagKeepSideSheetOpenBesideMenu
local ConnectDropdown = InExperienceSideSheetModule.Constants.IntegrationIds.ConnectDropdown

return function(): boolean
	-- upvalues: FFlagKeepSideSheetOpenBesideMenu (copy), InExperienceSideSheetModule (copy), ConnectDropdown (copy)
	return FFlagKeepSideSheetOpenBesideMenu and InExperienceSideSheetModule.getWindowShownBesideSideSheet(false) == ConnectDropdown
end