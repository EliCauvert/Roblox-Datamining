-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local ServiceModule = require(Chrome.Service)
local CommonIconModule = require(Chrome.Integrations.CommonIcon)
local ChromeModule = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = ChromeModule.Enums.SideSheetOpenBehavior
local SideSheetPlacement = ChromeModule.Enums.SideSheetPlacement
local FFlagKeepSideSheetOpenBesideMenu = require(CorePackages.Workspace.Packages.SharedFlags).FFlagKeepSideSheetOpenBesideMenu
local InGameMenuIntegrationUtilsModule = require(script.Parent.InGameMenuIntegrationUtils)
local Enums = require(CorePackages.Workspace.Packages.InExperienceSideSheet).Enums
local LeaveGamePage = InGameMenuIntegrationUtilsModule.createPageOpenSignal("LeaveGamePage")

return ServiceModule:register({
	label = "CoreScripts.InGameMenu.LeaveGame",
	initialAvailability = ServiceModule.AvailabilitySignal.Available,
	id = Enums.ActionBinding.Leave,
	sideSheetPlacement = SideSheetPlacement.SessionAction,
	sideSheetOpenBehavior = if FFlagKeepSideSheetOpenBesideMenu then SideSheetOpenBehavior.CloseSheet else nil,
	activated = function(_)
		-- upvalues: InGameMenuIntegrationUtilsModule (copy), LeaveGamePage (copy)
		InGameMenuIntegrationUtilsModule.toggleIGMPage("LeaveGamePage", LeaveGamePage:get())
	end,
	isActivated = LeaveGamePage,
	components = {
		Icon = function(_)
			-- upvalues: CommonIconModule (copy), LeaveGamePage (copy)
			return CommonIconModule("icons/actions/leave", nil, LeaveGamePage)
		end
	}
})