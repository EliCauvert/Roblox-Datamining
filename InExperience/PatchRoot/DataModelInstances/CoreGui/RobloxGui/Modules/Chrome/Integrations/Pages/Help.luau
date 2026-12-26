-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local ServiceModule = require(Chrome.Service)
local CommonIconModule = require(Chrome.Integrations.CommonIcon)
local ChromeModule = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = ChromeModule.Enums.SideSheetOpenBehavior
local SideSheetPlacement = ChromeModule.Enums.SideSheetPlacement
local IsPioneerLaunchFunction = require(CorePackages.Workspace.Packages.PioneerUtils).isPioneerLaunch
local FFlagKeepSideSheetOpenBesideMenu = require(CorePackages.Workspace.Packages.SharedFlags).FFlagKeepSideSheetOpenBesideMenu
local FFlagRenameHelpToControls = require(CorePackages.Workspace.Packages.SharedFlags).FFlagRenameHelpToControls
local InGameMenuIntegrationUtilsModule = require(script.Parent.InGameMenuIntegrationUtils)
local HelpPage = InGameMenuIntegrationUtilsModule.createPageOpenSignal("HelpPage")

return ServiceModule:register({
	id = "help",
	initialAvailability = ServiceModule.AvailabilitySignal.Available,
	label = if FFlagRenameHelpToControls then "CoreScripts.InGameMenu.Controls.ControlsPage" else "CoreScripts.Feedback.Help.MainHeader",
	sideSheetPlacement = if IsPioneerLaunchFunction() then SideSheetPlacement.AboveFold else SideSheetPlacement.BelowFold,
	sideSheetOpenBehavior = if FFlagKeepSideSheetOpenBesideMenu then SideSheetOpenBehavior.MenuBesideSheet else nil,
	activated = function(_)
		-- upvalues: InGameMenuIntegrationUtilsModule (copy), HelpPage (copy)
		InGameMenuIntegrationUtilsModule.toggleIGMPage("HelpPage", HelpPage:get())
	end,
	isActivated = HelpPage,
	components = {
		Icon = function(_)
			-- upvalues: CommonIconModule (copy), FFlagRenameHelpToControls (copy), HelpPage (copy)
			return CommonIconModule(if FFlagRenameHelpToControls then "Controller" else "CircleQuestion", nil, HelpPage)
		end
	}
})