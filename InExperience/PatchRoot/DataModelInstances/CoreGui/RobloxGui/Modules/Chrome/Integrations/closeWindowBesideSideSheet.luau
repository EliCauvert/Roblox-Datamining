-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local InExperienceSideSheetModule = require(game:GetService("CorePackages").Workspace.Packages.InExperienceSideSheet)
local ServiceModule = require(script:FindFirstAncestor("Chrome").Service)
local FFlagKeepSideSheetOpenBesideMenu = InExperienceSideSheetModule.Flags.FFlagKeepSideSheetOpenBesideMenu

return function(WindowShownBesideSideSheet)
	-- upvalues: FFlagKeepSideSheetOpenBesideMenu (copy), InExperienceSideSheetModule (copy), ServiceModule (copy)
	local IsWindowShownBesideSideSheetMatch: boolean = FFlagKeepSideSheetOpenBesideMenu and InExperienceSideSheetModule.getWindowShownBesideSideSheet(false) == WindowShownBesideSideSheet
	
	if IsWindowShownBesideSideSheetMatch then
		InExperienceSideSheetModule.setWindowShownBesideSideSheet(nil)
	end
	ServiceModule:toggleWindow(WindowShownBesideSideSheet)
	
	if IsWindowShownBesideSideSheetMatch then
		InExperienceSideSheetModule.toggleSideSheet(false)
		InExperienceSideSheetModule.logSidesheetClosed(InExperienceSideSheetModule.Analytics.Source.WindowClosed)
	end
end